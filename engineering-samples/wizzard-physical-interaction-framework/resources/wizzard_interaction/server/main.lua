local cfg=assert(WPI.Config)
local native=_G
local world=WPI.World.new(native,cfg)

-- Extend the game timer across its 32-bit rollover. Core clocks never go
-- backward, and no caller-provided wall clock participates in authority.
local prev,clock=nil,0
local function now()
    local current=GetGameTimer() & 0xFFFFFFFF
    if prev then
        local delta=(current-prev)&0xFFFFFFFF
        if delta<0x80000000 then clock=clock+delta end
    end
    prev=current
    return clock
end

local epochSequence=0
local function nextEpoch()
    epochSequence=epochSequence+1
    -- A routing/stale identifier, not an authorization secret.
    return ('wpi-%x-%x-%06x-%x'):format(os.time(),GetGameTimer()&0xFFFFFFFF,math.random(0,0xFFFFFF),epochSequence)
end

local function send(event,destination,body)
    TriggerClientEvent(event,destination,body)
end

local service=WPI.Service.new(cfg,world,now,send,nextEpoch)
RegisterNetEvent(cfg.events.request,function(message)
    local actor=source
    service:request(actor,message)
end)
RegisterNetEvent(cfg.events.sync,function()
    local actor=source
    service:sync(actor)
end)

AddEventHandler('playerDropped',function()
    local actor=source
    service:disconnect(actor)
end)
AddEventHandler('onResourceStop',function(resource)
    if resource==GetCurrentResourceName() then service:stop() end
end)

for _,name in ipairs({'wpi_inspect','wpi_reservations','wpi_revisions','wpi_recovery'}) do
    RegisterCommand(name,function(src)
        local result=service:diagnostic(src,name)
        if not result then return end
        if src==0 then print(('[WPI %s] %s'):format(name,json.encode(result)))
        else send('wpi:diag',src,result) end
    end,false)
end
RegisterCommand('wpi_reset',function(src,args)
    -- Separate confirmation word prevents accidental resets on a shared test session.
    if args[1]~='confirm' or not service:reset(src) then
        if src==0 then print('[WPI] Usage: wpi_reset confirm') end
        return
    end
    print('[WPI] Authorized reset; old entity references and operations invalidated.')
end,false)

CreateThread(function()
    while not service.stopped do
        service:tick()
        Wait(cfg.timing.sweepMs)
    end
end)
