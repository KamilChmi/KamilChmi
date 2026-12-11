# WARSAW RACING

**Vehicle simulation and open-world gameplay · Roblox / Luau**  
**Stage 02.2 CP10 HIGH · Development project · Documentation only**

WARSAW RACING combines a city driving environment with a tunable vehicle model, race events and judged drift routes. Its clearest engineering example is the connection between the driver’s input and the result of a race: vehicle code applies forces to the car, while a separate rules layer reads the resulting motion and determines which checkpoints count.

## Selected engineering work

| Area | Concrete example |
| --- | --- |
| Vehicle handling | A speed-sensitive steering request becomes distinct inner and outer front-wheel angles through Ackermann geometry. Ground probes feed suspension load, surface grip and combined longitudinal/lateral tire-force limits. Roblox integrates the resulting forces and contacts. |
| Racing and opponent behavior | Server-sampled movement crosses directional checkpoint gates in order. Opponents choose steering, throttle and braking with look-ahead, curvature and nearby-car checks, then use the same vehicle solver rather than moving along a scripted transform. |
| Drift, damage and upgrades | Drift scoring uses physical slip, controlled forward travel and course position rather than handbrake input alone. Component damage changes handling. The workshop validates a configuration, checks that the parked assembly settles, then attempts to commit the purchase or rolls back. |
| City systems | The metropolitan checkpoint includes modelled districts, residential door interactions and a separate preview road topology. Its earlier grid-routing component demonstrates A* and a binary min-heap; that component is not connected to the active CP10 bootstrap. |

## What has been verified

The CP10 place was parsed and all 153 embedded script sources were compared with the supplied private export. Static review traced the active vehicle, fleet and race bootstrap. Earlier Stage 02.1.1 recording reviews document part of a race with three AI opponents and a separate drift-school run that reached results. They are evidence for those earlier sessions, not full validation of CP10.

The current race service starts one human participant with configured AI opponents and allows one active event per server. It is not human matchmaking. No new Roblox Studio run, production save/rejoin test, frame-rate benchmark, real-vehicle correlation or public gameplay build is claimed.

Kamil Chmielowski directs the project and its gameplay requirements, integrates builds and reviews owner playtests. The inventory includes AI-assisted, generated and inherited development material; its counts are not a measure of independently authored code or assets. The place, source and recordings remain private.

**Engineering notes:** [Overview](../projects/warsaw-racing/README.md) · [Vehicle physics](../projects/warsaw-racing/vehicle-physics.md) · [Racing systems](../projects/warsaw-racing/racing-systems.md) · [Multiplayer and persistence](../projects/warsaw-racing/multiplayer-and-persistence.md) · [World and navigation](../projects/warsaw-racing/world-and-navigation.md) · [Verification](../projects/warsaw-racing/verification.md)
