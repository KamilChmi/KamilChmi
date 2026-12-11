# WARSAW RACING engineering notes

WARSAW RACING is a Roblox/Luau development project. These pages describe a static audit of the supplied Stage 02.2 CP10 HIGH place. They explain the design and which code is connected to the runtime; they do not distribute the place, its scripts or its assets.

| Topic | What to look for |
| --- | --- |
| [Vehicle physics](vehicle-physics.md) | Input ownership, torque curves, Ackermann steering, ground contacts, damage and workshop setup |
| [Racing systems](racing-systems.md) | Ordered checkpoint sweeps, route projection, physical AI opponents, drift scoring and results |
| [Multiplayer and persistence](multiplayer-and-persistence.md) | Driver and vehicle identity, fleet lifecycle and server-side profile boundaries |
| [World and navigation](world-and-navigation.md) | District geometry, physical residential doors, embedded A* and preview topology |
| [Verification](verification.md) | Reproduced inventory, active-versus-legacy distinction, prior footage and unresolved checks |

The engineering themes are transferable beyond Roblox. This audit does not establish experience implementing an independent rigid-body engine or reproducing these systems in another engine.

[Project case study](../../case-studies/warsaw-racing.md)
