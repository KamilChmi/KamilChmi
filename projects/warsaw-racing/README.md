# WARSAW RACING engineering notes

**04.2.1 development reports:** The original showroom and two-bay tuning workshop extend the driving loop. MERIDIAN adds an urban complex with parking, elevators and a valet prototype. The historical CP10 audit and later implementation reports are separate evidence. [Workshop, Motor Gallery, MERIDIAN and WR-DIFF-1](automotive-world.md).

A driver’s steering, braking and throttle become wheel forces. The simulated motion then feeds checkpoints, opponent behavior, scoring and the UI. These notes follow that chain through the Stage 02.2 CP10 HIGH Roblox/Luau project, including what happens when the car is damaged, tuned, stored or entered in a race.

[Watch the 3:05 gameplay and workshop showcase](https://youtu.be/z03YUEdWXWU) · [Chapter guide and verification boundaries](gameplay-showcase.md). The edited local footage is a separate evidence source from the CP10 audit.

| Engineering challenge | Inside the implementation |
| --- | --- |
| [Shape the car’s response at the contact patch](vehicle-physics.md) | Input ownership, torque curves, Ackermann steering, surface grip, damage and workshop setup |
| [Make the race result follow the actual drive](racing-systems.md) | Ordered checkpoint sweeps, route projection, physics-driven opponents, drift scoring and results |
| [Turn a garage record into a simulated vehicle](multiplayer-and-persistence.md) | Driver and vehicle identity, staged fleet lifecycle and server-side profile boundaries |
| [Connect roads, districts and physical spaces](world-and-navigation.md) | World geometry, residential doors, embedded A* and a separate preview topology |
| [Separate CP10 inspection from earlier gameplay](verification.md) | Reproduced inventory, active-versus-legacy distinction, prior footage and unresolved checks |

[Project case study](../../case-studies/warsaw-racing.md). The place, scripts and assets remain private. The work demonstrates a custom handling layer on Roblox physics, not a standalone rigid-body engine or implementation in another engine.

### Join the conversation

See new WARSAW RACING gameplay and discuss driving, tuning or MERIDIAN in the [official WIZZARD Interactive Discord](https://discord.gg/K6xVHGqWfK).
