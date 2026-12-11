WPI = WPI or {}

local Service = {}
Service.__index = Service
local function playerId(value)
    local n=tonumber(value)
    if n and n%1==0 and n>=1 and n<=65534 then return n end
end
local function distance(a,b)
    return WPI.World.distance(a,b)
end
local function within(a,b,r)
    return distance(a,b)<=r
end

function Service.new(cfg,world,now,send,newEpoch,log)
    local self=setmetatable({
        cfg=cfg,world=world,now=now,send=send,newEpoch=newEpoch,log=log or print,
        lastSync={},validationBudget={},stopped=false,pins={},provisioned=false,sweepSeen={},
        events={},phase='idle'
    },Service)
    self:open()
    return self
end

function Service:open()
    self.epoch=self.newEpoch()
    self.core=WPI.Core.new({
        epoch=self.epoch,
        validate=function(...) return self:validate(...) end,
        emit=function(row)
            self:record('state',row)
            if self.phase~='stopping' then
                self.send(self.cfg.events.update,-1,self:envelope(row))
            end
        end,
        minAnimationMs=self.cfg.timing.minAnimationMs,
        operationMs=self.cfg.timing.timeoutMs
    })
    self.pins={}
    self.provisioned=false
    self.spawnAt=0
    self.spawnTries=0
    self.lastSync={}
    self.validationBudget={}
    self.sweepSeen={}
    self.badSince=nil
    self.forceWorld=false
    self.previousAttachment=nil
    self.platformAvailable=false
    self.phase='ready'
end

function Service:record(kind,row)
    local list=self.events
    if #list>=32 then table.remove(list,1) end
    list[#list+1]={at=self.now(),event=kind,state=row and row.state,
        revision=row and row.revision, failure=row and row.failure}
end

function Service:envelope(row)
    local pin=self.pins.platform
    return {epoch=self.epoch,row=row,caseMarker=self.cfg.caseId,
        platform=self.world:valid(pin,true) and {netId=pin.netId,marker=self.cfg.platformId} or nil}
end

function Service:snapshot(destination)
    local snapshot=self.core:snapshot()
    local envelope=self:envelope()
    snapshot.platform=envelope.platform
    snapshot.caseMarker=envelope.caseMarker
    self.send(self.cfg.events.snapshot,destination,snapshot)
end

function Service:sync(source)
    if self.stopped then return end
    local actor=playerId(source)
    if not actor or not self.world.n.GetPlayerName(actor) then return end
    local now=self.now()
    if self.lastSync[actor] and now-self.lastSync[actor]<850 then return end
    self.lastSync[actor]=now
    self:snapshot(actor)
end

function Service:request(source,msg)
    if self.stopped or self.phase~='ready' then return end
    local actor=playerId(source)
    if not actor or not self.world.n.GetPlayerName(actor) then return end

    -- Bound work before examining any client-provided request fields. Do not send one
    -- rejection for each request outside this edge quota: that creates amplification.
    local now=self.now()
    local budget=self.validationBudget[actor]
    if not budget or now-budget.since>=1000 then
        budget={since=now,count=0}; self.validationBudget[actor]=budget
    end
    if budget.count>=12 then return end
    budget.count=budget.count+1

    local id = type(msg)=='table' and rawget(msg,'requestId') or nil
    if type(id)~='number' or id%1~=0 or id<1 or id>2147483647 then id=nil end
    local ok,code,row=self.core:request(actor,msg,now)
    self.send(self.cfg.events.result,actor,{requestId=id,ok=ok==true,code=code,row=row,epoch=self.epoch})
end

function Service:validate(actor,action,row,msg)
    if self.cfg.requireUseAce and not self.world:can(actor,self.cfg.ace.use) then return false,'permission_required' end
    if action=='cancel' then return true end -- core still requires the live authorized operation
    local p,reason=self.world:player(actor)
    if not p then return false,reason end
    local case=self.pins.case
    if not self.world:valid(case,true) or row.netId~=case.netId then return false,'case_unavailable' end
    local casePos=self.world:position(case.handle)
    local owner=action=='accept' and row.owner or actor
    local holder=owner==actor and p or self.world:player(owner)
    if not holder then return false,'holder_unavailable' end

    local picking=action=='reserve' or action=='retrieve' or action=='start' or
        (action=='complete' and row.state=='PickingUp')
    local radius=picking and self.cfg.interactionRadius or self.cfg.holdRadius
    if not within(holder.pos,casePos,radius) then return false,'out_of_case_range' end

    if action=='place' or (action=='complete' and row.state=='Placing') then
        local destination=action=='place' and msg.destination or row.destination
        if destination=='storage' and not within(p.pos,self.cfg.storage,self.cfg.interactionRadius) then
            return false,'out_of_storage_range'
        elseif destination=='platform' then
            local platform=self.pins.platform
            if not self.world:valid(platform,true) then return false,'platform_unavailable' end
            if not within(p.pos,self.world:position(platform.handle),self.cfg.interactionRadius) then
                return false,'out_of_platform_range'
            end
            local speed=self.world:speed(platform.handle)
            if speed==nil then return false,'platform_motion_unavailable' end
            if speed>1.1 then return false,'platform_moving' end
        end
    elseif action=='transfer' or action=='accept' then
        local targetId=action=='accept' and actor or msg.targetId
        local other=targetId==actor and p or self.world:player(targetId)
        if not other then return false,'recipient_unavailable' end
        if self.cfg.requireUseAce and not self.world:can(targetId,self.cfg.ace.use) then return false,'recipient_permission_required' end
        if not within(holder.pos,other.pos,self.cfg.transferRadius) then return false,'out_of_transfer_range' end
    end
    return true
end

function Service:provision(now)
    if self.provisioned or now<self.spawnAt or self.spawnTries>=self.cfg.timing.provisionLimit then return end
    self.spawnTries=self.spawnTries+1
    self.spawnAt=now+self.cfg.timing.platformRetryMs
    for _,kind in ipairs({'platform','case'}) do
        local pin=self.pins[kind]
        if not pin then
            local id=kind=='platform' and self.cfg.platformId or self.cfg.caseId
            local point=self.cfg[kind]
            local failure
            pin,failure=self.world:spawn(kind,id,point,self.epoch)
            self.pins[kind]=pin
            if not pin then self:record(kind..'-'..tostring(failure)) end
        end
        -- A created pin is never silently replaced after a failed observation,
        -- even between physical spawn and logical registration.
        if pin and not pin.netId then pin.netId=self.world:network(pin) end
    end
    local case=self.pins.case
    local platform=self.pins.platform
    if self.world:valid(case,true) and self.world:valid(platform,true) then
        local ok=self.core:add(self.cfg.caseId,case.netId,case.handle,now)
        if ok~=false then
            self.provisioned=true
            self.platformAvailable=true
            self:record('demo-provisioned')
            self:snapshot(-1)
            return
        end
    end
    if self.spawnTries>=self.cfg.timing.provisionLimit then
        self.log('[WPI] Demo provisioning exhausted. Inspect stock models, OneSync and the test location; use authorized wpi_reset.')
        self:record('provision-exhausted')
    end
end

function Service:lost(now, reason, forceWorld)
    self.forceWorld=forceWorld==true
    local row=self.core:get(self.cfg.caseId)
    self.previousAttachment=row and row.attachment and row.attachment.kind
    self.core:entity_lost(self.cfg.caseId,now,reason)
end

function Service:sweep(now)
    local row=self.core:get(self.cfg.caseId)
    if not row then return end
    local case=self.pins.case
    if row.state=='Removed' then
        -- A tombstoned resource entity may still exist after a failed observation.
        self.world:erase(case); self.pins.case=nil; return
    end
    if row.state=='Recovering' then
        if self.world:valid(case,true) then
            local force=self.forceWorld or ((row.recoveryAttachment and row.recoveryAttachment.kind=='platform'
                or self.previousAttachment=='platform') and
                not self.world:valid(self.pins.platform,true))
            self.core:rebind(self.cfg.caseId,case.netId,case.handle,now,force==true)
        end
        return
    end
    if not self.world:valid(case,true) then self:lost(now,'entity-missing'); return end

    local actors={ row.owner,row.reservation,row.targetId }
    for i=1,3 do
        local actor=actors[i]
        if type(actor)=='number' then
            local _,why=self.world:player(actor)
            if why=='actor_dead' or why=='player_missing' or why=='wrong_routing_bucket'
                or why=='actor_in_vehicle' then
                self.core:interrupt(actor,now,why)
                return
            end
        end
    end

    -- OneSync cannot attest to a bone/attachment transform. Catch coarse drift
    -- that persists well beyond animation/control handover, then release safely.
    local att=row.attachment
    if not att or (row.state~='Available' and row.state~='Stored' and row.state~='Carried') then
        self.badSince=nil
        return
    end
    local at
    if att.kind=='platform' then
        local platform=self.pins.platform
        if not self.world:valid(platform,true) then self:lost(now,'platform_unavailable',true); self.badSince=nil; return end
        at=self.world:position(platform.handle)
    elseif att.kind=='player' then
        local holder=self.world:player(att.id)
        at=holder and holder.pos
    elseif att.kind=='storage' then at=self.cfg.storage end

    if within(at,self.world:position(case.handle),self.cfg.reconcileRadius) then self.badSince=nil; return end
    if not self.badSince or self.badSince.revision~=row.revision then
        self.badSince={at=now,revision=row.revision}
    elseif now-self.badSince.at>=self.cfg.timing.reconcileGraceMs then
        self:lost(now,'attachment_drift',true); self.badSince=nil
    end
end

function Service:tick()
    if self.stopped or self.phase~='ready' then return end
    local now=self.now()
    self:provision(now)
    self:sweep(now)
    self.core:tick(now)
    local platform=self.pins.platform
    local advertised=self.world:valid(platform,true)
    if advertised~=self.platformAvailable then
        -- Retain the identity pin for verification/cleanup; only its advertised address disappears.
        self.platformAvailable=advertised
        self:snapshot(-1)
    end
end

function Service:disconnect(src)
    if self.stopped then return end
    local actor=playerId(src)
    if not actor then return end
    self.lastSync[actor]=nil
    self.validationBudget[actor]=nil
    self.core:disconnect(actor,self.now())
end

function Service:teardown()
    self.phase='stopping'
    self.core:reset(self.now())
    self.world:erase(self.pins.case)
    self.world:erase(self.pins.platform)
end

function Service:stop()
    if self.stopped then return end
    self.stopped=true
    self:teardown()
end

function Service:reset(src)
    if self.stopped or not self.world:can(src,self.cfg.ace.reset) then return false end
    self:teardown()
    self:open()
    self:record('authorized-reset')
    self:snapshot(-1)
    return true
end

function Service:diagnostic(src,command)
    if not self.world:can(src,self.cfg.ace.inspect) then return nil end
    local row=self.core:get(self.cfg.caseId) or {}
    local p=self.pins.platform
    local case=self.pins.case
    local result={
        id=self.cfg.caseId, netId=row.netId, state=row.state, owner=row.owner, reservation=row.reservation,
        operationId=row.operationId, revision=row.revision, attachment=row.attachment,
        targetId=row.targetId, recoveryAttempts=row.recoveryAttempts, failure=row.failure,
        caseObserved=self.world:valid(case,true), platformObserved=self.world:valid(p,true),
        platformNetId=p and p.netId, provisionAttempts=self.spawnTries, command=command,
        events=self.events, transitions=self.core:inspect()
    }
    return result
end

WPI.Service=Service
return Service
