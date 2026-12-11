# Game development recruitment

**Kamil Chmielowski · Gameplay Systems & Multiplayer Infrastructure**  
Poland · Programming since 2020 · Available for paid international remote work · Written, asynchronous communication

**Start here:** [Run the C# sample](../engineering-samples/wizzard-combat-framework/README.md) · [Watch Imperial Fire Department (3:28)](https://www.youtube.com/watch?v=sCjpi1mm2Hg) · [Inspect the Lua sample](../engineering-samples/wizzard-physical-interaction-framework/README.md) · [Technical evidence matrix](technical-skills.md)

## Gameplay programming

- **[WIZZARD Combat Framework](../engineering-samples/wizzard-combat-framework/README.md):** C# combat rules with a fixed tick, bounded input buffering and hit deduplication. [Windows and Linux CI](https://github.com/KamilChmi/KamilChmi/actions/runs/48797156290) passed 33 xUnit cases on each OS. Linux Godot headless verification and an owner-reported Windows launch are separate from graphical acceptance.
- **[FORSAKEN](../case-studies/forsaken.md):** Original third-person action RPG in Godot .NET. Read how animation-driven blade poses feed physics contact queries, how buffered attacks commit and how the Frost Warden encounter changes across phases. The game is unreleased; earlier gameplay evidence does not certify the current build.
- **[Imperial Fire Department](../case-studies/emergency-response.md):** The same patient passes through extraction, stretcher transport, ambulance loading and hospital handover. [Local gameplay](https://www.youtube.com/watch?v=sCjpi1mm2Hg) shows the rescue flow using normal controls; the footage is not an independent multiplayer test.

## Multiplayer and game systems

- **[WIZZARD Physical Interaction Framework](../engineering-samples/wizzard-physical-interaction-framework/README.md):** Standalone Lua/CfxLua sample. Its server-side reservation prevents two simultaneous claims from owning the same object. Revision checks and recovery cover interrupted transfers and disconnects. [CI](https://github.com/KamilChmi/KamilChmi/actions/workflows/wizzard-physical-interaction.yml) covers portable Lua, mocked adapters and installer fixtures; an actual FiveM two-client session is pending.
- **[Imperial Fire Department](../case-studies/emergency-response.md):** Physical entity identity and recoverable gameplay transitions in a FiveM rescue scenario.
- **[WIZZARD4S service architecture](../projects/wizzard4s/server-architecture.md):** Sanitized description of local service orchestration and SQL Server compatibility. No proprietary protocol or configuration is available for distribution.

## Native C++ and engine modernization

**[WIZZARD4S](../case-studies/wizzard4s.md)** documents a legacy MMORPG client build in MSVC, Win32 and Direct3D 9, plus a [symbolized crash investigation](../projects/wizzard4s/crash-diagnostics.md). The report records a Windows build and launch; current world entry and broader renderer regression testing are not established. The original codebase is third-party.

## Game UI and technical art

- **[Imperial Vehicle HUD](../case-studies/vehicle-hud.md):** Lua telemetry integration and HTML/CSS/JavaScript presentation. [Try the independent browser HUD](https://chm-interactive-showcase-kamil-cde9.vercel.app/lab/vehicle-hud), separate from the Imperial integration.
- **[FORSAKEN technical art](../projects/forsaken/technical-art.md):** Documented procedural rigging, foot placement, PBR materials, shader effects and their integration with gameplay.
- **[WIZZARD Drive](../case-studies/wizzard-drive.md):** Browser rendering comparison for procedural vehicle geometry and near-field clipping. This is not a native-engine benchmark.

## Game development tools and infrastructure

- **[FORSAKEN development infrastructure](../projects/forsaken/development-infrastructure.md):** Conditional preparation, integrity manifests, baseline validation, incremental delivery and rollback.
- **[WIZZARD4S build infrastructure](../projects/wizzard4s/build-infrastructure.md):** Native compilation and diagnostic tooling, with a documented full-build measurement and incremental effectiveness still unverified.
- **[Hotel Booking Core](../engineering-samples/hotel-booking-core/README.md):** Supporting TypeScript source sample covering deterministic rules and edge-case tests outside games.

The public samples were built with AI assistance and disclose their scope. The larger private projects are presented as technical case studies, not as evidence of independently authored code or paid studio tenure.

[Contact WIZZARD Interactive](https://chm-interactive-showcase-kamil-cde9.vercel.app/contact) · [Full portfolio](../README.md)
