-- Mocked server-native boundary tests, not FiveM integration.
return function(T)
    local resource=assert(T.resource)
    if resource:sub(-1)~='/' then resource=resource..'/' end

    local function lab(options)
        options=options or {}
        dofile(resource..'shared/config.lua')
        dofile(resource..'core/model.lua')
        dofile(resource..'core/request_guard.lua')
        dofile(resource..'core/interaction.lua')
        dofile(resource..'server/world.lua')
        dofile(resource..'server/service.lua')
        local cfg=WPI.Config
        local entities, network, playerPeds, messages, deletes = {},{},{},{},{}
        local clock,serial,epochs=0,30,0
        local allow={[2]={[cfg.ace.inspect]=true,[cfg.ace.reset]=true}}
        local function bag()
            return setmetatable({},{__index={set=function(self,k,v) self[k]=v end}})
        end
        local function add(handle,hash,pos,bucket,networked)
            entities[handle]={hash=hash,pos={x=pos.x,y=pos.y,z=pos.z},bucket=bucket or 0,
                hp=200, bag=bag()}
            if networked then network[100+handle]=handle end
            return handle
        end
        playerPeds[1]=add(1,111,cfg.case)
        playerPeds[2]=add(2,111,cfg.case)
        local function spawn(hash,x,y,z)
            serial=serial+1
            return add(serial,hash,{x=x,y=y,z=z},0,true)
        end
        local n={
            DoesEntityExist=function(handle) return entities[handle]~=nil end,
            GetEntityCoords=function(handle) return entities[handle].pos end,
            GetEntityModel=function(handle) return entities[handle].hash end,
            GetEntityRoutingBucket=function(handle) return entities[handle].bucket end,
            GetEntityHealth=function(handle) return entities[handle].hp end,
            GetVehiclePedIsIn=function(ped) return entities[ped].vehicle or 0 end,
            GetEntityVelocity=function(handle) return entities[handle].velocity or {x=0,y=0,z=0} end,
            GetPlayerName=function(id) return playerPeds[id] and ('Tester-'..id) or nil end,
            GetPlayerPed=function(id) return playerPeds[id] or 0 end,
            GetPlayerRoutingBucket=function(id) return entities[playerPeds[id]].bucket end,
            IsPlayerAceAllowed=function(id,permission) return allow[id] and allow[id][permission] or false end,
            SetEntityRoutingBucket=function(handle,bucket) entities[handle].bucket=bucket end,
            SetEntityOrphanMode=function(handle,mode) entities[handle].orphan=mode end,
            DeleteEntity=function(handle)
                entities[handle]=nil
                for id, h in pairs(network) do if h==handle then network[id]=nil end end
                deletes[#deletes+1]=handle
            end,
            NetworkGetEntityFromNetworkId=function(id) return network[id] or 0 end,
            NetworkGetNetworkIdFromEntity=function(handle)
                for id,h in pairs(network) do if h==handle then return id end end
                return 0
            end,
            Entity=function(handle) return {state=entities[handle].bag} end,
            CreateVehicleServerSetter=function(hash,_,x,y,z) return spawn(hash,x,y,z) end,
            CreateObjectNoOffset=function(hash,x,y,z)
                local handle=spawn(hash,x,y,z)
                if options.unmappedCase then network[100+handle]=nil end
                return handle
            end,
            SetEntityHeading=function() end,
            joaat=function(s) return #s end
        }
        local world=WPI.World.new(n,cfg)
        local service=WPI.Service.new(cfg,world,function() return clock end,
            function(event,to,body) messages[#messages+1]={event=event,to=to,body=body} end,
            function() epochs=epochs+1; return 'mock-epoch-'..epochs end,
            function() end)
        local seq={}
        local l={service=service,entities=entities,network=network,playerPeds=playerPeds,messages=messages,
            deletes=deletes,config=cfg,world=world,add=add}
        function l.advance(ms) clock=clock+ms; service:tick() end
        function l.row() return service.core:get(cfg.caseId) end
        function l.send(actor,action,extra)
            local row=l.row()
            seq[actor]=(seq[actor] or 0)+1
            local args={epoch=service.epoch,objectId=cfg.caseId,action=action,requestId=seq[actor],
                revision=row.revision,operationId=row.operationId}
            if action=='reserve' or action=='retrieve' or action=='place' or action=='transfer' then args.operationId=nil end
            for k,v in pairs(extra or {}) do args[k]=v end
            service:request(actor,args)
            return messages[#messages].body
        end
        function l.pickup(actor)
            T.eq(l.send(actor,'reserve').ok,true); T.eq(l.send(actor,'start').ok,true)
            l.advance(560); T.eq(l.send(actor,'complete').ok,true)
            T.eq(l.row().state,'Carried')
        end
        function l.move(handle,pos)
            entities[handle].pos={x=pos.x,y=pos.y,z=pos.z}
        end
        l.advance(0)
        return l
    end

    T.case('mock server provisions exactly two pinned entities and no public raw handle',function()
        local l=lab()
        local row=l.row()
        T.eq(row.state,'Available')
        T.eq(l.service.pins.case.handle,row.handle)
        T.eq(#l.messages>=2,true)
        local snap=l.messages[#l.messages].body
        T.eq(snap.caseMarker,l.config.caseId)
        T.eq(snap.rows[1].handle,nil)
        T.eq(snap.platform.netId,l.service.pins.platform.netId)
        l.advance(5000)
        T.eq(l.row().netId,row.netId)
        T.eq(#l.deletes,0)
    end)
    T.case('mock bootstrap waits for the original mapping without silently respawning',function()
        local l=lab({unmappedCase=true})
        T.eq(l.row(),nil)
        local pin=l.service.pins.case
        T.eq(pin.netId,nil)
        l.entities[pin.handle].bag[l.config.markers.epoch]='different-session'
        l.advance(2000)
        T.eq(l.service.pins.case.handle,pin.handle)
        T.eq(l.row(),nil)
        l.entities[pin.handle].bag[l.config.markers.epoch]=pin.epoch
        l.network[100+pin.handle]=pin.handle
        l.advance(2000)
        T.eq(l.row().handle,pin.handle)
        T.eq(#l.deletes,0)
    end)
    T.case('mock server rejects interaction outside server-observed range',function()
        local l=lab()
        l.move(1,{x=100,y=100,z=100})
        local r=l.send(1,'reserve')
        T.eq(r.ok,false); T.eq(r.code,'out_of_case_range')
        T.eq(l.row().state,'Available')
    end)
    T.case('mock server uses its event sender and winner survives concurrent reservation',function()
        local l=lab()
        local rev=l.row().revision
        T.eq(l.send(1,'reserve',{revision=rev}).ok,true)
        T.eq(l.send(2,'reserve',{revision=rev}).ok,false)
        T.eq(l.row().reservation,1)
        T.eq(l.send(2,'start').ok,false)
    end)
    T.case('mock platform placement requires trusted proximity and stops a moving cart',function()
        local l=lab()
        l.pickup(1)
        T.eq(l.send(1,'place',{destination='platform'}).code,'out_of_platform_range')
        local cart=l.service.pins.platform.handle
        l.move(1,l.config.platform); l.move(l.row().handle,l.config.platform)
        local velocityNative=l.world.n.GetEntityVelocity
        l.world.n.GetEntityVelocity=nil
        T.eq(l.send(1,'place',{destination='platform'}).code,'platform_motion_unavailable')
        T.eq(l.row().state,'Carried')
        l.world.n.GetEntityVelocity=function() return 0 end
        T.eq(l.send(1,'place',{destination='platform'}).code,'platform_motion_unavailable')
        l.world.n.GetEntityVelocity=velocityNative
        l.entities[cart].velocity={x=2,y=0,z=0}
        T.eq(l.send(1,'place',{destination='platform'}).code,'platform_moving')
        l.entities[cart].velocity=nil
        T.eq(l.send(1,'place',{destination='platform'}).ok,true)
        l.advance(560)
        T.eq(l.send(1,'complete').ok,true)
        T.eq(l.row().attachment.kind,'platform')
    end)
    T.case('mock storage placement checks configured location and retains linked entity',function()
        local l=lab()
        l.pickup(1)
        local id=l.row().netId
        T.eq(l.send(1,'place',{destination='storage'}).code,'out_of_storage_range')
        l.move(1,l.config.storage); l.move(l.row().handle,l.config.storage)
        T.eq(l.send(1,'place',{destination='storage'}).ok,true)
        l.advance(560)
        T.eq(l.send(1,'complete').ok,true)
        T.eq(l.row().state,'Stored')
        T.eq(l.row().netId,id)
        T.eq(l.send(1,'retrieve').ok,true)
    end)
    T.case('mock transfer requires server-observed recipient proximity and bucket',function()
        local l=lab()
        l.pickup(1)
        l.move(2,{x=100,y=100,z=100})
        T.eq(l.send(1,'transfer',{targetId=2}).code,'out_of_transfer_range')
        l.move(2,l.config.case); l.entities[2].bucket=3
        T.eq(l.send(1,'transfer',{targetId=2}).code,'recipient_unavailable')
        l.entities[2].bucket=0
        T.eq(l.send(1,'transfer',{targetId=2}).ok,true)
        l.advance(560)
        T.eq(l.send(2,'accept').ok,true)
        T.eq(l.row().owner,2)
    end)
    T.case('mock recipient disconnect leaves the single case with the sender',function()
        local l=lab()
        l.pickup(1)
        local handle=l.row().handle
        T.eq(l.send(1,'transfer',{targetId=2}).ok,true)
        l.playerPeds[2]=nil; l.service:disconnect(2)
        T.eq(l.row().state,'Carried')
        T.eq(l.row().owner,1)
        T.eq(l.row().handle,handle)
        T.eq(#l.deletes,0)
    end)
    T.case('mock observed death aborts an operation without resetting client request order',function()
        local l=lab()
        T.eq(l.send(1,'reserve').ok,true)
        T.eq(l.send(1,'start').ok,true)
        l.entities[1].hp=0
        l.advance(560)
        T.eq(l.row().state,'Available')
        T.eq(l.row().reservation,nil)
        l.entities[1].hp=200
        T.eq(l.send(1,'reserve',{requestId=2}).code,'replayed-request')
    end)
    T.case('mock entering a vehicle while holding releases the case without replacing it',function()
        local l=lab()
        l.pickup(1)
        local stable=l.row()
        l.entities[1].vehicle=l.service.pins.platform.handle
        l.advance(400)
        T.eq(l.row().state,'Available')
        T.eq(l.row().owner,nil)
        T.eq(l.row().handle,stable.handle)
        T.eq(l.send(1,'reserve').code,'actor_in_vehicle')
        T.eq(#l.deletes,0)
    end)
    T.case('mock lost platform temporarily disappears from envelope and exact pin returns',function()
        local l=lab()
        local pin=l.service.pins.platform
        l.network[pin.netId]=nil
        l.advance(400)
        T.eq(l.messages[#l.messages].body.platform,nil)
        T.eq(l.service.pins.platform.netId,pin.netId)
        l.network[pin.netId]=pin.handle
        l.advance(400)
        T.eq(l.messages[#l.messages].body.platform.netId,pin.netId)
        T.eq(#l.deletes,0)
    end)
    T.case('mock case network lookup interruption retains original object and recovers',function()
        local l=lab()
        local row=l.row()
        l.network[row.netId]=nil
        l.advance(400)
        T.eq(l.row().state,'Recovering')
        l.network[row.netId]=row.handle
        l.advance(400)
        T.eq(l.row().state,'Available')
        T.eq(l.row().handle,row.handle)
        T.eq(#l.deletes,0)
    end)
    T.case('mock reused handle with wrong identity is never re-bound or deleted on stop',function()
        local l=lab()
        local row=l.row()
        l.entities[row.handle].bag[l.config.markers.epoch]='different-session'
        l.advance(400)
        T.eq(l.row().state,'Recovering')
        l.advance(2500)
        T.eq(l.row().state,'Removed')
        l.service:stop()
        T.eq(l.entities[row.handle]~=nil,true)
        T.eq(#l.deletes,1)
    end)
    T.case('mock sync and invalid request work have bounded response rates',function()
        local l=lab()
        local before=#l.messages
        for i=1,20 do l.service:sync(1) end
        T.eq(#l.messages,before+1)
        before=#l.messages
        for i=1,30 do l.service:request(1,'broken') end
        T.eq(#l.messages,before+12)
        T.eq(l.row().state,'Available')
    end)
    T.case('mock restricted diagnostics and explicit reset remove only prior owned entities',function()
        local l=lab()
        local old=l.row()
        local epoch=l.service.epoch
        T.eq(l.service:diagnostic(1,'wpi_inspect'),nil)
        T.eq(l.service:diagnostic(2,'wpi_inspect').caseObserved,true)
        T.eq(l.service:reset(1),false)
        T.eq(l.service:reset(2),true)
        T.eq(l.service.epoch~=epoch,true)
        T.eq(l.row(),nil)
        T.eq(#l.deletes,2)
        l.advance(1)
        T.eq(l.row().handle~=old.handle,true)
        l.service:stop(); l.service:stop()
        T.eq(#l.deletes,4)
        T.eq(l.entities[1]~=nil,true)
    end)
end
