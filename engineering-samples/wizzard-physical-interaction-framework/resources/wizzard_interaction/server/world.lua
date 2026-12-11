WPI = WPI or {}

local World = {}
World.__index = World

local function finite(n)
    return type(n)=='number' and n==n and n~=math.huge and n~=-math.huge
end

function World.distance(a,b)
    if a==nil or b==nil then return math.huge end
    return ((a.x-b.x)^2+(a.y-b.y)^2+(a.z-b.z)^2)^0.5
end

function World.new(natives,config)
    return setmetatable({ n=natives, cfg=config },World)
end

local function sameModel(a,b)
    if type(a)~='number' or type(b)~='number' then return false end
    local x,y=math.tointeger(a),math.tointeger(b)
    return x~=nil and y~=nil and (x & 0xFFFFFFFF)==(y & 0xFFFFFFFF)
end

function World:position(handle)
    if type(handle)~='number' or handle==0 or not self.n.DoesEntityExist(handle) then return nil end
    local v=self.n.GetEntityCoords(handle)
    if v and finite(v.x) and finite(v.y) and finite(v.z) then return {x=v.x,y=v.y,z=v.z} end
end

function World:speed(handle)
    if not self.n.GetEntityVelocity or not handle or handle==0 then return nil end
    local ok,v=pcall(self.n.GetEntityVelocity,handle)
    if ok and (type(v)=='table' or type(v)=='vector3') and finite(v.x) and finite(v.y) and finite(v.z) then
        return (v.x*v.x+v.y*v.y+v.z*v.z)^0.5
    end
end

function World:player(id)
    if type(id)~='number' or id<1 or id%1~=0 or not self.n.GetPlayerName(id) then return nil,'player_missing' end
    local ped=self.n.GetPlayerPed(id)
    local pos=self:position(ped)
    if not pos then return nil,'actor_unavailable' end
    local hp=self.n.GetEntityHealth(ped)
    if not finite(hp) then return nil,'actor_unavailable' end
    if hp<=0 then return nil,'actor_dead' end
    if self.n.GetPlayerRoutingBucket(id)~=self.cfg.bucket then return nil,'wrong_routing_bucket' end
    local vehicle=self.n.GetVehiclePedIsIn(ped,false)
    if type(vehicle)~='number' then return nil,'actor_unavailable' end
    if vehicle~=0 then return nil,'actor_in_vehicle' end
    return { ped=ped, pos=pos, id=id }
end

function World:can(id,permission)
    return id==0 or (type(id)=='number' and self.n.IsPlayerAceAllowed(id,permission)==true)
end

-- A net ID is only an address. Own handle, reverse lookup, model and replicated tag all
-- have to agree. Tags aid reuse detection and client presentation, never authorize writes.
function World:valid(pin, requireNetwork)
    if not pin or not self.n.DoesEntityExist(pin.handle) or not sameModel(self.n.GetEntityModel(pin.handle),pin.model) then return false end
    if self.n.GetEntityRoutingBucket and self.n.GetEntityRoutingBucket(pin.handle)~=self.cfg.bucket then return false end
    local bag=self.n.Entity(pin.handle).state
    if bag[self.cfg.markers.id]~=pin.id or bag[self.cfg.markers.epoch]~=pin.epoch then return false end
    if requireNetwork then
        local id=self.n.NetworkGetNetworkIdFromEntity(pin.handle)
        return pin.netId and id==pin.netId and self.n.NetworkGetEntityFromNetworkId(id)==pin.handle
    end
    return true
end

function World:network(pin)
    if not self:valid(pin,false) then return nil end
    local id=self.n.NetworkGetNetworkIdFromEntity(pin.handle)
    if type(id)=='number' and id>0 and self.n.NetworkGetEntityFromNetworkId(id)==pin.handle then return id end
end

function World:spawn(kind,id,point,epoch)
    local n=self.n
    local hash=(n.joaat or n.GetHashKey)(point.model)
    local made,handle
    if kind=='platform' then
        made,handle=pcall(n.CreateVehicleServerSetter,hash,point.vehicleType,point.x,point.y,point.z,point.heading)
    else
        local spawn=n.CreateObjectNoOffset or n.CreateObject
        made,handle=pcall(spawn,hash,point.x,point.y,point.z,true,true,false)
    end
    if not made or type(handle)~='number' or handle==0 or not n.DoesEntityExist(handle) then return nil,'spawn-unavailable' end
    -- Own this exact allocation before any tag/setup that can temporarily fail.
    local pin={handle=handle,model=hash,id=id,epoch=epoch,kind=kind}
    local configured=pcall(function()
        n.SetEntityRoutingBucket(handle,self.cfg.bucket)
        n.SetEntityOrphanMode(handle,2)
        if kind~='platform' and n.SetEntityHeading then n.SetEntityHeading(handle,point.heading) end
        local bag=n.Entity(handle).state
        bag:set(self.cfg.markers.id,id,true)
        bag:set(self.cfg.markers.epoch,epoch,true)
    end)
    if not configured or not self:valid(pin,false) then
        -- Native allocation just returned and has never been published; clean up this exact allocation.
        if n.DoesEntityExist(handle) and sameModel(n.GetEntityModel(handle),hash) then n.DeleteEntity(handle) end
        return nil,'spawn-tag-failed'
    end
    pin.netId=self:network(pin)
    return pin
end

function World:erase(pin)
    -- If a slot is already gone or identity differs, do not delete what replaced it.
    if not self:valid(pin,false) then return end
    local actual=self.n.NetworkGetNetworkIdFromEntity(pin.handle)
    -- If a tagged local handle now identifies another network slot, do not
    -- erase it. Zero means no observed network ref, not a reused positive slot.
    if pin.netId and actual~=0 and actual~=pin.netId then return end
    self.n.DeleteEntity(pin.handle)
end

WPI.World = World
return World
