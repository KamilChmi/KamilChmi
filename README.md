# Kamil Chmielowski

**Game Developer & Technical Generalist**
WIZZARD Interactive | CHM Web Studio

Poland · Programming since 2020 · Available for paid international remote work

I design, integrate and debug gameplay systems in C#, Lua and C++, including combat, physical interactions, game UI and engine tooling. I lead technical development on Imperial Roleplay and take on scoped features, technical art integration and longer-term collaboration. I work asynchronously in written English.

**[GameDev portfolio](https://chm-interactive-showcase-kamil-cde9.vercel.app/)** · **[Recruitment](recruitment/game-development.md)** · **[YouTube](https://www.youtube.com/@WizzardInteractive)** · **[Contact](#contact)**

## Explore My Work in 60 Seconds

- **Original game:** [FORSAKEN](#forsaken) · Third-person Godot/C# action RPG. [Watch the three-phase Frost Warden fight](https://youtu.be/r5luXX3pOuk).
- **Native engine work:** [WIZZARD4S](#wizzard4s) · Legacy C++ modernization with [first offline DirectX 12 gameplay](projects/wizzard4s/dx12-local-world.md).
- **Physical gameplay systems:** [Imperial Fire Department](#imperial-fire-department) · Rescue interactions, equipment handling and recovery. [Read the case study](case-studies/emergency-response.md).
- **Public code:** [C# combat state machine](engineering-samples/wizzard-combat-framework/src/Wizzard.Combat.Core/Combatant.cs) · [Lua interaction state and reservations](engineering-samples/wizzard-physical-interaction-framework/resources/wizzard_interaction/core/interaction.lua) · [All three samples and CI](#engineering-samples).
- **Gameplay recordings:** [WIZZARD Interactive on YouTube](https://www.youtube.com/@WizzardInteractive) · [FORSAKEN video evidence](projects/forsaken/visual-showcase.md#gameplay-videos) · [WARSAW RACING gameplay chapters](projects/warsaw-racing/gameplay-showcase.md#chapter-guide).
- **3D & technical art:** [Character, weapon and environment work](services/technical-art.md).
- **Hire me:** [Start with a small paid assignment](services/game-development.md#how-we-work-together) · [Contact directly](#contact).

[All featured projects](#game-development) · [Development log](development-log/README.md) · [Technical expertise](#technical-expertise) · [Web development portfolio](https://chmwebstudio.pl/)

**Engineering evidence:** Three public samples, **142 distinct automated cases**. The C# and Lua game frameworks account for **132** cases tested on both Windows and Linux; the TypeScript sample adds **10** business-rule cases. [Source, CI and what each run verifies](#engineering-samples).

## Game development

### FORSAKEN

**Godot .NET / C# · Original third-person dark fantasy action RPG in development**

**Later development reports:** Equipment and merchant workflows, BLACK FORGE armor, HUMAN MOTION, Forward+/Vulkan rendering, and the Ashenhold, Ashenwild, and Blackmere passes are documented through reported package 0.5.0C.1.5.1.1. Installation and full runtime acceptance are not implied. [Read the equipment and world update](projects/forsaken/equipment-and-world-evolution.md).

- Combat combines attack commitment, buffered input, stamina, cooldowns and directional defence with weapon contact sampled from the animated pose.
- Modular environments, interactive buildings and PBR materials connect Ashenhold, Ashenwild and Blackmere. The project documents asynchronous world travel and a recoverable patch pipeline.
- Character rigs and animation feed a multi-phase Frost Warden encounter with combat HUD, cooldowns and telegraphs.

[<img src="assets/evidence/forsaken/forsaken-frost-warden-cover.jpg" alt="FIRE VS FROST promotional artwork for the recorded Frost Warden encounter" width="540">](https://youtu.be/r5luXX3pOuk)

*Promotional cover, not an in-game frame.* [Full boss fight](https://youtu.be/r5luXX3pOuk) shows all three phases and a victory with **20 HP** remaining. [Watch the Short](https://www.youtube.com/shorts/4gOMYCCvqSc) for highlights from the same run.

<a href="projects/forsaken/visual-showcase.md#a-world-building--environment-design"><img src="assets/evidence/forsaken/forsaken-ashenhold-market.png" alt="Timber-and-stone shops and market stalls in Ashenhold" width="46%"></a>
<a href="projects/forsaken/visual-showcase.md#d-gameplay--boss-encounters"><img src="assets/evidence/forsaken/forsaken-frost-warden-phase-2.png" alt="Frost Warden Phase 2 with boss health, player abilities and a blue ground telegraph" width="46%"></a>

*Development captures: Ashenhold’s market and Frost Warden Phase 2. They show in-engine presentation, not an independently tested build.*

[Visual showcase](projects/forsaken/visual-showcase.md) · [Case study](case-studies/forsaken.md) · [Gameplay](projects/forsaken/gameplay-systems.md) · [World architecture](projects/forsaken/world-architecture.md) · [Technical art](projects/forsaken/technical-art.md) · [Patch delivery](projects/forsaken/development-infrastructure.md) · [Project documentation](projects/forsaken/README.md)

**Watch:** [Full Equipment Showcase](https://youtu.be/uy2NXfcoZ8c) · [Equipment V4 Short](https://www.youtube.com/shorts/wIWVmmwS5jA) · [Exploring Ashenhold](https://youtu.be/E1isOMbNfB4) · [NPC Dialogue & Weapon Shop](https://youtu.be/6Cz6QfX5p_A) · [What the videos demonstrate](projects/forsaken/visual-showcase.md#gameplay-videos)

**Version-scoped engineering evidence:** C.1 HF1 was owner-launched with selected NPC and dialogue interactions. C.1.1 was an earlier delivered RPG item candidate; its own install and rollback limits remain in the historical record. [NPCs and navigation](projects/forsaken/npc-systems.md) · [Items and local persistence](projects/forsaken/rpg-item-systems.md) · [Version-scoped B.6 performance](projects/forsaken/performance-engineering.md).

<a name="native-engine-and-multiplayer-infrastructure"></a>

### WIZZARD4S

**C++ / Win32 / Direct3D 9 and 12 / MSVC v143 / SQL Server · Local modernization of third-party MMORPG technology**

**00.9.6 HF2 — First playable DirectX 12 world.** Kamil entered Iberia and manually controlled the character offline on the developing native C++ client. WorldSmoke and WorldStability passed in this build. The 00.9.7 visual fixes are pending owner runtime review; full rendering parity, online play and production validation are not established. [Read the DX12 milestone](projects/wizzard4s/dx12-local-world.md).

- Resolve legacy dependencies, produce matching EXE/PDB artifacts and trace native crashes. Instrument frame phases separately from evaluating performance.
- Integrate a seven-service local stack through SQL Server and ODBC, with incremental builds and recoverable deployment.

[Case study and recorded local world entry](case-studies/wizzard4s.md) · [Crash investigation](projects/wizzard4s/crash-diagnostics.md) · [Build infrastructure](projects/wizzard4s/build-infrastructure.md). Recorded entry is a scoped milestone, not proof of a later deployment or measured performance improvement.

**00.8.8 evidence:** Local world entry is owner-observed. The measured billboard phase fell from 89.301 to 18.764 ms, while overall CPU-side Present remained at **4.70 FPS**. [Recalculated benchmark](projects/wizzard4s/performance-engineering.md#recalculated-world-benchmark) · [Recorded incremental builds](projects/wizzard4s/build-infrastructure.md#recorded-incremental-builds).

**Engine Modernization — Historical Gameplay Evidence**

This early local recording shows the legacy client rendering its world and HUD, with visible stutter and uneven motion. Some optimization work had already taken place; the exact client revision is unconfirmed. The recording is separate from the benchmark above.

[<img src="assets/evidence/wizzard4s/wizzard4s-early-optimization-before.webp" alt="Historical WIZZARD4S gameplay: third-person character, wooded terrain, minimap and skill hotbars" width="540">](https://youtu.be/N_75ZfVTP1o)

*Historical in-engine capture from an early optimization stage. Exact client revision unconfirmed.*

[Watch the Early Optimization Showcase — BEFORE](https://youtu.be/N_75ZfVTP1o) · [Modernization journey](projects/wizzard4s/modernization-journey.md)

### IMPERIAL FIRE DEPARTMENT

**FiveM / CfxLua / NUI · Recorded local solo gameplay; separate private source audit**

- Retrieve equipment, stabilize a wreck and extract the patient. Animation and vehicle-local anchors keep physical actions aligned.
- Keep the same patient through stretcher transport, ambulance loading and hospital handover. Server-controlled progression waits for observed transfers; contextual UI and recovery paths handle interruptions.

[<img src="https://i.ytimg.com/vi/sCjpi1mm2Hg/maxresdefault.jpg?sqp=-oaymwEmCIAKENAF8quKqQMa8AEB-AH-CYAC0AWKAgwIABABGFwgXChcMA8=&amp;rs=AOn4CLAhX7Xg8bKSSt1qznB6bZFHComp3A" alt="Imperial Fire Department gameplay: moving a rescued patient onto a stretcher" width="540">](https://www.youtube.com/watch?v=sCjpi1mm2Hg)

[Watch the 3:28 rescue](https://www.youtube.com/watch?v=sCjpi1mm2Hg) · [Case study](case-studies/emergency-response.md) · [Verification limits](projects/imperial-fire-department/verification.md). The solo recording does not establish multiplayer acceptance.

### WARSAW RACING

**Roblox / Luau · Vehicle gameplay, urban driving and workshop customization**

**04.2.1 development reports:** The original showroom and two-bay tuning workshop extend the driving loop. MERIDIAN adds an urban complex with parking, elevators and a valet prototype. The historical CP10 audit and later implementation reports are separate evidence. [See the automotive world](projects/warsaw-racing/automotive-world.md).

- Ackermann steering, drivetrain torque, suspension and ground contact feed a surface-aware tire model. Tuning and damage affect handling.
- Race state uses directional checkpoints and drift scoring. Scripted rivals drive through the same simulation path.

The December 12 local showcase follows vehicle switching, city telemetry, a physical workshop visit and post-installation driving with drift effects. The separate CP10 audit documents the handling model, racing logic and server-side workshop checks.

[<img src="assets/evidence/warsaw-racing/warsaw-racing-showcase-cover.webp" alt="AI-generated WARSAW RACING promotional artwork: blue sedan drifting, with workshop UI and vehicle telemetry" width="540">](https://youtu.be/z03YUEdWXWU)

*Promotional artwork inspired by the project. Watch the actual recorded gameplay below.* AI-generated cover, not an in-engine screenshot.

[**Watch the 3:05 Gameplay & Tuning Showcase**](https://youtu.be/z03YUEdWXWU) · [Gameplay chapters and evidence](projects/warsaw-racing/gameplay-showcase.md)

[Case study](case-studies/warsaw-racing.md) · [Vehicle physics](projects/warsaw-racing/vehicle-physics.md) · [Race systems and rivals](projects/warsaw-racing/racing-systems.md)

<a name="vehicle-telemetry-and-nui"></a>

### IMPERIAL HUD

**FiveM NUI / Lua / web UI · Interactive standalone browser exhibit**

- Separate game state and incoming telemetry messages from instrument and warning states.
- Show speed, RPM, gears and fuel against changing vehicle state. The browser exhibit is not the private in-game integration.

[Try the Vehicle HUD](https://chm-interactive-showcase-kamil-cde9.vercel.app/lab/vehicle-hud) · [Case study](case-studies/vehicle-hud.md)

### SOSNOWIEC RPG

**MTA:SA / Lua / MariaDB / CEF · Private implementation audit; limited owner-observed runtime**

- Server-side systems separate persistent progression, vehicles and economy operations from live entities. Selected writes use transactions and recovery records.
- DevStudio separates editable scenes, revisions and asset dependencies from publication snapshots; the CEF UI provides in-game entry points. Some UI entry points remained unresolved in the documented runtime checks.

[Case study](case-studies/sosnowiec-rpg.md) · [DevStudio world editor](projects/sosnowiec-rpg/devstudio-world-editor.md) · [Database and recovery](projects/sosnowiec-rpg/database-architecture.md) · [Verification](projects/sosnowiec-rpg/verification.md)

### WIZZARD DRIVE

**TypeScript / React / SVG · Playable browser driving simulation**

- Generate vehicle geometry procedurally. Transform, clip against five frustum planes, project, cull and depth-sort it before rendering.
- Simulate independent traffic and connect the driving state to live instruments.

[Play via the portfolio homepage](https://chm-interactive-showcase-kamil-cde9.vercel.app/) · [Rendering comparison](https://chm-interactive-showcase-kamil-cde9.vercel.app/work/chm-drive) · [Case study](case-studies/wizzard-drive.md)

### WIZZARD COMBAT FRAMEWORK

**C# / .NET / Godot · Public source and hosted core tests**

- Run engine-independent combat at a deterministic 60 Hz with explicit action state, buffered input and hit deduplication.
- Inspect replay and diagnostics, then see the rules in an interactive Godot demo.

[Source and setup](engineering-samples/wizzard-combat-framework/README.md) · [Architecture case study](engineering-samples/wizzard-combat-framework/docs/ARCHITECTURE.md) · [Verified Windows recording](engineering-samples/wizzard-combat-framework/README.md#windows-gameplay)

### WIZZARD PHYSICAL INTERACTION FRAMEWORK

**Lua / CfxLua · Public source; portable and mocked adapter tests**

- Give one participant an exclusive reservation for a shared object. Reject stale actions using revisioned state.
- Recover interrupted transfers without creating a second object identity. Separate portable rules from client/server integration.

[Source and setup](engineering-samples/wizzard-physical-interaction-framework/README.md) · [Architecture case study](engineering-samples/wizzard-physical-interaction-framework/docs/ARCHITECTURE.md) · [Protocol](engineering-samples/wizzard-physical-interaction-framework/docs/PROTOCOL.md)

## Engineering samples

<a name="engineering-work-you-can-inspect"></a>

### Reproduce the results

<a name="wizzard-combat-framework-v100"></a>

- **WIZZARD Combat Framework:** [Core](engineering-samples/wizzard-combat-framework/src/Wizzard.Combat.Core) · [Combatant state](engineering-samples/wizzard-combat-framework/src/Wizzard.Combat.Core/Combatant.cs) · [Replay and training runtime](engineering-samples/wizzard-combat-framework/src/Wizzard.Combat.Core/TrainingMatch.cs) · [Architecture](engineering-samples/wizzard-combat-framework/docs/ARCHITECTURE.md) · [Tests](engineering-samples/wizzard-combat-framework/tests/Wizzard.Combat.Tests) · [CI: 33 cases per OS](https://github.com/KamilChmi/KamilChmi/actions/runs/48817522485) · [Setup](engineering-samples/wizzard-combat-framework/README.md#reproduce-the-core) · [Windows capture](engineering-samples/wizzard-combat-framework/README.md#windows-gameplay)

<a name="wizzard-physical-interaction-framework-v100"></a>

- **WIZZARD Physical Interaction Framework:** [Core rules](engineering-samples/wizzard-physical-interaction-framework/resources/wizzard_interaction/core/interaction.lua) · [Server service](engineering-samples/wizzard-physical-interaction-framework/resources/wizzard_interaction/server/service.lua) · [Client snapshots](engineering-samples/wizzard-physical-interaction-framework/resources/wizzard_interaction/client/sync.lua) · [Architecture](engineering-samples/wizzard-physical-interaction-framework/docs/ARCHITECTURE.md) · [Protocol](engineering-samples/wizzard-physical-interaction-framework/docs/PROTOCOL.md) · [Tests](engineering-samples/wizzard-physical-interaction-framework/tests) · [CI: 99 cases per OS](https://github.com/KamilChmi/KamilChmi/actions/runs/48817522527) · [Install](engineering-samples/wizzard-physical-interaction-framework/docs/INSTALL.md)

- **Hotel Booking Core:** [Setup and scope](engineering-samples/hotel-booking-core/README.md) · [TypeScript source](engineering-samples/hotel-booking-core/src/booking-core.ts) · [CI: 10 cases](https://github.com/KamilChmi/KamilChmi/actions/runs/48791154956). Booking validation and deterministic business rules, not a game.

Hosted tests are distinct from the Godot headless check, the owner’s Windows recording and live FiveM multiplayer acceptance. I use AI-assisted implementation and procedural production where documented, alongside technical direction, source review, integration, debugging and hands-on testing. [Evidence, contributions and limitations](recruitment/technical-skills.md#reading-the-evidence)

<a name="how-i-can-help-your-game"></a>
<a name="game-ui-and-technical-art"></a>
<a name="3d-modeling--technical-art"></a>

## Technical expertise

1. **[Gameplay Programming](services/game-development.md):** C#, Godot, combat, AI and physical interactions. [FORSAKEN gameplay](projects/forsaken/gameplay-systems.md)
2. **[Native Engine & Systems Engineering](case-studies/wizzard4s.md):** C++, Win32, Direct3D 9 and diagnostics. [PDB crash investigation](projects/wizzard4s/crash-diagnostics.md)
3. **[Web Game Development](services/web-game-development.md):** JavaScript, TypeScript, React, SVG and simulation. [WIZZARD Drive](case-studies/wizzard-drive.md)
4. **[Game UI/UX](services/game-ui-ux.md):** HUDs, telemetry, interface states and feedback. [Try the Vehicle HUD](https://chm-interactive-showcase-kamil-cde9.vercel.app/lab/vehicle-hud)
5. **[3D Modeling & Technical Art](services/technical-art.md):** Modular geometry, UVs, PBR materials, rigs and animation. [FORSAKEN technical art](projects/forsaken/technical-art.md)
6. **[Multiplayer & Game Backend](services/game-backend-development.md):** Server validation, synchronization, persistent state and SQL recovery. [Sosnowiec RPG persistence](projects/sosnowiec-rpg/multiplayer-and-persistence.md)
7. **[Game Tools & Development Infrastructure](services/game-tools-development.md):** World editors, incremental delivery, validation and rollback. [DevStudio](projects/sosnowiec-rpg/devstudio-world-editor.md) · [Debugging and development tools](services/game-development.md#additional-engineering-support)

## Current project role

**[Lead Developer — Imperial Roleplay](experience/imperial-roleplay.md).** As the project’s sole active developer, I set technical priorities, build and integrate gameplay resources and NUI, troubleshoot failures, protect existing behavior, and prepare versioned releases. This describes a project role, not an employment or ownership claim.

## Web and business software

[CHM Web Studio](https://chmwebstudio.pl/) is my separate web development practice. These case studies describe their demonstration or project scope individually.

- <a name="tatra-grand-resort"></a>[Tatra Grand Resort](case-studies/tatra-grand-resort.md): hospitality site and booking flows.
- <a name="dommur"></a>[DOMMUR](case-studies/dommur.md): construction website and enquiry flows.
- <a name="bistro-coffee--cookies"></a>[Bistro reservations](case-studies/bistro-reservations.md): restaurant reservations and administration.
- <a name="maison-noir"></a>[MAISON NOIR](case-studies/maison-noir.md): storefront portfolio concept.
- <a name="hotel-booking-core"></a>[Hotel Booking Core](engineering-samples/hotel-booking-core/README.md): testable pricing, availability and date rules.

<img src="assets/branding/wizzard-profile-banner.svg" alt="WIZZARD Interactive wordmark" width="360">

## Contact

**Share your project, engine and the feature or problem you need help with.**

I’m available for paid freelance features, prototypes, integration, debugging and part-time remote work, with longer-term collaboration by agreement. I prefer written, asynchronous communication in English. Freelance invoicing through Useme can be arranged under agreed terms. [Start with a paid pilot](services/game-development.md#how-we-work-together).

**[chmielowskikamil7@gmail.com](mailto:chmielowskikamil7@gmail.com)** · Discord: `unclewizzard_` · [GitHub](https://github.com/KamilChmi) · [Website contact](https://chm-interactive-showcase-kamil-cde9.vercel.app/contact) · [Web studio contact](https://chmwebstudio.pl/kontakt)

**Studio channels:** [Watch on YouTube](https://www.youtube.com/@wizzardinteractive) · [Instagram](https://www.instagram.com/wizzardinteractive/) · [Threads](https://www.threads.com/@wizzardinteractive) · [Bluesky](https://bsky.app/profile/wizzardinteractive.bsky.social) · [LinkedIn](https://www.linkedin.com/in/kamil-chmielowski-11a095406/)
