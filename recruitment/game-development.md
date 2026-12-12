<a name="game-development-recruitment"></a>

# Gameplay systems that hold up in play

**Kamil Chmielowski · Game Developer & Technical Generalist · Lead Developer at Imperial Roleplay**  
Poland · Programming since 2020 · Paid international remote work · [chmielowskikamil7@gmail.com](mailto:chmielowskikamil7@gmail.com)

I design and integrate gameplay systems, then follow them through to the player interaction, the failure path and release preparation. At [Imperial Roleplay](../experience/imperial-roleplay.md), I own those technical responsibilities as the project’s sole active developer.

**[Watch the Imperial rescue](https://www.youtube.com/watch?v=sCjpi1mm2Hg)** · **[Run the C# sample](../engineering-samples/wizzard-combat-framework/README.md)** · **[Inspect the Lua sample](../engineering-samples/wizzard-physical-interaction-framework/README.md)** · **[Contact me](#contact)**

**Choose a specialty:** [Game Programming](../services/game-development.md) · [Web Game Development](../services/web-game-development.md) · [Game UI/UX](../services/game-ui-ux.md) · [3D Modeling & Technical Art](../services/technical-art.md).

[Game tools development](../services/game-tools-development.md) · [Game backend development](../services/game-backend-development.md)

Hiring for one feature, integration or bug fix? [Start with a paid pilot](../services/game-development.md#how-we-work-together).

## Find the work that fits your team

| If your team needs… | Start here | The engineering decision |
| --- | --- | --- |
| <a name="c-and-gameplay-programming"></a>**Gameplay programming · C# and Godot** | [FORSAKEN](../case-studies/forsaken.md) · [In-engine gallery](../projects/forsaken/visual-showcase.md) · [Combat Framework and tests](../engineering-samples/wizzard-combat-framework/README.md) | Buffer a follow-up attack without cancelling commitment; resolve damage from controlled timing and contact rather than a visual cue alone. |
| **Browser game development · TypeScript and React** | [WIZZARD Drive](../case-studies/wizzard-drive.md) · [Public TypeScript sample](../engineering-samples/hotel-booking-core/src/booking-core.ts) | Clip vehicle geometry in camera space before projecting it; keep deterministic business rules in a separate, testable source sample. |
| **Multiplayer gameplay systems** | [Physical Interaction Framework](../engineering-samples/wizzard-physical-interaction-framework/docs/ARCHITECTURE.md) · [Hosted tests](https://github.com/KamilChmi/KamilChmi/actions/runs/48817522527) | Let competing users request a shared object without creating two holders; recover an interrupted transfer without replacing its logical identity. |
| <a name="vehicle-and-racing-gameplay"></a>**Vehicle gameplay** | [WARSAW RACING](../case-studies/warsaw-racing.md) · [Vehicle physics](../projects/warsaw-racing/vehicle-physics.md) | Convert input into steering, torque and surface behavior, then make race rules respond to physical movement across ordered checkpoints. |
| <a name="native-c-and-game-engine-systems"></a>**Native C++ and engine systems** | [WIZZARD4S](../case-studies/wizzard4s.md) · [Crash investigation](../projects/wizzard4s/crash-diagnostics.md) | Modernize a legacy Windows build and use matching symbols to isolate a crash before altering the affected lifecycle. |
| **Game tools programming and integration** | [DevStudio](../projects/sosnowiec-rpg/devstudio-world-editor.md) · [Asset pipeline](../projects/sosnowiec-rpg/technical-art.md) | Keep scene edits, publication and asset dependencies separate so a change can be checked before release. |
| **Game backend and persistence** | [Sosnowiec RPG SQL and recovery](../projects/sosnowiec-rpg/database-architecture.md) · [Persistent vehicles](../projects/sosnowiec-rpg/vehicle-systems.md) | Track durable ownership and operation outcomes separately from a live game entity. |
| **Game UI** | [Embedded game UI and CEF](../projects/sosnowiec-rpg/ui-and-cef-integration.md) · [Vehicle HUD](../case-studies/vehicle-hud.md) · [Interactive browser exhibit](https://chm-interactive-showcase-kamil-cde9.vercel.app/lab/vehicle-hud) | Separate the telemetry message lifecycle from instrument rendering so updates change the display without owning gameplay logic. |
| <a name="game-tools-and-development-infrastructure"></a>**Game tools and build infrastructure** | [FORSAKEN patch tooling](../projects/forsaken/development-infrastructure.md) · [WIZZARD4S build tooling](../projects/wizzard4s/build-infrastructure.md) | Check package identity, protect the installed baseline and retain a tested recovery route instead of overwriting blindly. |
| <a name="technical-art-and-animation"></a>**Technical art and animation** | [FORSAKEN technical art](../projects/forsaken/technical-art.md) · [Imperial physical interactions](../projects/imperial-fire-department/physical-interactions.md) | Align feet and weapon grips with the gameplay pose; place equipment and patient attachments in moving local frames. |
| <a name="fivem-and-multiplayer-gameplay"></a>**FiveM systems and integration** | [Imperial leadership](../experience/imperial-roleplay.md) · [Fire Department gameplay](https://www.youtube.com/watch?v=sCjpi1mm2Hg) | Carry the same patient through extraction, stretcher, ambulance and hospital handover; only advance after the required state is observed. |

## Evidence you can inspect

- **Public source and hosted tests:** [C# · 33 tests](https://github.com/KamilChmi/KamilChmi/actions/runs/48817522485) and [Lua · 99 tests](https://github.com/KamilChmi/KamilChmi/actions/runs/48817522527) passed on each of Windows and Linux. The Lua run uses portable code and mocked FiveM adapters. The separate [TypeScript sample · 10 tests](https://github.com/KamilChmi/KamilChmi/actions/runs/48791154956) is a business-rules example, not a game.
- **Recorded gameplay:** [Imperial Fire Department](https://www.youtube.com/watch?v=sCjpi1mm2Hg) is a local solo scenario. Its [source audit](../projects/imperial-fire-department/verification.md) is supported by a separate private package. The [Combat Framework Windows clip](../engineering-samples/wizzard-combat-framework/README.md#windows-gameplay) shows a different project: combat, defeat, restart and victory.
- **Project milestones:** [FORSAKEN](../projects/forsaken/verification-and-roadmap.md), [WARSAW RACING](../projects/warsaw-racing/verification.md) and [WIZZARD4S](../projects/wizzard4s/README.md) each identify the version and verification behind their claims.

[Technical evidence matrix and contribution scope](technical-skills.md) · [Full portfolio](../README.md)

## Contact

**[chmielowskikamil7@gmail.com](mailto:chmielowskikamil7@gmail.com)** · Discord: `unclewizzard_` · [Website contact](https://chm-interactive-showcase-kamil-cde9.vercel.app/contact)

I’m available for paid international remote roles and contracts in gameplay, game systems, UI and tools. I prefer written, asynchronous communication. If you have a scoped feature in mind, send the engine, target behavior and constraints so we can talk about the implementation.
