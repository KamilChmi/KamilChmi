<a name="game-development-recruitment"></a>

# Game development recruitment

<a name="gameplay-systems-that-hold-up-in-play"></a>

**Kamil Chmielowski · Gameplay & Systems Programmer**  
**Founder & Game Developer — WIZZARD Interactive**  
**[Lead Developer — Imperial Roleplay](../experience/imperial-roleplay.md) (independent project)**

Poland · Programming since 2020 · Paid international remote work · [chmielowskikamil7@gmail.com](mailto:chmielowskikamil7@gmail.com)

At WIZZARD Interactive, I set the direction for my games and work in C++, C#, Lua, and Luau on combat, vehicle systems, game UI, and native client integration. At Imperial Roleplay, I define FiveM gameplay architecture, decide what to build next, implement and integrate Lua systems, diagnose regressions, and prepare releases. I'm available for scoped, paid gameplay features and debugging work, with a reproducible handoff.

**Evidence in 60 seconds**

| Work | See it in play | Inspect the engineering |
| --- | --- | --- |
| FORSAKEN · C# and Godot | [Frost Warden fight](https://youtu.be/r5luXX3pOuk) · [Equipment and merchant UI](../projects/forsaken/visual-showcase.md#gameplay-videos) | [Related standalone C# combat sample](https://github.com/KamilChmi/wizzard-combat-framework) |
| WARSAW RACING · Luau and Roblox | [Motor Gallery price eligibility](https://youtu.be/tvYAvAOxSMk) · [MERIDIAN elevator sequence](../projects/warsaw-racing/gameplay-showcase.md#meridian-elevator-and-commercial-interiors) | [Handling and workshop case study](../case-studies/warsaw-racing.md) · [Roblox Engineering](https://github.com/KamilChmi/wizzard-roblox-engineering) (standalone elevator policy) |
| WIZZARD4S · C++ and DirectX | [Offline DX12 Iberia](../projects/wizzard4s/dx12-local-world.md) · [Historical D3D9 video](https://youtu.be/N_75ZfVTP1o) | [Flagship engineering case study](../projects/wizzard4s/README.md) · [Standalone samples](../engineering-samples/wizzard4s/README.md) |

[Imperial rescue: recorded solo run](https://www.youtube.com/watch?v=sCjpi1mm2Hg) · [Lua interaction sample](../engineering-samples/wizzard-physical-interaction-framework/README.md) · [Contact me](#contact)

[Read two annotated public code paths and the WIZZARD4S deployment walkthrough](engineering-walkthroughs.md).

**Standalone source and tests:** [Combat Framework](https://github.com/KamilChmi/wizzard-combat-framework) · [DX12 Engineering](https://github.com/KamilChmi/wizzard-dx12-engineering) · [Physical Interaction](https://github.com/KamilChmi/wizzard-physical-interaction) · [Gameplay Systems](https://github.com/KamilChmi/wizzard-gameplay-systems) · [Server Infrastructure](https://github.com/KamilChmi/wizzard-server-infrastructure) · [Deployment Tools](https://github.com/KamilChmi/wizzard-deployment-tools) · [Roblox Engineering](https://github.com/KamilChmi/wizzard-roblox-engineering).

[Technical evidence matrix](technical-skills.md) · [LinkedIn](https://www.linkedin.com/in/kamil-chmielowski-11a095406/).

**Review by role:**

- **Gameplay / systems programmer:** [FORSAKEN RPG case study](../case-studies/forsaken.md) · [C# combat state machine](../engineering-samples/wizzard-combat-framework/src/Wizzard.Combat.Core/Combatant.cs) · [Lua interaction state](../engineering-samples/wizzard-physical-interaction-framework/resources/wizzard_interaction/core/interaction.lua).
- **Native / technical game developer:** [WIZZARD4S case study](../case-studies/wizzard4s.md) · [GPU resource decisions](../projects/wizzard4s/gpu-resource-management.md) · [Runtime verification](../projects/wizzard4s/runtime-verification.md).
- **Game UI/UX:** [Try the Vehicle HUD](https://chm-interactive-showcase-kamil-cde9.vercel.app/lab/vehicle-hud) · [Start with one HUD component](#game-uiux).
- **3D Artist / Technical Artist:** [3D asset portfolio](../services/technical-art.md) · [Characters, weapons and environments](#3d-modeling--technical-art).
- **Technical Generalist:** [Scoped integration, debugging and tools support](#technical-generalist).

**Choose a specialty:** [Game Programming](../services/game-development.md) · [Web Game Development](../services/web-game-development.md) · [Game UI/UX](../services/game-ui-ux.md) · [3D Modeling & Technical Art](../services/technical-art.md).

[Native Engine & Systems Engineering](../case-studies/wizzard4s.md) · [Game tools development](../services/game-tools-development.md) · [Game backend development](../services/game-backend-development.md)

Hiring for one feature, integration or bug fix? [Start with a paid pilot](../services/game-development.md#how-we-work-together).

## Find the work that fits your team

### Gameplay Programming

<a name="c-and-gameplay-programming"></a>

[FORSAKEN combat and abilities](../projects/forsaken/gameplay-systems.md) · [C# combat state](../engineering-samples/wizzard-combat-framework/src/Wizzard.Combat.Core/Combatant.cs) · [33-case Windows/Linux CI](https://github.com/KamilChmi/KamilChmi/actions/runs/48817522485). Inspect what happens to buffered input while an attack is committed.

**Watch:** [Full Frost Warden encounter](https://youtu.be/r5luXX3pOuk) · [Ashenhold and the weapon shop](../projects/forsaken/visual-showcase.md#gameplay-videos). The boss recording shows all three phases and a win with 20 HP left. The city clips show exploration, dialogue and item browsing.

**Paid pilot:** One ability or NPC interaction with agreed input, outcomes and failure states. [Email about this work](mailto:chmielowskikamil7@gmail.com).

<a name="vehicle-and-racing-gameplay"></a>

[WARSAW RACING](../case-studies/warsaw-racing.md) demonstrates how steering and grip feed checkpoint and drift logic. The [3:05 Roblox/Luau showcase](https://youtu.be/z03YUEdWXWU) puts vehicle selection, live telemetry, urban driving and [workshop customization](../projects/warsaw-racing/gameplay-showcase.md) alongside the separate source audit.

[Citizen tasks and bounded A*](../projects/forsaken/npc-systems.md) · [Data-driven RPG items](../projects/forsaken/rpg-item-systems.md). The latter documents a revision-checked local ownership ledger and pending C.1.1 equipment integration, not an accepted runtime or multiplayer system.

### Native Engine & Systems Engineering

<a name="native-c-and-game-engine-systems"></a>

[WIZZARD4S case study](../case-studies/wizzard4s.md) · [PDB-based crash diagnosis](../projects/wizzard4s/crash-diagnostics.md). I took an inherited C++/Win32 client from toolchain and symbol recovery to manually controlled offline gameplay on native DX12. The case study shows how I approached cache pressure, incremental builds and recovery from an automated shutdown failure. On December 25 I moved from a validated build baseline to local HF35 deployment, and integrated the native DX12 client world-state candidate. [Current evidence](../projects/wizzard4s/engineering-report.md#december-25-milestones-and-evidence).

For an interview walkthrough, I can explain how I separated GPU cache admission from resource lifetime, why a responsive process does not prove a rendered frame, and how I distinguish a validated server build from activation. [C++ graphics, PowerShell and SQL examples](../engineering-samples/wizzard4s/README.md) · [Recovery and validation report](../projects/wizzard4s/engineering-report.md).

[Historical rendering CPU measurements](../projects/wizzard4s/performance-engineering.md#recalculated-world-benchmark) · [Incremental MSBuild evidence](../projects/wizzard4s/build-infrastructure.md#recorded-incremental-builds). [Modernization journey and historical gameplay](../projects/wizzard4s/modernization-journey.md) separates the in-engine recording, the graphics measurements and the build evidence.

**Paid pilot:** Diagnose one reproducible legacy Windows crash or unblock one build step, with findings tied to the supplied version. [Email about this work](mailto:chmielowskikamil7@gmail.com).

### Web Game Development

[WIZZARD Drive](../case-studies/wizzard-drive.md) · [Playable portfolio](https://chm-interactive-showcase-kamil-cde9.vercel.app/). See camera-space clipping and live instruments in a TypeScript, React and SVG simulation.

### Game UI/UX

[Try the Vehicle HUD](https://chm-interactive-showcase-kamil-cde9.vercel.app/lab/vehicle-hud) · [Vehicle HUD case study](../case-studies/vehicle-hud.md) · [In-game CEF integration](../projects/sosnowiec-rpg/ui-and-cef-integration.md). See how game state, telemetry and visual feedback stay separate.

**Paid pilot:** One HUD panel connected to agreed game-state inputs. [Email about this work](mailto:chmielowskikamil7@gmail.com).

### 3D Modeling & Technical Art

<a name="technical-art-and-animation"></a>

[FORSAKEN screenshots](../projects/forsaken/visual-showcase.md) · [Rig, animation and materials](../projects/forsaken/technical-art.md) · [Physical interaction alignment](../projects/imperial-fire-department/physical-interactions.md).

**Paid pilot:** One character concept, weapon, modular prop or animation integration. [Asset delivery and rights](../services/technical-art.md#start-with-one-asset-or-interaction) · [Email about this work](mailto:chmielowskikamil7@gmail.com).

### Multiplayer & Game Backend

<a name="fivem-and-multiplayer-gameplay"></a>

[Public Lua state and adapters](../engineering-samples/wizzard-physical-interaction-framework/docs/ARCHITECTURE.md) · [99-case Windows/Linux CI](https://github.com/KamilChmi/KamilChmi/actions/runs/48817522527) · [Persistent ownership and recovery](../projects/sosnowiec-rpg/database-architecture.md). Portable and mocked tests do not establish live multiplayer acceptance. My WIZZARD4S backend work covers transactional character persistence, SQL contracts (167/181), scoped defensive protocol checks (873/873), and the reported seven-service local HF35 deployment. HF36 is an unlinked candidate; no online WIZZARD4S gameplay or private multiplayer is claimed. [Backend engineering case study](../case-studies/wizzard4s.md#server-reborn-and-current-status).

### Game Tools & Development Infrastructure

<a name="game-tools-and-development-infrastructure"></a>

[DevStudio world editor](../projects/sosnowiec-rpg/devstudio-world-editor.md) · [FORSAKEN PIPELINE 4.0](../projects/forsaken/pipeline-4.md) · [WIZZARD4S build tooling](../projects/wizzard4s/build-infrastructure.md). Compare scene revisions, validated incremental delivery and native build diagnostics. In HF35, my local deployment records report seven services running after a verified delivery path, with five separate deployment/rollback simulations. [Infrastructure and evidence boundaries](../projects/wizzard4s/engineering-report.md#december-25-milestones-and-evidence).

**More direct evidence:** [FORSAKEN](../case-studies/forsaken.md) · [Vehicle physics](../projects/warsaw-racing/vehicle-physics.md) · [Asset pipeline](../projects/sosnowiec-rpg/technical-art.md) · [Persistent vehicles](../projects/sosnowiec-rpg/vehicle-systems.md)

### Technical Generalist

For small teams that need one person across gameplay, animation, UI and integration. [Watch the Imperial rescue workflow](https://www.youtube.com/watch?v=sCjpi1mm2Hg) or [inspect the interaction framework](../engineering-samples/wizzard-physical-interaction-framework/README.md).

**Paid pilot:** Integrate one item interaction end to end, including UI feedback, recoverable failure cases and handoff notes. [Email about this work](mailto:chmielowskikamil7@gmail.com).

## Evidence you can inspect

- **[WIZZARD4S — December 25 engineering milestone](../projects/wizzard4s/README.md):** 7/7 local services, 167/181 SQL requirements, 25 prepared gameplay handlers, 17/17 scoped client entry checks. The [evidence table](../projects/wizzard4s/engineering-report.md#december-25-milestones-and-evidence) separates implementation, builds, local deployment, tests and gameplay.

- **[Native C++/DX12 engineering](../projects/wizzard4s/dx12-local-world.md):** Playable offline Iberia, GPU upload lifetime and renderer diagnostics.
- **[Luau automotive gameplay and 3D environments](../projects/warsaw-racing/automotive-world.md):** Workshop, inspection UI, dealership architecture, and server-validated valet logic in development.
- **[C# gameplay, technical art and delivery](../projects/forsaken/equipment-and-world-evolution.md):** Inventory, merchant, skeletal integration, Forward+/Vulkan material and lighting work, and recoverable patch delivery.

- **Selected gameplay suites:** [33 C# core cases](https://github.com/KamilChmi/wizzard-combat-framework/actions/runs/50603436826) and [99 portable and mocked Lua cases](https://github.com/KamilChmi/wizzard-physical-interaction/actions/runs/50603582363) passed on each of Windows and Linux. The [web portfolio](web-and-business-software.md) covers the separate TypeScript business-rules sample.
- **Recorded gameplay:** [Imperial Fire Department](https://www.youtube.com/watch?v=sCjpi1mm2Hg) is a local solo scenario. Its [source audit](../projects/imperial-fire-department/verification.md) is supported by a separate private package. The [Combat Framework Windows clip](../engineering-samples/wizzard-combat-framework/README.md#windows-gameplay) shows a different project: combat, defeat, restart and victory.
- **Project milestones:** [FORSAKEN](../projects/forsaken/verification-and-roadmap.md), [WARSAW RACING](../projects/warsaw-racing/verification.md) and [WIZZARD4S](../projects/wizzard4s/README.md) each identify the version and verification behind their claims.

[Technical evidence matrix and contribution scope](technical-skills.md) · [Full portfolio](../README.md) · [WIZZARD Interactive on YouTube](https://www.youtube.com/@WizzardInteractive) · [Development log](../development-log/README.md)

## Contact

**[chmielowskikamil7@gmail.com](mailto:chmielowskikamil7@gmail.com)** · Discord: `unclewizzard_` · [Website contact](https://chm-interactive-showcase-kamil-cde9.vercel.app/contact)

I’m available for paid remote features, prototypes, debugging, integration and part-time collaboration. I prefer written, asynchronous communication in English. Share your project, engine and the feature or problem you need help with. Freelance invoicing through Useme can be arranged under agreed terms.
