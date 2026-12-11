-- Best-effort presentation of an authoritative attachment. This module never spawns or replaces cargo.
WPI = WPI or {}
local Physical = {}
Physical.__index = Physical

function Physical.new(config, api)
    return setmetatable({config = config, api = api or _G, attempts = 0, nextRequest = 0,
        token = nil, status = 'unsynchronized', settled = nil, storageConfirmed = false,
        applyAttempts = 0, nextApply = 0, hadControl = nil}, Physical)
end

function Physical:reset()
    self.attempts, self.nextRequest = 0, 0
    self.token, self.settled, self.status = nil, nil, 'unsynchronized'
    self.storageConfirmed, self.applyAttempts, self.nextApply, self.hadControl = false, 0, 0, nil
end

function Physical:resolve(netId, model, marker, epoch)
    local A = self.api
    if type(netId) ~= 'number' or netId < 1 or not marker or not epoch
        or not A.NetworkDoesEntityExistWithNetworkId(netId) then
        return nil, 'streaming'
    end
    local entity = A.NetworkGetEntityFromNetworkId(netId)
    if entity == 0 or not A.DoesEntityExist(entity) or A.GetEntityModel(entity) ~= A.GetHashKey(model) then
        return nil, 'wrong-entity'
    end
    local state = A.Entity(entity).state
    if state['wpi:id'] ~= marker or state['wpi:epoch'] ~= epoch then
        return nil, 'identity-not-observed'
    end
    return entity
end

function Physical:case(sync)
    if not sync.row or not sync.epoch then return nil, 'unsynchronized' end
    return self:resolve(sync.row.netId, self.config.case.model, sync.caseMarker or sync.row.id, sync.epoch)
end

function Physical:platform(sync)
    if not sync.platform or not sync.epoch then return nil, 'streaming' end
    return self:resolve(sync.platform.netId, self.config.platform.model,
        sync.platform.marker or self.config.platformId, sync.epoch)
end

function Physical:player(serverId)
    local A = self.api
    local player = A.GetPlayerFromServerId(serverId)
    if player == -1 or not A.NetworkIsPlayerActive(player) then return nil end
    local ped = A.GetPlayerPed(player)
    if ped == 0 or not A.DoesEntityExist(ped) or A.IsEntityDead(ped) then return nil end
    return ped
end

function Physical:apply(sync, localId, now)
    local A, row = self.api, sync.row
    if not row or row.state == 'Removed' or row.state == 'Recovering' then
        self.status = row and row.state:lower() or 'unsynchronized'
        return self.status
    end

    local entity, reason = self:case(sync)
    if not entity then self.status = reason; return self.status end

    local attachment, target, bone, x, y, z, rx, ry, rz
    attachment = row.attachment
    if attachment and attachment.kind == 'player' then
        target = self:player(attachment.id)
        if not target then self.status = 'waiting-for-carrier'; return self.status end
        bone = A.GetPedBoneIndex(target, 57005) -- Right hand.
        if bone < 0 then self.status = 'missing-hand-bone'; return self.status end
        x, y, z, rx, ry, rz = 0.18, 0.03, -0.07, 0.0, 90.0, 12.0
    elseif attachment and attachment.kind == 'platform' then
        target = self:platform(sync)
        if not target then self.status = 'waiting-for-platform'; return self.status end
        local offset = self.config.cargoOffset or {x = 0.0, y = -0.92, z = 0.91}
        bone, x, y, z, rx, ry, rz = -1, offset.x, offset.y, offset.z, 0.0, 0.0, 0.0
    end

    local key = sync.epoch .. ':' .. row.revision .. ':' .. entity .. ':' .. tostring(target)
    if self.token ~= key then
        self.token, self.attempts, self.nextRequest, self.settled = key, 0, now, nil
        self.storageConfirmed, self.applyAttempts, self.nextApply, self.hadControl = false, 0, now, nil
    end
    if target and A.IsEntityAttachedToEntity(entity, target) then
        self.status = 'attached-' .. attachment.kind
        return self.status
    end

    local hasControl = A.NetworkHasControlOfEntity(entity)
    if hasControl and self.hadControl == false then
        self.applyAttempts, self.nextApply, self.settled, self.storageConfirmed = 0, now, nil, false
    end
    self.hadControl = hasControl
    if not hasControl then
        -- Only the authoritative local carrier, or current platform driver, may proactively
        -- request the cargo. Other peers wait for normal migration. Two attempts per row.
        local candidate = attachment and ((attachment.kind == 'player' and attachment.id == localId)
            or (attachment.kind == 'platform' and A.GetPedInVehicleSeat(target, -1) == A.PlayerPedId()))
        if candidate and self.attempts < 2 and now >= self.nextRequest then
            self.attempts, self.nextRequest = self.attempts + 1, now + 325
            A.NetworkRequestControlOfEntity(entity)
        end
        self.status = 'waiting-for-network-control'
        return self.status
    end
    if target then
        if self.applyAttempts >= 3 then
            self.status = 'attachment-not-confirmed'
            return self.status
        end
        if now < self.nextApply then self.status = 'attachment-pending'; return self.status end
        self.applyAttempts, self.nextApply = self.applyAttempts + 1, now + 250
        A.FreezeEntityPosition(entity, false)
        if A.IsEntityAttached(entity) then A.DetachEntity(entity, true, true) end
        A.AttachEntityToEntity(entity, target, bone, x, y, z, rx, ry, rz,
            false, false, false, attachment.kind == 'player', 2, true)
        self.status = A.IsEntityAttachedToEntity(entity, target)
            and ('attached-' .. attachment.kind)
            or (self.applyAttempts >= 3 and 'attachment-not-confirmed' or 'attachment-pending')
        return self.status
    end

    local stored = attachment and attachment.kind == 'storage'
    if self.settled ~= key or A.IsEntityAttached(entity) then
        if A.IsEntityAttached(entity) then A.DetachEntity(entity, true, true) end
        A.FreezeEntityPosition(entity, false)
        -- Settle vertically in the actual interaction area; never snap to a remote marker.
        self.storageConfirmed = stored and A.PlaceObjectOnGroundProperly(entity) == true
        if self.storageConfirmed then A.FreezeEntityPosition(entity, true) end
        self.settled = key
    end
    self.status = stored and (self.storageConfirmed and 'storage' or 'storage-not-confirmed') or 'ground'
    return self.status
end

function Physical:cleanup(sync, localId)
    local A, row = self.api, sync.row
    local entity = self:case(sync)
    if entity and row.attachment and row.attachment.kind == 'player' and row.attachment.id == localId
        and A.NetworkHasControlOfEntity(entity) and A.IsEntityAttached(entity) then
        A.DetachEntity(entity, true, true)
        A.FreezeEntityPosition(entity, false)
    end
    self:reset()
end

WPI.ClientPhysics = Physical
return Physical
