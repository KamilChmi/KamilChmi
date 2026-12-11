-- Headless authoritative coordinator. Runtime hooks are synchronous and must not yield.
WPI = WPI or {}
local Model = assert(WPI.Model, 'Load core/model.lua first')
local Guard = assert(WPI.RequestGuard, 'Load core/request_guard.lua first')
local Core = {}
Core.__index = Core
WPI.Core = Core

local MAX_TIME = 2 ^ 52 - 86400000
local function opt(opts, key, fallback, lo, hi)
    local v = opts[key]
    if v == nil then return fallback end
    assert(Model.integer(v, lo, hi), 'Invalid option: ' .. key)
    return v
end
local function admitTime(self, now)
    if not Model.integer(now, self.now, MAX_TIME) then return false end
    self.now = now
    return true
end
local function trace(self, r, event, reason)
    self.trace[(self.traceHead + self.traceCount - 1) % self.traceCapacity + 1] = {
        time = self.now, objectId = r and r.id or nil, state = r and r.state or nil,
        revision = r and r.revision or nil, event = event, reason = reason,
    }
    if self.traceCount == self.traceCapacity then
        self.traceHead = self.traceHead % self.traceCapacity + 1
    else
        self.traceCount = self.traceCount + 1
    end
end
local function publish(self, r, event, reason)
    trace(self, r, event, reason)
    if self.emit then
        local alreadyProcessing = self.processing
        self.processing = true
        local ok = pcall(self.emit, Model.copyRow(r, false))
        self.processing = alreadyProcessing
        if not ok then trace(self, r, 'emit-failed', 'snapshot-required') end
    end
end
local function changed(self, r, event, reason)
    r.revision = r.revision + 1
    publish(self, r, event, reason)
end
local function transition(self, r, to, event, reason)
    assert(Model.legal(r.state, to), r.state .. ' -> ' .. to)
    r.state = to
    changed(self, r, event, reason)
end
local function finish(r, reason)
    if r.operationId then r.generation = r.generation + 1 end
    r.operationId, r.reservation, r.operationStartedAt, r.deadline = nil, nil, nil, nil
    r.returnState, r.destination, r.targetId = nil, nil, nil
    r.failure = reason
end
local function begin(self, r, player, ttl)
    r.generation = r.generation + 1
    r.operationId = self.epoch .. ':' .. r.id .. ':' .. tostring(r.generation)
    r.operationStartedAt, r.deadline = self.now, self.now + ttl
    r.reservation, r.failure = player, nil
end
local function unwind(self, r, reason)
    local to = r.returnState
    if r.state == 'Reserved' or r.state == 'PickingUp' then
        r.owner = nil
    else
        to = 'Carried'
    end
    finish(r, reason)
    transition(self, r, to, 'operation-aborted', reason)
end
local function remove(self, r, reason)
    finish(r, reason)
    r.owner, r.attachment, r.recoverAt, r.recoverAttachment, r.recoverState = nil, nil, nil, nil, nil
    -- Retain both indexes as tombstones too: a recycled native ID cannot alias an old callback.
    -- IDs remain explicit tombstones; no respawn/reuse is possible within this epoch.
    transition(self, r, 'Removed', 'entity-removed', reason)
end
local function expire(self, r)
    if r.operationId and self.now >= r.deadline then
        unwind(self, r, 'operation-expired')
    elseif r.state == 'Recovering' and self.now >= r.recoverAt then
        local elapsed = ((self.now - r.recoverAt) // self.recoveryIntervalMs) + 1
        r.recoveryAttempts = math.min(self.recoveryLimit, r.recoveryAttempts + elapsed)
        r.recoverAt = self.now + self.recoveryIntervalMs
        if r.recoveryAttempts >= self.recoveryLimit then
            remove(self, r, 'recovery-exhausted')
        else
            changed(self, r, 'recovery-retry', r.failure)
        end
    end
end
local function activeActor(self, actor, exceptId)
    for _, id in ipairs(self.order) do
        local r = self.rows[id]
        if id ~= exceptId and (r.owner == actor or r.reservation == actor or r.targetId == actor) then return true end
    end
    return false
end

function Core.new(opts)
    opts = opts or {}
    assert(Model.token(opts.epoch, 64), 'A unique bounded session epoch is required')
    assert(opts.validate == nil or type(opts.validate) == 'function', 'Invalid validate hook')
    assert(opts.emit == nil or type(opts.emit) == 'function', 'Invalid emit hook')
    local o = setmetatable({
        epoch = opts.epoch, rows = {}, order = {}, netIndex = {}, handleIndex = {},
        now = 0, trace = {}, traceHead = 1, traceCount = 0, processing = false, closed = false,
        validate = opts.validate, emit = opts.emit,
        maxObjects = opt(opts, 'maxObjects', 16, 1, 64),
        traceCapacity = opt(opts, 'traceCapacity', 64, 4, 256),
        reservationMs = opt(opts, 'reservationMs', 2500, 1, 120000),
        operationMs = opt(opts, 'operationMs', 4500, 2, 120000),
        minAnimationMs = opt(opts, 'minAnimationMs', 550, 0, 120000),
        recoveryIntervalMs = opt(opts, 'recoveryIntervalMs', 500, 1, 60000),
        recoveryLimit = opt(opts, 'recoveryAttempts', 4, 1, 32),
    }, Core)
    assert(o.minAnimationMs < o.operationMs, 'Animation threshold must be shorter than operation timeout')
    o.guard = Guard.new(opt(opts, 'maxClients', 128, 1, 2048), opt(opts, 'rateBurst', 12, 1, 200),
        opt(opts, 'rateRefillMs', 150, 1, 60000))
    return o
end

function Core:add(id, netId, handle, now)
    if self.processing or self.closed then return false, 'unavailable' end
    if not admitTime(self, now or self.now) then return false, 'invalid-clock' end
    if not Model.token(id, 48) or not Model.integer(netId, 1, 2147483647)
        or not Model.integer(handle, 1, 2147483647) then return false, 'invalid-binding' end
    if self.rows[id] or self.netIndex[netId] or self.handleIndex[handle] then
        return false, 'duplicate-entity'
    end
    if #self.order >= self.maxObjects then return false, 'object-capacity' end
    local r = { id = id, netId = netId, handle = handle, state = 'Available', generation = 0,
        revision = 1, recoveryAttempts = 0 }
    self.rows[id], self.order[#self.order + 1] = r, id
    self.netIndex[netId], self.handleIndex[handle] = id, id
    publish(self, r, 'entity-added')
    return true, 'entity-added', Model.copyRow(r, false)
end

local function authorized(self, actor, a, r, msg)
    if a == 'reserve' or a == 'retrieve' then
        if r.reservation then return false, 'reserved' end
        local available = r.state == 'Available'
        local platform = available and r.attachment and r.attachment.kind == 'platform'
        if a == 'reserve' and (not available or r.attachment) then return false, 'invalid-state' end
        if a == 'retrieve' and r.state ~= 'Stored' and not platform then return false, 'invalid-state' end
        if activeActor(self, actor, r.id) then return false, 'actor-busy' end
        return true
    elseif a == 'place' or a == 'transfer' then
        if r.state ~= 'Carried' then return false, 'invalid-state' end
        if r.owner ~= actor then return false, 'not-owner' end
        if a == 'transfer' and (msg.targetId == actor or activeActor(self, msg.targetId, r.id)) then
            return false, 'invalid-target'
        end
        return true
    end
    if r.operationId ~= msg.operationId then return false, 'stale-operation' end
    if a == 'accept' then
        if r.state ~= 'Transferring' then return false, 'invalid-state' end
        if r.targetId ~= actor then return false, 'not-recipient' end
    elseif a == 'cancel' then
        if actor ~= r.reservation and (r.state ~= 'Transferring' or actor ~= r.targetId) then
            return false, 'not-reservation-owner'
        end
    else
        if r.reservation ~= actor then return false, 'not-reservation-owner' end
        if (a == 'start' and r.state ~= 'Reserved')
            or (a == 'complete' and r.state ~= 'PickingUp' and r.state ~= 'Placing')
        then return false, 'invalid-state' end
    end
    if (a == 'accept' or a == 'complete') and self.now - r.operationStartedAt < self.minAnimationMs then
        return false, 'animation-too-early'
    end
    return true
end

local function execute(self, actor, r, msg)
    local a = msg.action
    if a == 'reserve' or a == 'retrieve' then
        r.returnState = r.state
        begin(self, r, actor, self.reservationMs)
        transition(self, r, 'Reserved', a)
    elseif a == 'start' then
        r.operationStartedAt, r.deadline = self.now, self.now + self.operationMs
        transition(self, r, 'PickingUp', a)
    elseif a == 'place' then
        begin(self, r, actor, self.operationMs)
        r.destination, r.returnState = msg.destination, 'Carried'
        transition(self, r, 'Placing', a)
    elseif a == 'transfer' then
        begin(self, r, actor, self.operationMs)
        r.targetId, r.returnState = msg.targetId, 'Carried'
        transition(self, r, 'Transferring', a)
    elseif a == 'accept' or (a == 'complete' and r.state == 'PickingUp') then
        r.attachment, r.owner = { kind = 'player', id = actor }, actor
        finish(r)
        transition(self, r, 'Carried', a)
    elseif a == 'complete' then
        local d = r.destination
        r.owner = nil
        r.attachment = d ~= 'ground' and { kind = d, id = d } or nil
        finish(r)
        transition(self, r, d == 'storage' and 'Stored' or 'Available', a)
    else
        unwind(self, r, 'cancelled')
    end
end

function Core:request(player, msg, now)
    if self.processing or self.closed then return false, 'unavailable' end
    if not Model.integer(player, 1, 2147483647) then return false, 'invalid-player' end
    if not admitTime(self, now) then return false, 'invalid-clock' end
    local c, reason = self.guard:allow(player, now)
    if not c then return false, reason end
    local syntax, malformed = Guard.validate(msg)
    if not syntax then return false, malformed end
    if msg.epoch ~= self.epoch then return false, 'stale-epoch' end
    if msg.requestId <= c.request then return false, 'replayed-request' end
    c.request = msg.requestId
    local r = self.rows[msg.objectId]
    if not r then return false, 'unknown-object' end
    expire(self, r)
    if msg.revision ~= r.revision then return false, 'stale-revision', Model.copyRow(r, false) end
    if r.state == 'Recovering' or r.state == 'Removed' then return false, 'unavailable', Model.copyRow(r, false) end
    local ok, why = authorized(self, player, msg.action, r, msg)
    if not ok then return false, why, Model.copyRow(r, false) end
    -- The hook observes position/liveness/bucket in the actual runtime; it never receives mutable state.
    self.processing = true
    if self.validate and msg.action ~= 'cancel' then
        local ran, granted, refused = pcall(self.validate, player, msg.action, Model.copyRow(r, true), {
            revision = msg.revision, requestId = msg.requestId, operationId = msg.operationId,
            targetId = msg.targetId, destination = msg.destination, objectId = msg.objectId, epoch = msg.epoch,
        })
        if not ran or granted ~= true then
            self.processing = false
            return false, Model.token(refused, 48) and refused or 'runtime-denied', Model.copyRow(r, false)
        end
    end
    execute(self, player, r, msg)
    self.processing = false
    return true, 'ok', Model.copyRow(r, false)
end

function Core:tick(now)
    if self.processing or self.closed or not admitTime(self, now) then return false end
    for _, id in ipairs(self.order) do expire(self, self.rows[id]) end
    return true
end

function Core:interrupt(player, now, reason)
    if self.processing or self.closed or not Model.integer(player, 1, 2147483647)
        or not admitTime(self, now) then return false end
    reason = Model.token(reason, 48) and reason or 'participant-interrupted'
    for _, id in ipairs(self.order) do
        local r = self.rows[id]
        if r.owner == player then
            local ownerReason = reason == 'participant-disconnected' and 'owner-disconnected' or reason
            finish(r, ownerReason)
            r.owner, r.attachment = nil, nil
            transition(self, r, 'Available', 'owner-released', r.failure)
        elseif r.reservation == player or r.targetId == player then
            unwind(self, r, reason)
        end
    end
    return true
end

function Core:disconnect(player, now)
    if not self:interrupt(player, now, 'participant-disconnected') then return false end
    self.guard:forget(player)
    return true
end

function Core:entity_lost(id, now, reason)
    if self.processing or self.closed or not admitTime(self, now) then return false, 'unavailable' end
    local r = self.rows[id]
    if not r or r.state == 'Removed' then return false, 'unavailable' end
    if r.state == 'Recovering' then return false, 'already-recovering' end
    -- Preserve only stable world anchors, never the vanished owner's ped attachment.
    r.recoverState = ((r.state == 'Stored' or r.returnState == 'Stored') and 'Stored') or 'Available'
    r.recoverAttachment = r.attachment and r.attachment.kind ~= 'player' and Model.copyAttachment(r.attachment) or nil
    r.recoverAt, r.recoveryAttempts = now + self.recoveryIntervalMs, 0
    finish(r, Model.token(reason, 48) and reason or 'entity-unavailable')
    r.owner, r.attachment = nil, nil
    transition(self, r, 'Recovering', 'entity-quarantined', r.failure)
    return true, 'recovering', Model.copyRow(r, false)
end

function Core:rebind(id, netId, handle, now, forceWorld)
    if self.processing or self.closed or not admitTime(self, now) then return false, 'unavailable' end
    local r = self.rows[id]
    if not r then return false, 'unavailable' end
    expire(self, r)
    if r.state ~= 'Recovering' then return false, 'invalid-state' end
    if r.netId ~= netId or r.handle ~= handle or self.netIndex[netId] ~= id
        or self.handleIndex[handle] ~= id then return false, 'identity-mismatch' end
    local to = forceWorld == true and 'Available' or r.recoverState
    r.attachment = forceWorld ~= true and r.recoverAttachment or nil
    r.recoverAt, r.recoverAttachment, r.recoverState, r.failure = nil, nil, nil, nil
    transition(self, r, to, 'entity-rebound')
    return true, 'rebound', Model.copyRow(r, false)
end

function Core:reset(now)
    if self.processing or self.closed or not admitTime(self, now) then return nil end
    self.closed = true
    local prior = {}
    for _, id in ipairs(self.order) do
        local r = self.rows[id]
        prior[#prior + 1] = Model.copyRow(r, true)
        if r.state ~= 'Removed' then remove(self, r, 'resource-reset') end
    end
    self.guard.clients, self.guard.count = {}, 0
    return prior
end

function Core:get(id)
    return Model.copyRow(self.rows[id], true)
end
function Core:snapshot()
    local rows = {}
    for _, id in ipairs(self.order) do rows[#rows + 1] = Model.copyRow(self.rows[id], false) end
    return { epoch = self.epoch, rows = rows }
end
function Core:inspect()
    local out = {}
    for i = 0, self.traceCount - 1 do
        local e = self.trace[(self.traceHead + i - 1) % self.traceCapacity + 1]
        out[#out + 1] = { time = e.time, objectId = e.objectId,
            state = e.state, revision = e.revision, event = e.event, reason = e.reason }
    end
    return out
end
return Core
