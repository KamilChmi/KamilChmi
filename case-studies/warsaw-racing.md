# WARSAW RACING

I'm building the driving, tuning, and vehicle-buying loop in Roblox. [See the dealership architecture and purchase interface](../projects/warsaw-racing/automotive-world.md).

**Vehicle simulation and open-world engineering · Roblox / Luau**  
**In development · Private implementation inspected**

[Game programming services](../services/game-development.md) · [3D and technical art](../services/technical-art.md)

In WARSAW RACING, how the car approaches a corner affects more than its feel. Driver input becomes wheel forces; the motion those forces produce determines whether the car clears the next race gate or earns drift points. Workshop setup and component damage change the same handling model that the computer-controlled opponents use.

## Selected engineering work

**Give speed, steering and grip distinct jobs.** A speed-sensitive steering request becomes distinct inner and outer front-wheel angles through Ackermann geometry. An interpolated torque curve, gearing and axle bias govern power delivery; limited-slip behavior apportions drive force based on estimated contact capacity. Ground rays feed spring load, surface grip and combined longitudinal/lateral tire-force limits. Custom Luau calculates the handling forces; Roblox integrates the contacts and rigid-body motion. [Follow the vehicle control loop](../projects/warsaw-racing/vehicle-physics.md#from-input-to-wheel-forces).

**Turn physical motion into valid race progress.** The server sweeps consecutive vehicle positions across directional gates in order, then uses accepted checkpoints and route projection to rank active entrants and validate a finish. Opponents choose steering, throttle and braking from look-ahead, curvature and nearby-car checks and drive through the same contact model. Drift events judge slip, controlled forward travel and course position rather than handbrake input alone. [Explore racing, opponents and drift](../projects/warsaw-racing/racing-systems.md).

**Connect tuning and city infrastructure to gameplay.** Component damage changes handling. The workshop validates the requested setup, checks that the parked assembly settles, then attempts to commit the purchase or rolls back. The metropolitan checkpoint includes modelled districts, obstruction-aware residential doors and a distinct preview road topology. [Workshop and tuning](../projects/warsaw-racing/vehicle-physics.md#workshop-and-tuning) · [Fleet and profiles](../projects/warsaw-racing/multiplayer-and-persistence.md) · [Open world and navigation](../projects/warsaw-racing/world-and-navigation.md).

## What has been verified

The CP10 audit reproduced **80,498 serialized instances, 880 models, 153 embedded script sources and 37,868 physical source lines**. All 153 script payloads matched the private export. These are project inventory figures, including inherited and generated material. I set the gameplay requirements, integrate changes, and review playtests. The inventory does not establish sole authorship. The original place, source, assets and other recordings remain private. The linked videos are edited public evidence, not the underlying project.

Earlier Stage 02.1.1 recording reviews show part of a race against three computer-controlled cars and a separate drift-school finish. CP10 implements one human participant with configured computer-controlled drivers and one active event per server. The earlier A* grid router is retained but disconnected from the active CP10 bootstrap. The [verification ledger](../projects/warsaw-racing/verification.md) separates earlier gameplay, static CP10 evidence and still-open runtime, persistence and performance checks. It does not claim real-vehicle correlation or a public gameplay build.

### Recorded workshop workflow

[<img src="../assets/evidence/warsaw-racing/motor-gallery-price-gate.webp" alt="WARSAW RACING: Ardent S6 in Motor Gallery with specifications, price, balance, and the insufficient funds state" width="720">](https://youtu.be/tvYAvAOxSMk)

[Motor Gallery](https://youtu.be/tvYAvAOxSMk) shows a car priced above the local balance and the resulting insufficient-funds state. The [full tuning showcase](https://youtu.be/z03YUEdWXWU) shows selecting the Ardent S6, comparing parts and returning to the road after local install feedback. Neither establishes production transactions, race results, or the exact CP10 build.

### MERIDIAN: from destination selection to arrival

[<img src="../assets/evidence/warsaw-racing/meridian-elevator-a.webp" alt="One local run of the MERIDIAN elevator, starting at Fashion Avenue" width="720">](../projects/warsaw-racing/gameplay-showcase.md#meridian-elevator-and-commercial-interiors)

I selected Sport & Technology from the Fashion Avenue landing and walked into the destination atrium. [See the paired frames and separate commercial walkthrough](../projects/warsaw-racing/gameplay-showcase.md#meridian-elevator-and-commercial-interiors). This is one local route, not a test of every floor or a hosted multiplayer session.

[Explore the WARSAW RACING engineering notes](../projects/warsaw-racing/README.md)

I share driving tests, workshop builds, and interactive spaces like MERIDIAN. [Subscribe on YouTube for the next update](https://www.youtube.com/@wizzardinteractive).

### Join the conversation

See new WARSAW RACING gameplay and discuss driving, tuning or MERIDIAN in the [official WIZZARD Interactive Discord](https://discord.gg/K6xVHGqWfK).
