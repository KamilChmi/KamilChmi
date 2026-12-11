-- Bounded per-connection replay and rate guards for this sample's commands.
WPI = WPI or {}
local Model = assert(WPI.Model, 'Load core/model.lua first')
local Guard = {}
Guard.__index = Guard
WPI.RequestGuard = Guard

local known = {
    epoch = true, objectId = true, action = true, requestId = true, revision = true,
    operationId = true, targetId = true, destination = true
}
local action = {
    reserve = {}, retrieve = {},
    start = { operationId = true }, complete = { operationId = true }, cancel = { operationId = true },
    place = { destination = true }, transfer = { targetId = true }, accept = { operationId = true },
}
local destination = { ground = true, platform = true, storage = true }

function Guard.new(capacity, burst, refill)
    return setmetatable({ clients = {}, count = 0, capacity = capacity, burst = burst, refill = refill }, Guard)
end
function Guard:forget(player)
    if self.clients[player] then
        self.clients[player] = nil
        self.count = self.count - 1
    end
end
function Guard:allow(player, now)
    local c = self.clients[player]
    if not c then
        if self.count >= self.capacity then return nil, 'client-capacity' end
        c = { last = now, tokens = self.burst, request = 0 }
        self.clients[player] = c
        self.count = self.count + 1
    end
    local refillSteps = (now - c.last) // self.refill
    if refillSteps > 0 then
        c.tokens = math.min(self.burst, c.tokens + refillSteps)
        c.last = c.last + refillSteps * self.refill
    end
    if c.tokens <= 0 then return nil, 'rate-limited' end
    c.tokens = c.tokens - 1
    return c
end
function Guard.validate(msg)
    if type(msg) ~= 'table' or getmetatable(msg) ~= nil then return false, 'malformed' end
    local n = 0
    for k in pairs(msg) do
        n = n + 1
        if n > 8 or not known[k] then return false, 'malformed' end
    end
    if not Model.token(msg.epoch, 64) or not Model.token(msg.objectId, 48)
        or type(msg.action) ~= 'string' or not action[msg.action]
        or not Model.integer(msg.requestId, 1, 2147483647)
        or not Model.integer(msg.revision, 1, math.maxinteger)
    then return false, 'malformed' end
    local fields = action[msg.action]
    for _, k in ipairs({ 'operationId', 'targetId', 'destination' }) do
        if (fields[k] == true) ~= (msg[k] ~= nil) then
            return false, 'malformed'
        end
    end
    if (msg.operationId ~= nil and not Model.token(msg.operationId, 160))
        or (msg.targetId ~= nil and not Model.integer(msg.targetId, 1, 2147483647))
        or (msg.destination ~= nil and (type(msg.destination) ~= 'string' or not destination[msg.destination]))
    then return false, 'malformed' end
    return true
end
return Guard
