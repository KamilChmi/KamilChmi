WPI = WPI or {}
WPI.Config = {
    -- Example: an isolated GTA V Legacy test session on the LSIA apron.
    -- Calibrate stock cart attachment offsets on your own artifact before a public demo.
    caseId = 'case-01',
    platformId = 'platform',
    storageId = 'storage',
    case = { x=-1285.00, y=-3380.50, z=13.96, heading=58.0, model='prop_tool_box_04' },
    platform = { x=-1281.50, y=-3376.50, z=13.95, heading=58.0, model='caddy3', vehicleType='automobile' },
    storage = { x=-1287.00, y=-3382.00, z=13.95, heading=58.0 },
    cargoOffset = { x=0.0, y=-0.92, z=0.91 },
    interactionRadius = 2.3,
    transferRadius = 2.4,
    holdRadius = 3.2,
    reconcileRadius = 4.2,
    displayDistance = 32.0,
    timing = { minAnimationMs=550, timeoutMs=7000, reconcileGraceMs=2300, sweepMs=400, platformRetryMs=1600, provisionLimit=8 },
    timeoutMs = 7000,
    bucket = 0,
    requireUseAce = false,
    ace = { use='wpi.use', inspect='wpi.inspect', reset='wpi.reset' },
    events = { request='wpi:request', sync='wpi:sync', snapshot='wpi:snapshot', update='wpi:update', result='wpi:result' },
    markers = { id='wpi:id', epoch='wpi:epoch' }
}
return WPI.Config
