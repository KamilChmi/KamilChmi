-- Engine-independent lifecycle contracts; there are no FiveM calls here.
WPI = WPI or {}
local Model = {}
WPI.Model = Model

Model.states = {
    Available = true, Reserved = true, PickingUp = true, Carried = true,
    Transferring = true, Placing = true, Stored = true, Recovering = true, Removed = true
}
local allowed = {
    Available = { Reserved = true, Recovering = true, Removed = true },
    Stored = { Reserved = true, Recovering = true, Removed = true },
    Reserved = { PickingUp = true, Available = true, Stored = true, Recovering = true, Removed = true },
    PickingUp = { Carried = true, Available = true, Stored = true, Recovering = true, Removed = true },
    Carried = { Transferring = true, Placing = true, Available = true, Recovering = true, Removed = true },
    Transferring = { Carried = true, Available = true, Recovering = true, Removed = true },
    Placing = { Carried = true, Available = true, Stored = true, Recovering = true, Removed = true },
    Recovering = { Available = true, Stored = true, Removed = true },
    Removed = {},
}
function Model.legal(from, to)
    return allowed[from] ~= nil and allowed[from][to] == true
end
function Model.integer(value, lo, hi)
    return type(value) == 'number' and value >= lo and value <= hi and value % 1 == 0
end
function Model.token(value, maxlen)
    return type(value) == 'string' and #value >= 1 and #value <= maxlen
        and value:match('^[%w_:%-]+$') ~= nil
end
function Model.copyAttachment(value)
    return value and { kind = value.kind, id = value.id } or nil
end
function Model.copyRow(r, private)
    if not r then return nil end
    return {
        id = r.id, state = r.state, netId = r.netId, owner = r.owner,
        reservation = r.reservation, operationId = r.operationId,
        revision = r.revision, generation = r.generation,
        attachment = Model.copyAttachment(r.attachment),
        failure = r.failure, recoveryAttempts = r.recoveryAttempts,
        targetId = r.targetId, destination = r.destination,
        operationStartedAt = r.operationStartedAt, deadline = r.deadline,
        handle = private and r.handle or nil,
        recoveryAttachment = private and Model.copyAttachment(r.recoverAttachment) or nil,
    }
end
return Model
