# WARSAW RACING

**04.2.1 development reports:** The original showroom and two-bay tuning workshop extend the driving loop. MERIDIAN adds an urban complex with parking, elevators and a valet prototype. The historical CP10 audit and later implementation reports are separate evidence. [Urban systems and vehicle commerce](../projects/warsaw-racing/automotive-world.md).

**Vehicle simulation and open-world engineering · Roblox / Luau**  
**Stage 02.2 CP10 HIGH · In development · Private implementation inspected**

[Game programming services](../services/game-development.md) · [3D and technical art](../services/technical-art.md)

In WARSAW RACING, how the car approaches a corner affects more than its feel. Driver input becomes wheel forces; the motion those forces produce determines whether the car clears the next race gate or earns drift points. Workshop setup and component damage change the same handling model that the race AI drives.

## Selected engineering work

**Give speed, steering and grip distinct jobs.** A speed-sensitive steering request becomes distinct inner and outer front-wheel angles through Ackermann geometry. An interpolated torque curve, gearing and axle bias govern power delivery; limited-slip behavior apportions drive force based on estimated contact capacity. Ground rays feed spring load, surface grip and combined longitudinal/lateral tire-force limits. Custom Luau calculates the handling forces; Roblox integrates the contacts and rigid-body motion. [Follow the vehicle control loop](../projects/warsaw-racing/vehicle-physics.md#from-input-to-wheel-forces).

**Turn physical motion into valid race progress.** The server sweeps consecutive vehicle positions across directional gates in order, then uses accepted checkpoints and route projection to rank active entrants and validate a finish. Opponents choose steering, throttle and braking from look-ahead, curvature and nearby-car checks and drive through the same contact model. Drift events judge slip, controlled forward travel and course position rather than handbrake input alone. [Explore racing, AI and drift](../projects/warsaw-racing/racing-systems.md).

**Connect tuning and city infrastructure to gameplay.** Component damage changes handling. The workshop validates the requested setup, checks that the parked assembly settles, then attempts to commit the purchase or rolls back. The metropolitan checkpoint includes modelled districts, obstruction-aware residential doors and a distinct preview road topology. [Workshop and tuning](../projects/warsaw-racing/vehicle-physics.md#workshop-and-tuning) · [Fleet and profiles](../projects/warsaw-racing/multiplayer-and-persistence.md) · [Open world and navigation](../projects/warsaw-racing/world-and-navigation.md).

## What has been verified

The CP10 audit reproduced **80,498 serialized instances, 880 models, 153 embedded script sources and 37,868 physical source lines**. All 153 script payloads matched the private export. These are project inventory figures, including inherited and generated material. Kamil Chmielowski directs gameplay requirements, integrates changes and reviews playtests; production incorporates AI-assisted work as well as that material. The original place, source, assets and other recordings remain private. The linked December 12 showcase is the exception.

Earlier Stage 02.1.1 recording reviews show part of a race against three AI cars and a separate drift-school finish. CP10 implements one human participant with configured AI and one active event per server. The earlier A* grid router is retained but disconnected from the active CP10 bootstrap. The [verification ledger](../projects/warsaw-racing/verification.md) separates earlier gameplay, static CP10 evidence and still-open runtime, persistence and performance checks. It does not claim real-vehicle correlation or a public gameplay build.

### Recorded workshop workflow

[<img src="../assets/evidence/warsaw-racing/warsaw-racing-showcase-cover.webp" alt="AI-generated WARSAW RACING promotional artwork: blue sedan drifting, with workshop UI and vehicle telemetry" width="720">](https://youtu.be/z03YUEdWXWU)

*Promotional artwork inspired by the project. Watch the actual recorded gameplay below.* AI-generated cover, not an in-engine screenshot.

[Watch the 3:05 local showcase](https://youtu.be/z03YUEdWXWU) or [jump to customization](https://youtu.be/z03YUEdWXWU?t=131). The sequence goes from selecting the Ardent S6 and driving into a service bay to comparing parts, seeing installation and credit feedback, and returning to the road. It shows the local interaction and UI; it does not verify production transactions, race results or the exact CP10 build. [Chapters and technical context](../projects/warsaw-racing/gameplay-showcase.md).

[Explore the WARSAW RACING engineering notes](../projects/warsaw-racing/README.md)

**Working on something similar?** [Vehicle gameplay or race systems support](../services/game-development.md#additional-engineering-support) · [Contact](https://chm-interactive-showcase-kamil-cde9.vercel.app/contact)
