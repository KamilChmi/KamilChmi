-- Demonstration client. UI, animation and attachment presentation do not authorize any logical state.
local C = assert(WPI.Config, 'WPI.Config is required')
local sync = WPI.ClientSync.new(C.caseId)
local physical = WPI.ClientPhysics.new(C)
local animation = WPI.ClientAnimation.new(C)
local events = {}
local pending, receiveIntent, handledOp, activeKey, cancelIntent
local ready, stopped, requestId, nextSync, syncAttempts = false, false, 0, 0, 0
local storageBlip
local feedback, feedbackUntil = nil, 0
local updateSoon = false

local WAIT_IDLE, WAIT_NEAR, WAIT_OPERATION = 500, 140, 50
local REQUEST_TIMEOUT, STATUS_DURATION = 1850, 2100

local function clock()
    return GetGameTimer()
end

local function localId()
    return GetPlayerServerId(PlayerId())
end

local function tag(event, detail)
    if #events >= 16 then table.remove(events, 1) end
    events[#events + 1] = {time = clock(), event = event, detail = detail}
end

local function status(message)
    feedback, feedbackUntil = message, clock() + STATUS_DURATION
end

local function near(a, b, distance)
    return (a.x - b.x)^2 + (a.y - b.y)^2 + (a.z - b.z)^2 <= distance^2
end

local function squaredDistance(a, b)
    return (a.x - b.x)^2 + (a.y - b.y)^2 + (a.z - b.z)^2
end

local function requestSync(manual)
    local now = clock()
    if now < nextSync or (not manual and syncAttempts >= 5) then return false end
    nextSync = now + 1400
    syncAttempts = syncAttempts + 1
    TriggerServerEvent('wpi:sync')
    tag('sync-request', manual and 'manual' or 'recovery')
    return true
end

local function send(action, options)
    if stopped or not sync.epoch or not sync.row or pending then return false end
    local now, row = clock(), sync.row
    -- Starting from the game clock persists monotonicity on a client-only script reload while
    -- the connection remains open. Sequence never grants a right to act.
    requestId = math.max(requestId + 1, math.max(0, now))
    if requestId > 2147483647 then return false end
    local packet = {
        epoch = sync.epoch, objectId = row.id, action = action,
        requestId = requestId, revision = row.revision
    }
    options = options or {}
    packet.operationId, packet.destination, packet.targetId =
        options.operationId, options.destination, options.targetId
    pending = {id = requestId, action = action, deadline = now + REQUEST_TIMEOUT}
    TriggerServerEvent('wpi:request', packet)
    tag('intent', action)
    return true
end

local messages = {
    conflict = 'The case is already reserved.',
    ['stale-revision'] = 'The case changed. Try again after synchronization.',
    ['operation-not-ready'] = 'The action is still in progress.',
    ['too-early'] = 'The action is still in progress.',
    ['too-far'] = 'Move closer to the case, teammate or destination.',
    ['bad-state'] = 'That action is not available in the current state.',
    ['entity-unavailable'] = 'The case is waiting for recovery.',
    case_unavailable = 'The case is waiting for recovery.',
    out_of_case_range = 'Move closer to the equipment case.',
    out_of_storage_range = 'Move closer to the storage bay.',
    out_of_platform_range = 'Move closer to the transport cart.',
    out_of_transfer_range = 'Move closer to your teammate.',
    platform_moving = 'Park the transport cart before loading the case.',
    platform_motion_unavailable = 'Cart motion is not observable yet. Stop and retry.',
    ['rate-limit'] = 'Wait a moment before trying again.'
}

RegisterNetEvent('wpi:snapshot', function(message)
    if source ~= 65535 then return end
    local previous = {row = sync.row, epoch = sync.epoch, caseMarker = sync.caseMarker}
    local ok, reason = sync:applySnapshot(message)
    if not ok then return end
    if sync.row or reason == 'new-epoch' then syncAttempts = 0 end
    ready, updateSoon = sync.row ~= nil, true
    if reason == 'new-epoch' then
        pending, receiveIntent, handledOp, activeKey, cancelIntent = nil, nil, nil, nil, nil
        animation:cleanup()
        physical:cleanup(previous, localId())
    end
    tag('snapshot', reason)
end)

RegisterNetEvent('wpi:update', function(message)
    if source ~= 65535 then return end
    local ok, reason = sync:applyUpdate(message)
    if ok then
        ready, syncAttempts, updateSoon = true, 0, true
        tag('revision', sync.row.state .. ' #' .. sync.row.revision)
    elseif reason == 'sync-required' then
        requestSync(false)
    end
end)

RegisterNetEvent('wpi:result', function(message)
    if source ~= 65535 then return end
    local ok, code = sync:applyResult(message)
    if not ok or not pending or pending.id ~= message.requestId then return end
    local action = pending.action
    pending = nil
    tag('result', action .. '=' .. code)
    if not message.ok then
        local safe = code:gsub('[^%w_-]', '?')
        status(messages[code] or ('Not accepted: ' .. safe))
        if code:find('stale', 1, true) or code:find('epoch', 1, true)
            or code:find('revision', 1, true) then requestSync(true) end
    end
end)

RegisterNetEvent('wpi:diag', function(payload)
    if source ~= 65535 or type(payload) ~= 'table' or not json then return end
    local ok, line = pcall(json.encode, payload)
    if ok and type(line) == 'string' and #line <= 8192 then print('[WPI server] ' .. line) end
end)

local function isAliveOnFoot(ped)
    return ped ~= 0 and DoesEntityExist(ped) and not IsEntityDead(ped) and not IsPedInAnyVehicle(ped, false)
end

local function hasOffer(row, actor)
    return row and row.state == 'Transferring' and row.targetId == actor and row.operationId ~= nil
end

local function findRecipient(ped)
    local here = GetEntityCoords(ped)
    local bestId, bestSq = nil, (C.transferRadius or 2.4)^2
    for _, index in ipairs(GetActivePlayers()) do
        if index ~= PlayerId() then
            local other = GetPlayerPed(index)
            if isAliveOnFoot(other) then
                local id, d2 = GetPlayerServerId(index), squaredDistance(here, GetEntityCoords(other))
                if id and id > 0 and (d2 < bestSq or (d2 == bestSq and (not bestId or id < bestId))) then
                    bestId, bestSq = id, d2
                end
            end
        end
    end
    return bestId
end

local function destinationFor(ped)
    local here = GetEntityCoords(ped)
    local platform = physical:platform(sync)
    local radius = (C.interactionRadius or 2.3)^2
    local baySq = squaredDistance(here, C.storage)
    local platformSq = platform and squaredDistance(here, GetEntityCoords(platform)) or math.huge
    if platformSq <= radius and platformSq <= baySq then return 'platform' end
    if baySq <= radius then return 'storage' end
    return 'ground'
end

local function nearbyCase(ped)
    local entity, reason = physical:case(sync)
    if not entity then return false, reason end
    return near(GetEntityCoords(ped), GetEntityCoords(entity), C.interactionRadius or 2.3)
end

local function cancel(reason)
    local row, actor = sync.row, localId()
    if not row or not row.operationId then return end
    if row.reservation ~= actor and not hasOffer(row, actor) and row.owner ~= actor then return end
    if cancelIntent and cancelIntent.operationId == row.operationId then return end
    cancelIntent = {operationId = row.operationId, attempted = 0}
    animation:stopOneShot()
    receiveIntent = nil
    handledOp = activeKey
    if reason then status(reason) end
end

local function applyCancellation(row)
    if not cancelIntent then return false end
    if not row or row.operationId ~= cancelIntent.operationId then
        cancelIntent = nil
        return false
    end
    if cancelIntent.attempted < 2 and row.revision ~= cancelIntent.lastRevision
        and send('cancel', {operationId = row.operationId}) then
        cancelIntent.attempted = cancelIntent.attempted + 1
        cancelIntent.lastRevision = row.revision
    end
    return true
end

local function actionKey()
    local ped, row = PlayerPedId(), sync.row
    if not row or not isAliveOnFoot(ped) or pending or cancelIntent then return end
    local actor = localId()
    if row.state == 'Available' or row.state == 'Stored' then
        local close, detail = nearbyCase(ped)
        if not close then
            status(detail and 'The case is not currently streamed.' or 'Move closer to the case.')
            return
        end
        local selectAction = (row.state == 'Stored'
            or (row.attachment and row.attachment.kind == 'platform')) and 'retrieve' or 'reserve'
        send(selectAction)
    elseif row.state == 'Carried' and row.owner == actor then
        send('place', {destination = destinationFor(ped)})
    end
end

local function transferKey()
    local ped, row = PlayerPedId(), sync.row
    if not row or not isAliveOnFoot(ped) or pending or cancelIntent then return end
    local actor = localId()
    if hasOffer(row, actor) then
        local giver = row.owner and physical:player(row.owner)
        if not giver or not near(GetEntityCoords(ped), GetEntityCoords(giver), C.transferRadius or 2.4) then
            status('Move closer to the teammate with the case.')
            return
        end
        if receiveIntent == row.operationId and not animation.active and handledOp == row.operationId .. ':receive' then
            handledOp, activeKey = nil, nil
        end
        receiveIntent = row.operationId
        updateSoon = true
        return
    end
    if row.state == 'Carried' and row.owner == actor then
        local target = findRecipient(ped)
        if target then
            send('transfer', {targetId = target})
        else
            status('No teammate on foot close enough to receive the case.')
        end
    end
end

RegisterCommand('+wpi_action', actionKey, false)
RegisterCommand('-wpi_action', function() end, false)
RegisterKeyMapping('+wpi_action', 'WIZZARD interaction: pickup / retrieve / place', 'keyboard', 'E')
RegisterCommand('+wpi_transfer', transferKey, false)
RegisterCommand('-wpi_transfer', function() end, false)
RegisterKeyMapping('+wpi_transfer', 'WIZZARD interaction: offer / accept transfer', 'keyboard', 'G')
RegisterCommand('+wpi_ground', function()
    local row = sync.row
    if row and row.state == 'Carried' and row.owner == localId() and isAliveOnFoot(PlayerPedId()) then
        send('place', {destination = 'ground'})
    end
end, false)
RegisterCommand('-wpi_ground', function() end, false)
RegisterKeyMapping('+wpi_ground', 'WIZZARD interaction: place on ground', 'keyboard', 'H')
RegisterCommand('+wpi_cancel', function() cancel('Cancel requested.') end, false)
RegisterCommand('-wpi_cancel', function() end, false)
RegisterKeyMapping('+wpi_cancel', 'WIZZARD interaction: cancel active operation', 'keyboard', 'X')

RegisterCommand('wpi_sync', function() requestSync(true) end, false)
RegisterCommand('wpi_client', function()
    local row = sync.row or {}
    print(('[WPI client] epoch=%s id=%s net=%s state=%s owner=%s reservation=%s op=%s rev=%s '
        .. 'attachment=%s observed=%s recovery=%s failure=%s'):format(
        tostring(sync.epoch), tostring(row.id), tostring(row.netId), tostring(row.state), tostring(row.owner),
        tostring(row.reservation), tostring(row.operationId), tostring(row.revision),
        row.attachment and (row.attachment.kind .. ':' .. row.attachment.id) or 'none',
        physical.status, tostring(row.recoveryAttempts), tostring(row.failure)))
    for _, line in ipairs(events) do
        print(('[WPI client] %d %s %s'):format(line.time, line.event, line.detail or ''))
    end
end, false)

local function phaseKey(row, kind)
    return tostring(row.operationId) .. ':' .. kind
end

-- Returns true while an operation needs the short scheduler interval.
local function operation(ped, now, row, actor)
    if not row or not row.operationId then
        if activeKey then animation:stopOneShot() end
        activeKey, receiveIntent, handledOp = nil, nil, nil
        return false
    end
    local kind, finish
    if row.state == 'Reserved' and row.reservation == actor then
        local key = phaseKey(row, 'reservation')
        if not isAliveOnFoot(ped) or not nearbyCase(ped) then cancel('Pickup interrupted.'); return true end
        if handledOp ~= key and send('start', {operationId = row.operationId}) then handledOp = key end
        return true
    elseif row.state == 'PickingUp' and row.reservation == actor then
        kind, finish = 'pickup', 'complete'
    elseif row.state == 'Placing' and row.owner == actor then
        kind, finish = 'placement', 'complete'
    elseif row.state == 'Transferring' and row.owner == actor then
        kind = 'give'
    elseif hasOffer(row, actor) and receiveIntent == row.operationId then
        kind, finish = 'receive', 'accept'
    end
    if not kind then
        if activeKey then animation:stopOneShot() end
        activeKey = nil
        return false
    end

    local key = phaseKey(row, kind)
    if not isAliveOnFoot(ped) or not physical:case(sync) then
        activeKey = key
        cancel('Interaction stopped: actor or case unavailable.')
        return true
    end
    if handledOp == key then return true end
    if activeKey ~= key then
        activeKey = key
        local ok = animation:start(kind, ped, row.operationId, now)
        if not ok then cancel('Interaction stopped: animation unavailable.'); return true end
    end
    local outcome = animation:poll(ped, now)
    if outcome == 'failed' then
        cancel('Interaction interrupted; the server will clear it.')
    elseif outcome == 'done' and (not finish or send(finish, {operationId = row.operationId})) then
        handledOp = key
        animation:stopOneShot()
    end
    return true
end

local function prompt(text, interval)
    BeginTextCommandDisplayHelp('STRING')
    AddTextComponentSubstringPlayerName(text)
    EndTextCommandDisplayHelp(0, false, false, interval + 80)
end

local function viewPrompt(ped, row, actor)
    if not row or not isAliveOnFoot(ped) then return nil end
    if hasOffer(row, actor) then return '[G] Accept equipment   [X] Decline' end
    if row.state == 'Carried' and row.owner == actor then
        local destination = destinationFor(ped)
        return ('[E] Place: %s   [H] Ground   [G] Offer to teammate'):format(destination)
    end
    if row.operationId and (row.reservation == actor or row.owner == actor) then
        return '[X] Cancel interaction'
    end
    if row.state == 'Available' or row.state == 'Stored' then
        local close = nearbyCase(ped)
        if close then
            local verb = (row.state == 'Stored' or (row.attachment and row.attachment.kind == 'platform'))
                and 'Retrieve case' or 'Pick up case'
            return '[E] ' .. verb
        end
    end
    local here = GetEntityCoords(ped)
    local platform = physical:platform(sync)
    if platform and near(here, GetEntityCoords(platform), 2.8) then
        return '[F] Enter transport cart (standard vehicle controls)'
    end
    if near(here, C.storage, 3.2) then return 'Equipment storage bay' end
    return nil
end

AddEventHandler('onClientResourceStop', function(name)
    if name ~= GetCurrentResourceName() then return end
    stopped = true
    if storageBlip and DoesBlipExist(storageBlip) then RemoveBlip(storageBlip) end
    animation:cleanup()
    physical:cleanup(sync, localId())
end)

CreateThread(function()
    while not stopped do
        local now, row = clock(), sync.row
        if not ready then requestSync(false) end
        if pending and now >= pending.deadline then
            tag('result-timeout', pending.action)
            pending = nil
            requestSync(true)
            status('No reply yet. Asking for an updated case state.')
        end
        local actor, ped = localId(), PlayerPedId()
        local displayed = feedbackUntil > now and feedback or viewPrompt(ped, row, actor)
        -- Active physical reconciliation works on the legitimate network owner, not every frame.
        physical:apply(sync, actor, now)
        local busy = applyCancellation(row) or operation(ped, now, row, actor)
        local carry = row and row.attachment and row.attachment.kind == 'player'
            and row.attachment.id == actor and physical.status == 'attached-player'
        animation:ensureCarry(ped, carry, now)
        local wait = busy and WAIT_OPERATION or ((displayed or carry or updateSoon) and WAIT_NEAR or WAIT_IDLE)
        updateSoon = false
        if displayed then prompt(displayed, wait) end
        Wait(wait)
    end
end)

-- Local-only signage; the near marker draws per frame only within the configured visual range.
CreateThread(function()
    storageBlip = AddBlipForCoord(C.storage.x, C.storage.y, C.storage.z)
    SetBlipSprite(storageBlip, 1)
    SetBlipColour(storageBlip, 5)
    SetBlipAsShortRange(storageBlip, true)
    BeginTextCommandSetBlipName('STRING')
    AddTextComponentSubstringPlayerName('WIZZARD equipment bay')
    EndTextCommandSetBlipName(storageBlip)
    while not stopped do
        local ped = PlayerPedId()
        if ped ~= 0 and DoesEntityExist(ped)
            and near(GetEntityCoords(ped), C.storage, C.displayDistance or 32.0) then
            DrawMarker(1, C.storage.x, C.storage.y, C.storage.z - 1.0,
                0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 1.65, 1.65, 0.28,
                231, 183, 75, 120, false, false, 2, false, nil, nil, false)
            Wait(0)
        else
            Wait(600)
        end
    end
end)
