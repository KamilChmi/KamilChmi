-- Local replica only. Never authorizes a gameplay action.
WPI = WPI or {}
local Sync = {}
Sync.__index = Sync

local states = {
    Available = true, Reserved = true, PickingUp = true, Carried = true, Transferring = true,
    Placing = true, Stored = true, Recovering = true, Removed = true
}

local function token(value, maxLength)
    return type(value) == 'string' and #value > 0 and #value <= maxLength
end

local function integer(value, lo, hi)
    return type(value) == 'number' and value >= lo and value <= hi and value % 1 == 0
end

local function optionalInteger(value, lo, hi)
    return value == nil or integer(value, lo, hi)
end

local function cloneRow(row, objectId)
    if type(row) ~= 'table' or row.id ~= objectId or not states[row.state]
        or not integer(row.revision, 0, 9007199254740991)
        or not integer(row.generation, 0, 9007199254740991)
        or not optionalInteger(row.netId, 0, 65535)
        or not optionalInteger(row.owner, 1, 65535)
        or not optionalInteger(row.reservation, 1, 65535)
        or not optionalInteger(row.targetId, 1, 65535)
        or not optionalInteger(row.recoveryAttempts, 0, 64)
        or (row.operationId ~= nil and not token(row.operationId, 192))
        or (row.failure ~= nil and not token(row.failure, 192))
        or (row.destination ~= nil and row.destination ~= 'ground'
            and row.destination ~= 'platform' and row.destination ~= 'storage') then
        return nil
    end

    local attachment = row.attachment
    if attachment ~= nil then
        if type(attachment) ~= 'table'
            or (attachment.kind ~= 'player' and attachment.kind ~= 'platform' and attachment.kind ~= 'storage')
            or (attachment.kind == 'player' and not integer(attachment.id, 1, 65535))
            or (attachment.kind ~= 'player' and attachment.id ~= attachment.kind) then
            return nil
        end
        attachment = {kind = attachment.kind, id = attachment.id}
    end

    return {
        id = row.id, state = row.state, netId = row.netId, revision = row.revision, generation = row.generation,
        owner = row.owner, reservation = row.reservation, operationId = row.operationId,
        targetId = row.targetId, destination = row.destination, failure = row.failure,
        recoveryAttempts = row.recoveryAttempts, attachment = attachment
    }
end

local function clonePlatform(value)
    if value == nil then return nil, true end
    if type(value) ~= 'table' then return nil, false end
    if value.marker ~= nil and not token(value.marker, 192) then return nil, false end
    if value.netId == nil then return nil, true end
    if not integer(value.netId, 1, 65535) then return nil, false end
    return {netId = value.netId, marker = value.marker}, true
end

function Sync.new(caseId)
    return setmetatable({caseId = caseId, epoch = nil, row = nil, platform = nil,
        caseMarker = nil, retired = {}}, Sync)
end

function Sync:applySnapshot(message)
    if type(message) ~= 'table' or not token(message.epoch, 128)
        or type(message.rows) ~= 'table'
        or (message.caseMarker ~= nil and not token(message.caseMarker, 192)) then
        return false, 'bad-snapshot'
    end
    local platform, validPlatform = clonePlatform(message.platform)
    if not validPlatform then return false, 'bad-platform' end

    local row, count = nil, 0
    for _, candidate in pairs(message.rows) do
        count = count + 1
        if count > 1 then return false, 'unexpected-object' end
        row = cloneRow(candidate, self.caseId)
        if not row then return false, 'bad-row' end
    end
    if self.epoch ~= message.epoch then
        for _, epoch in ipairs(self.retired) do
            if epoch == message.epoch then return false, 'retired-epoch' end
        end
        if self.epoch then
            if #self.retired >= 8 then table.remove(self.retired, 1) end
            self.retired[#self.retired + 1] = self.epoch
        end
        self.epoch, self.row, self.platform, self.caseMarker =
            message.epoch, row, platform, message.caseMarker
        return true, 'new-epoch'
    end
    if self.row and not row then return false, 'missing-object' end
    if self.row and row.revision < self.row.revision then return false, 'old-snapshot' end
    if self.row and row.revision == self.row.revision and (self.row.generation ~= row.generation
        or self.row.state ~= row.state or self.row.netId ~= row.netId) then
        return false, 'conflicting-snapshot'
    end
    self.row, self.platform, self.caseMarker = row, platform, message.caseMarker
    return true, 'snapshot'
end

function Sync:applyUpdate(message)
    if type(message) ~= 'table' or not token(message.epoch, 128) then return false, 'bad-update' end
    if not self.epoch or self.epoch ~= message.epoch then return false, 'sync-required' end
    local row, platform, validPlatform = cloneRow(message.row, self.caseId), clonePlatform(message.platform)
    if not row or not validPlatform then return false, 'bad-row' end
    if message.caseMarker ~= nil and not token(message.caseMarker, 192) then return false, 'bad-marker' end
    if self.row and row.revision <= self.row.revision then return false, 'stale-update' end
    if self.row and row.generation < self.row.generation then return false, 'generation-mismatch' end
    self.row, self.platform, self.caseMarker = row, platform, message.caseMarker
    return true, 'update'
end

function Sync:applyResult(message)
    if type(message) ~= 'table' or self.epoch ~= message.epoch or not self.epoch
        or not integer(message.requestId, 1, 9007199254740991)
        or type(message.ok) ~= 'boolean' or not token(message.code, 192) then
        return false, 'bad-result'
    end
    -- Replies do not override the row; only snapshots and revisioned broadcasts do.
    return true, message.code
end

WPI.ClientSync = Sync
return Sync
