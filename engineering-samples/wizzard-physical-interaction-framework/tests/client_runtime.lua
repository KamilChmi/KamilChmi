return function(T)
    local prefix = T.resource .. 'client/'
    local function module(name) return dofile(prefix .. name .. '.lua') end
    local config = {
        caseId = 'case-01', platformId = 'platform',
        case = {model = 'tool-case'}, platform = {model = 'cart'}, storage = {x = 0, y = 0, z = 0}
    }

    local function row(revision, state, attachment)
        return {id = config.caseId, netId = 51, generation = 1, revision = revision, state = state or 'Available',
            attachment = attachment}
    end

    local function snapshot(epoch, current, platform)
        return {epoch = epoch, rows = current and {current} or {}, caseMarker = config.caseId,
            platform = platform}
    end

    T.case('snapshot clones accepted state and rejects additional logical objects', function()
        local client = module('sync').new(config.caseId)
        local original = row(1, 'Carried', {kind = 'player', id = 21})
        T.good(client:applySnapshot(snapshot('alpha', original)))
        original.attachment.id, original.revision = 42, 3
        T.eq(client.row.attachment.id, 21)
        T.eq(client.row.revision, 1)
        local multi = snapshot('beta', row(1))
        multi.rows[2] = row(1)
        T.falsy(client:applySnapshot(multi))
        T.eq(client.epoch, 'alpha')
    end)

    T.case('late snapshot, duplicate update and reply do not overwrite newer observation', function()
        local client = module('sync').new(config.caseId)
        T.good(client:applySnapshot(snapshot('alpha', row(1))))
        T.good(client:applyUpdate({epoch = 'alpha', row = row(5, 'Reserved')}))
        T.falsy(client:applyUpdate({epoch = 'alpha', row = row(5)}))
        T.falsy(client:applySnapshot(snapshot('alpha', row(2))))
        T.good(client:applyResult({epoch = 'alpha', requestId = 1, ok = true, code = 'ok', row = row(6)}))
        T.eq(client.row.state, 'Reserved')
        T.eq(client.row.revision, 5)
    end)

    T.case('new epoch empty snapshot clears old row; retired epoch and unexplained same-epoch erase rejected', function()
        local client = module('sync').new(config.caseId)
        T.good(client:applySnapshot(snapshot('alpha', row(1))))
        T.falsy(client:applySnapshot(snapshot('alpha', nil)))
        T.good(client:applySnapshot(snapshot('beta', nil)))
        T.eq(client.row, nil)
        T.falsy(client:applySnapshot(snapshot('alpha', row(2))))
        T.good(client:applyUpdate({epoch = 'beta', row = row(1)}))
        T.eq(client.row.revision, 1)
    end)

    T.case('same-revision snapshot can remove unavailable platform metadata without removing case', function()
        local client = module('sync').new(config.caseId)
        T.good(client:applySnapshot(snapshot('alpha', row(2), {netId = 52, marker = 'platform'})))
        T.eq(client.platform.netId, 52)
        T.good(client:applySnapshot(snapshot('alpha', row(2), {marker = 'platform'})))
        T.eq(client.platform, nil)
        T.eq(client.row.revision, 2)
        T.falsy(client:applySnapshot(snapshot('alpha', row(2, 'Removed'))))
        T.eq(client.row.state, 'Available')
    end)

    T.case('foreign epoch delta requests resync; malformed update cannot alter current model', function()
        local client = module('sync').new(config.caseId)
        T.good(client:applySnapshot(snapshot('alpha', row(1))))
        local success, reason = client:applyUpdate({epoch = 'beta', row = row(8)})
        T.falsy(success)
        T.eq(reason, 'sync-required')
        T.falsy(client:applyUpdate({epoch = 'alpha', row = row(999, 'Carried', {kind = 'player', id = '21'})}))
        T.eq(client.row.revision, 1)
    end)

    local function physicalMock()
        local state = {
            [101] = {['wpi:id'] = 'case-01', ['wpi:epoch'] = 'alpha'},
            [102] = {['wpi:id'] = 'platform', ['wpi:epoch'] = 'alpha'}
        }
        local data = {attached = nil, control = true, requests = 0, connections = 0, detach = 0,
            frozen = nil, settled = 0, streamed = true}
        local api = {
            NetworkDoesEntityExistWithNetworkId = function(id) return data.streamed and (id == 51 or id == 52) end,
            NetworkGetEntityFromNetworkId = function(id) return id + 50 end,
            DoesEntityExist = function(h) return h >= 1 end,
            GetEntityModel = function(h) return h == 101 and 'tool-case' or 'cart' end,
            GetHashKey = function(model) return model end,
            Entity = function(h) return {state = state[h]} end,
            GetPlayerFromServerId = function(id) return id == 21 and 4 or -1 end,
            NetworkIsPlayerActive = function(id) return id == 4 end,
            GetPlayerPed = function() return 201 end,
            IsEntityDead = function() return false end,
            GetPedBoneIndex = function() return 5 end,
            IsEntityAttachedToEntity = function(_, h) return data.attached == h end,
            NetworkHasControlOfEntity = function() return data.control end,
            IsEntityAttached = function() return data.attached ~= nil end,
            AttachEntityToEntity = function(_, h) data.attached, data.connections = h, data.connections + 1 end,
            NetworkRequestControlOfEntity = function() data.requests = data.requests + 1 end,
            DetachEntity = function() data.attached, data.detach = nil, data.detach + 1 end,
            FreezeEntityPosition = function(_, frozen) data.frozen = frozen end,
            PlaceObjectOnGroundProperly = function() data.settled = data.settled + 1; return true end,
            GetPedInVehicleSeat = function() return 201 end,
            PlayerPedId = function() return 201 end
        }
        return api, data, state
    end

    T.case('physical adapter refuses reused handle on wrong marker and never creates a replacement', function()
        local api, data, state = physicalMock()
        state[101]['wpi:epoch'] = 'old'
        local physical = module('physics').new(config, api)
        local client = {epoch='alpha', row=row(2, 'Carried', {kind='player',id=21})}
        T.eq(physical:apply(client, 21, 100), 'identity-not-observed')
        T.eq(data.connections, 0)
        data.streamed = false
        T.eq(physical:apply(client, 21, 110), 'streaming')
        T.eq(data.connections, 0)
    end)

    T.case('two bounded network control requests only from intended local carrier', function()
        local api, data = physicalMock()
        data.control = false
        local physical = module('physics').new(config, api)
        local client = {epoch='alpha', row=row(2, 'Carried', {kind='player',id=21})}
        physical:apply(client, 22, 100)
        T.eq(data.requests, 0)
        for t = 200, 1500, 100 do physical:apply(client, 21, t) end
        T.eq(data.requests, 2)
        T.eq(data.connections, 0)
        data.control = true
        T.eq(physical:apply(client, 21, 1600), 'attached-player')
        T.eq(data.connections, 1)
    end)

    T.case('failed native attachment stops after three paced attempts for the same observation', function()
        local api, data = physicalMock()
        api.AttachEntityToEntity = function() data.connections = data.connections + 1 end
        local physical = module('physics').new(config, api)
        local client = {epoch='alpha', row=row(2, 'Carried', {kind='player',id=21})}
        T.eq(physical:apply(client, 21, 100), 'attachment-pending')
        T.eq(physical:apply(client, 21, 101), 'attachment-pending')
        T.eq(data.connections, 1)
        for t = 150, 1000, 50 do physical:apply(client, 21, t) end
        T.eq(data.connections, 3)
        T.eq(physical.status, 'attachment-not-confirmed')
        client.row.revision = 3
        physical:apply(client, 21, 1100)
        T.eq(data.connections, 4)
    end)

    T.case('same case attaches to platform once, then settles and freezes in storage', function()
        local api, data = physicalMock()
        local physical = module('physics').new(config, api)
        local client = {epoch='alpha', platform={netId=52,marker='platform'},
            row=row(2, 'Available', {kind='platform',id='platform'})}
        T.eq(physical:apply(client, 21, 100), 'attached-platform')
        T.eq(physical:apply(client, 21, 200), 'attached-platform')
        T.eq(data.connections, 1)
        client.row = row(3, 'Stored', {kind='storage',id='storage'})
        T.eq(physical:apply(client, 21, 300), 'storage')
        physical:apply(client, 21, 400)
        T.eq(data.detach, 1)
        T.eq(data.settled, 1)
        T.eq(data.frozen, true)
    end)

    T.case('resource stop releases local carried case only; no unrelated holder detachment', function()
        local api, data = physicalMock()
        local physical = module('physics').new(config, api)
        local client = {epoch='alpha', row=row(2, 'Carried', {kind='player',id=21})}
        physical:apply(client, 21, 100)
        physical:cleanup(client, 22)
        T.eq(data.detach, 0)
        physical:cleanup(client, 21)
        T.eq(data.detach, 1)
        T.eq(physical.status, 'unsynchronized')
    end)

    local function animationMock()
        local data = {load = true, dead = false, pedLocation = {x = 0,y = 0,z = 0}, started = 0, stopped = 0,
            playing = true}
        return {
            DoesEntityExist = function() return true end,
            IsEntityDead = function() return data.dead end,
            IsPedInAnyVehicle = function() return false end,
            GetEntityCoords = function() return data.pedLocation end,
            DoesAnimDictExist = function() return true end,
            HasAnimDictLoaded = function() return data.load end,
            GetAnimDuration = function() return 1 end,
            RequestAnimDict = function() end,
            RemoveAnimDict = function() end,
            IsEntityPlayingAnim = function() return data.playing end,
            TaskPlayAnim = function() data.started = data.started + 1 end,
            StopAnimTask = function() data.stopped = data.stopped + 1 end
        }, data
    end

    T.case('animation adapter observes minimum visual time and stops on actor movement', function()
        local api, data = animationMock()
        local animation = module('animation').new(config, api)
        T.good(animation:start('pickup', 201, 'alpha:1', 100))
        T.eq(animation:poll(201, 140), nil)
        T.eq(data.started, 1)
        T.eq(animation:poll(201, 620), nil)
        T.eq(animation:poll(201, 790), 'done')
        animation:stopOneShot()
        T.good(animation:start('receive', 201, 'alpha:2', 900))
        animation:poll(201, 950)
        data.pedLocation = {x = 1.16, y = 0, z = 0}
        local outcome, why = animation:poll(201, 1000)
        T.eq(outcome, 'failed')
        T.eq(why, 'movement-or-actor-loss')
    end)

    T.case('missing animation dictionary load is reported instead of a fabricated completion', function()
        local api, data = animationMock()
        data.load = false
        local animation = module('animation').new(config, api)
        T.good(animation:start('pickup', 201, 'alpha:1', 100))
        local outcome, why = animation:poll(201, 1200)
        T.eq(outcome, 'failed')
        T.eq(why, 'animation-load-timeout')
        T.eq(data.started, 0)
    end)

    local function controllerMock()
        local physApi = physicalMock()
        local animApi, animData = animationMock()
        local Sync, Physics, Anim = module('sync'), module('physics'), module('animation')
        local env, captured = {}, {now=1000, handlers={}, commands={}, threads={}, packets={}}
        env.WPI = {Config=config, ClientSync=Sync,
            ClientPhysics={new=function(cfg) return Physics.new(cfg, physApi) end},
            ClientAnimation={new=function(cfg) return Anim.new(cfg, animApi) end}}
        env.PlayerId = function() return 4 end
        env.PlayerPedId = function() return 201 end
        env.GetPlayerServerId = function() return 21 end
        env.GetGameTimer = function() return captured.now end
        env.DoesEntityExist = function(h) return h >= 1 end
        env.GetEntityCoords = function() return {x=0,y=0,z=0} end
        env.IsEntityDead = function() return false end
        env.IsPedInAnyVehicle = function() return false end
        env.RegisterNetEvent = function(name, fn) captured.handlers[name] = fn end
        env.AddEventHandler = env.RegisterNetEvent
        env.RegisterCommand = function(name, fn) captured.commands[name] = fn end
        env.RegisterKeyMapping = function() end
        env.CreateThread = function(fn) captured.threads[#captured.threads+1] = coroutine.create(fn) end
        env.TriggerServerEvent = function(name, data)
            captured.packets[#captured.packets+1] = {name=name, message=data}
        end
        env.Wait = coroutine.yield
        env.BeginTextCommandDisplayHelp = function() end
        env.AddTextComponentSubstringPlayerName = function() end
        env.EndTextCommandDisplayHelp = function() end
        setmetatable(env, {__index=_G})
        assert(loadfile(prefix .. 'controller.lua', 't', env))()
        local function event(name, payload, from)
            env.source = from or 65535
            captured.handlers[name](payload)
            env.source = nil
        end
        local function tick(time)
            captured.now = time
            local ok, err = coroutine.resume(captured.threads[1])
            assert(ok, tostring(err))
        end
        local function intent()
            local packet = captured.packets[#captured.packets]
            return packet and packet.message
        end
        local function ack()
            event('wpi:result', {epoch='alpha',requestId=intent().requestId,ok=true,code='ok'})
        end
        local function update(state, revision, owner, reservation, op)
            local nextRow = row(revision, state)
            nextRow.owner, nextRow.reservation, nextRow.operationId = owner, reservation, op
            event('wpi:update', {epoch='alpha',row=nextRow})
        end
        return {state=captured, env=env, event=event, tick=tick, intent=intent, ack=ack, update=update,
            animation=animData, command=function(name) return captured.commands['+wpi_' .. name]() end}
    end

    T.case('controller entry ignores local events then routes pickup through two server revisions', function()
        local c = controllerMock()
        c.event('wpi:snapshot', snapshot('alpha', row(1)), 4)
        c.command('action')
        T.eq(#c.state.packets, 0)
        c.event('wpi:snapshot', snapshot('alpha', row(1)))
        c.command('action')
        T.eq(c.intent().action, 'reserve')
        T.eq(c.intent().revision, 1)
        c.update('Reserved', 2, nil, 21, 'alpha:1')
        c.ack()
        c.tick(1130)
        T.eq(c.intent().action, 'start')
        T.eq(c.intent().revision, 2)
        c.ack()
        c.update('PickingUp', 3, nil, 21, 'alpha:1')
        c.tick(1180)
        c.tick(1450)
        T.eq(c.intent().action, 'start')
        c.tick(1830)
        T.eq(c.intent().action, 'complete')
        T.eq(c.intent().revision, 3)
        T.eq(c.intent().operationId, 'alpha:1')
        T.eq(c.animation.started, 1)
    end)

    T.case('controller cancel queued behind start binds to newest operation revision and suppresses completion', function()
        local c = controllerMock()
        c.event('wpi:snapshot', snapshot('alpha', row(1)))
        c.command('action')
        c.update('Reserved', 2, nil, 21, 'alpha:1')
        c.ack()
        c.tick(1050)
        T.eq(c.intent().action, 'start')
        c.command('cancel')
        c.tick(1100)
        T.eq(c.intent().action, 'start')
        c.update('PickingUp', 3, nil, 21, 'alpha:1')
        c.ack()
        c.tick(1150)
        T.eq(c.intent().action, 'cancel')
        T.eq(c.intent().revision, 3)
        T.eq(c.intent().operationId, 'alpha:1')
        c.update('Available', 4)
        c.ack()
        c.tick(1800)
        T.eq(c.intent().action, 'cancel')
        T.eq(c.animation.started, 0)
        c.event('wpi:snapshot', snapshot('beta', nil))
        local count = #c.state.packets
        c.command('action')
        T.eq(#c.state.packets, count)
    end)
end
