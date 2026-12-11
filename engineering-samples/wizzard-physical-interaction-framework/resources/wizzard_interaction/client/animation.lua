-- Strictly visual. Completion is an intent, never a proof of pose or authorization.
WPI = WPI or {}
local Anim = {}
Anim.__index = Anim

local clips = {
    pickup = {dict = 'pickup_object', name = 'pickup_low', duration = 1000, flag = 48},
    placement = {dict = 'pickup_object', name = 'putdown_low', duration = 1000, flag = 48},
    give = {dict = 'mp_common', name = 'givetake1_a', duration = 1000, flag = 48},
    receive = {dict = 'mp_common', name = 'givetake1_b', duration = 1000, flag = 48},
    carry = {dict = 'anim@heists@box_carry@', name = 'idle', duration = -1, flag = 49}
}

local function deltaSq(a, b)
    return (a.x - b.x)^2 + (a.y - b.y)^2 + (a.z - b.z)^2
end

function Anim.new(config, api)
    return setmetatable({api = api or _G, config = config, active = nil, carry = nil, loaded = {},
        nextCarryRetry = 0}, Anim)
end

function Anim:stopTask(task)
    if task and self.api.DoesEntityExist(task.ped) and task.played then
        self.api.StopAnimTask(task.ped, task.clip.dict, task.clip.name, 2.0)
    end
end

function Anim:stopOneShot()
    self:stopTask(self.active)
    self.active = nil
end

function Anim:stopCarry()
    self:stopTask(self.carry)
    self.carry = nil
end

function Anim:start(kind, ped, opId, now)
    if self.active and self.active.operationId == opId and self.active.kind == kind then return true end
    self:stopOneShot()
    self:stopCarry()
    local A, clip = self.api, clips[kind]
    if not clip or not opId or not A.DoesEntityExist(ped) or A.IsEntityDead(ped) then
        return false, 'actor-unavailable'
    end
    if kind == 'placement' and A.GetAnimDuration(clip.dict, clip.name) <= 0
        and A.HasAnimDictLoaded(clip.dict) then
        clip = clips.pickup -- Some game builds expose only pickup_low in this dictionary.
    end
    if not A.DoesAnimDictExist(clip.dict) then return false, 'missing-animation-dictionary' end
    A.RequestAnimDict(clip.dict)
    self.loaded[clip.dict] = true
    self.active = {clip = clip, kind = kind, ped = ped, operationId = opId, requested = now,
        position = A.GetEntityCoords(ped), played = nil}
    return true
end

function Anim:poll(ped, now)
    local task, A = self.active, self.api
    if not task then return nil end
    if ped ~= task.ped or not A.DoesEntityExist(ped) or A.IsEntityDead(ped)
        or A.IsPedInAnyVehicle(ped, false) or deltaSq(task.position, A.GetEntityCoords(ped)) > 1.15^2 then
        return 'failed', 'movement-or-actor-loss'
    end
    if not task.played then
        if now - task.requested >= 1050 then return 'failed', 'animation-load-timeout' end
        if not A.HasAnimDictLoaded(task.clip.dict) then return nil end
        if A.GetAnimDuration(task.clip.dict, task.clip.name) <= 0 then
            if task.kind == 'placement' and A.GetAnimDuration(clips.pickup.dict, clips.pickup.name) > 0 then
                task.clip = clips.pickup
            else
                return 'failed', 'missing-animation-clip'
            end
        end
        A.TaskPlayAnim(ped, task.clip.dict, task.clip.name, 3.0, -2.0, task.clip.duration,
            task.clip.flag, 0.0, false, false, false)
        task.played = now
        return nil
    end
    local elapsed = now - task.played
    local playing = A.IsEntityPlayingAnim(ped, task.clip.dict, task.clip.name, 3)
    if playing then task.observed = true end
    if elapsed >= 200 and not playing and (not task.observed or elapsed < 600) then
        return 'failed', 'animation-interrupted'
    end
    if elapsed >= 650 and task.observed then return 'done' end
    if elapsed >= 1125 then return 'failed', 'animation-timeout' end
    return nil
end

function Anim:ensureCarry(ped, wanted, now)
    local A, clip = self.api, clips.carry
    if not wanted or self.active or not A.DoesEntityExist(ped) or A.IsEntityDead(ped)
        or A.IsPedInAnyVehicle(ped, false) then
        self:stopCarry()
        return
    end
    if self.carry and self.carry.ped ~= ped then self:stopCarry() end
    if self.carry and A.IsEntityPlayingAnim(ped, clip.dict, clip.name, 3) then return end
    if now < self.nextCarryRetry then return end
    self.nextCarryRetry = now + 450
    if not A.HasAnimDictLoaded(clip.dict) then
        if A.DoesAnimDictExist(clip.dict) then
            A.RequestAnimDict(clip.dict)
            self.loaded[clip.dict] = true
        end
        return
    end
    if A.GetAnimDuration(clip.dict, clip.name) > 0 then
        A.TaskPlayAnim(ped, clip.dict, clip.name, 3.0, -2.0, clip.duration, clip.flag,
            0.0, false, false, false)
        self.carry = {ped = ped, clip = clip, played = now}
    end
end

function Anim:cleanup()
    self:stopOneShot()
    self:stopCarry()
    for dict in pairs(self.loaded) do self.api.RemoveAnimDict(dict) end
    self.loaded = {}
end

WPI.ClientAnimation = Anim
return Anim
