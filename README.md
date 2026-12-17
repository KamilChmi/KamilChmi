# Kamil Chmielowski

## About me

I'm an independent game developer and the founder of WIZZARD Interactive. I build and debug gameplay systems in C++, C#, Lua, and Luau, and work with DirectX 12, Godot .NET, and Roblox Studio. I'm available for paid remote GameDev work and collaborate in written English.

**[Watch gameplay](https://www.youtube.com/@wizzardinteractive)** · **[Inspect my public engineering samples](#engineering-samples)** · **[Email me](mailto:chmielowskikamil7@gmail.com)**

<a name="explore-my-work-in-60-seconds"></a>

## Currently developing

- **[FORSAKEN](#forsaken):** I'm developing a dark fantasy action RPG in Godot .NET. I work on combat, equipment, and a dynamic world in Godot Forward+. [Read the engineering case study](case-studies/forsaken.md) for what runs locally and how I keep updates recoverable.
- **[WIZZARD4S](#wizzard4s):** I'm modernizing a legacy MMORPG client in native C++. I've moved my character in Iberia in the offline DirectX 12 build. [Read the engineering case study](case-studies/wizzard4s.md) for what I had to rebuild and which tests still don't pass.
- **[WARSAW RACING](#warsaw-racing):** I'm connecting vehicle handling, workshop tuning, and a custom purchasing interface in Roblox Studio. The [Motor Gallery](https://youtu.be/tvYAvAOxSMk) shows the dealership I built.

<a name="game-development"></a>

## Featured gameplay and project showcases

### FORSAKEN

**Godot .NET / C# · Original third-person dark fantasy action RPG in development**

I develop the combat, equipment, and world systems for FORSAKEN. I wanted queued inputs to remain responsive without letting players cancel a committed swing. The combat system buffers input, checks stamina and cooldowns before executing, and samples blade contact from the animated pose.

[<img src="assets/evidence/forsaken/forsaken-frost-warden-phase-2.png" alt="FORSAKEN gameplay: Frost Warden phase two, ability cooldowns and a ground attack telegraph" width="640">](https://youtu.be/r5luXX3pOuk)

[Watch the full encounter](https://youtu.be/r5luXX3pOuk). The recording shows all three phases and a victory with **20 HP** remaining. It does not verify the hit-detection internals or acceptance of later builds.

[Visual showcase](projects/forsaken/visual-showcase.md) · [Case study](case-studies/forsaken.md) · [Gameplay](projects/forsaken/gameplay-systems.md) · [World architecture](projects/forsaken/world-architecture.md) · [Technical art](projects/forsaken/technical-art.md) · [Patch delivery](projects/forsaken/development-infrastructure.md) · [Project documentation](projects/forsaken/README.md)

**Watch:** [Equipment V4 Short](https://www.youtube.com/shorts/wIWVmmwS5jA) · [Exploring Ashenhold](https://youtu.be/E1isOMbNfB4) · [NPC Dialogue & Weapon Shop](https://youtu.be/6Cz6QfX5p_A) · [What the videos demonstrate](projects/forsaken/visual-showcase.md#gameplay-videos)

**[RPG engineering case study](case-studies/forsaken.md)** · [BLACK FORGE](projects/forsaken/black-forge.md) · [Dynamic world and lighting](projects/forsaken/dynamic-world-systems.md) · [PIPELINE 4.0](projects/forsaken/pipeline-4.md)

<a name="native-engine-and-multiplayer-infrastructure"></a>

### WIZZARD4S

**C++ / Win32 / Direct3D 9 and 12 / MSVC v143 / SQL Server · Local modernization of third-party MMORPG technology**

I work on the legacy build, renderer integration, and crash diagnosis. In the first verified native DX12 offline milestone, I entered Iberia and moved my character. WorldSmoke and WorldStability passed on that build. Full rendering parity, multiplayer, and production readiness are not established.

[<img src="assets/evidence/wizzard4s/wizzard4s-iberia-hf2.webp" alt="WIZZARD4S development gameplay: moving a character through Iberia in the offline native DirectX 12 client" width="640">](projects/wizzard4s/dx12-local-world.md)

**[Read the flagship engineering case study](case-studies/wizzard4s.md)** · [Offline DX12 gameplay](projects/wizzard4s/dx12-local-world.md) · [GPU resources](projects/wizzard4s/gpu-resource-management.md) · [Runtime verification](projects/wizzard4s/runtime-verification.md)

I also measured an earlier **Direct3D 9** build: the mean billboard CPU phase dropped from **89.301 to 18.764 ms** across two local traces. The later trace averaged **4.70 successful Present events/sec**. This wasn't a controlled benchmark or a DX12 performance result. [Trace methodology and limits](projects/wizzard4s/performance-engineering.md#recalculated-world-benchmark) · [Historical footage](https://youtu.be/N_75ZfVTP1o)

### WARSAW RACING

**Roblox / Luau · Vehicle gameplay, urban driving and workshop customization**

I wanted changes made in the workshop to affect how a car drives. The custom Luau handling layer calculates steering and tire forces; Roblox integrates the resulting motion. The recorded tuning showcase shows part installation followed by a drive. It does not verify purchase persistence after a restart.

[<img src="assets/evidence/warsaw-racing/warsaw-motor-gallery-development.webp" alt="WARSAW RACING development capture inside the original Motor Gallery dealership" width="640">](https://youtu.be/tvYAvAOxSMk)

[Watch Motor Gallery](https://youtu.be/tvYAvAOxSMk) · [Watch the tuning flow](https://youtu.be/z03YUEdWXWU?t=131) · [Gameplay chapters and evidence](projects/warsaw-racing/gameplay-showcase.md)

[Case study](case-studies/warsaw-racing.md) · [Vehicle physics](projects/warsaw-racing/vehicle-physics.md) · [Race systems and rivals](projects/warsaw-racing/racing-systems.md)

## Latest development updates

- **December 17 · FORSAKEN:** I kept C.1.7 as my confirmed local baseline while preparing the BLACK WORLD installer recovery. [Read what passed and what is pending](projects/forsaken/verification-and-roadmap.md#december-17-baseline-and-update-status).
- **December 17 · WIZZARD4S:** I separated a responsive local run from a failing automated shutdown. [See the health sample and open test gates](projects/wizzard4s/runtime-verification.md#december-17-health-observation).
- **December 17 · FORSAKEN:** I shared a closer look at equipment interactions in [Move the Blade](https://www.youtube.com/shorts/XgWtx50JOfM).
- **December 16 · WARSAW RACING:** I released the [Motor Gallery showcase](https://youtu.be/tvYAvAOxSMk), featuring the showroom and purchasing UI.
- **December 14 · WIZZARD4S:** I documented my first playable offline [Iberia run in DirectX 12](projects/wizzard4s/dx12-local-world.md).

[Read my development log](development-log/README.md) · [December archive](development-log/2026/december.md)

## Previous projects and experience

### IMPERIAL FIRE DEPARTMENT

**FiveM / CfxLua / NUI · Recorded local solo gameplay; separate private source audit**

I led the integration of the rescue flow at [Imperial Roleplay](experience/imperial-roleplay.md), from vehicle stabilization to hospital handover. The recorded run is solo, not a multiplayer acceptance test.

- Retrieve equipment, stabilize a wreck and extract the patient. Animation and vehicle-local anchors keep physical actions aligned.
- Keep the same patient through stretcher transport, ambulance loading and hospital handover. Server-controlled progression waits for observed transfers; contextual UI and recovery paths handle interruptions.

[<img src="https://i.ytimg.com/vi/sCjpi1mm2Hg/maxresdefault.jpg?sqp=-oaymwEmCIAKENAF8quKqQMa8AEB-AH-CYAC0AWKAgwIABABGFwgXChcMA8=&amp;rs=AOn4CLAhX7Xg8bKSSt1qznB6bZFHComp3A" alt="Imperial Fire Department gameplay: moving a rescued patient onto a stretcher" width="540">](https://www.youtube.com/watch?v=sCjpi1mm2Hg)

[Watch the 3:28 rescue](https://www.youtube.com/watch?v=sCjpi1mm2Hg) · [Case study](case-studies/emergency-response.md) · [Verification limits](projects/imperial-fire-department/verification.md). The solo recording does not establish multiplayer acceptance.

<a name="vehicle-telemetry-and-nui"></a>

### IMPERIAL HUD

**FiveM NUI / Lua / web UI · Interactive standalone browser exhibit**

I worked on the NUI integration and driver feedback, keeping telemetry messages separate from what the instruments display. The browser exhibit is an independent demo, not the private in-game HUD.

[Try the Vehicle HUD](https://chm-interactive-showcase-kamil-cde9.vercel.app/lab/vehicle-hud) · [Case study](case-studies/vehicle-hud.md)

### SOSNOWIEC RPG

**MTA:SA / Lua / MariaDB / CEF · Private implementation audit; limited owner-observed runtime**

- Server-side systems separate persistent progression, vehicles and economy operations from live entities. Selected writes use transactions and recovery records.
- DevStudio separates editable scenes, revisions and asset dependencies from publication snapshots; the CEF UI provides in-game entry points. Some UI entry points remained unresolved in the documented runtime checks.

[Case study](case-studies/sosnowiec-rpg.md) · [DevStudio world editor](projects/sosnowiec-rpg/devstudio-world-editor.md) · [Database and recovery](projects/sosnowiec-rpg/database-architecture.md) · [Verification](projects/sosnowiec-rpg/verification.md)

### WIZZARD DRIVE

**TypeScript / React / SVG · Playable browser driving simulation**

I built a camera-space clipping pipeline for procedural vehicle geometry after close traffic exposed broken surfaces in the earlier sprite-based approach. The playable demo pairs independent traffic with live driving instruments.

[Play via the portfolio homepage](https://chm-interactive-showcase-kamil-cde9.vercel.app/) · [Rendering comparison](https://chm-interactive-showcase-kamil-cde9.vercel.app/work/chm-drive) · [Case study](case-studies/wizzard-drive.md)

### Current project role

**[Lead Developer — Imperial Roleplay](experience/imperial-roleplay.md).** As the project’s sole active developer, I set technical priorities, build and integrate gameplay resources and NUI, troubleshoot failures, protect existing behavior, and prepare versioned releases. This describes a project role, not an employment or ownership claim.

### Web and business software

[CHM Web Studio](https://chmwebstudio.pl/) is my separate web development practice. These case studies describe their demonstration or project scope individually.

- <a name="tatra-grand-resort"></a>[Tatra Grand Resort](case-studies/tatra-grand-resort.md): hospitality site and booking flows.
- <a name="dommur"></a>[DOMMUR](case-studies/dommur.md): construction website and enquiry flows.
- <a name="bistro-coffee--cookies"></a>[Bistro reservations](case-studies/bistro-reservations.md): restaurant reservations and administration.
- <a name="maison-noir"></a>[MAISON NOIR](case-studies/maison-noir.md): storefront portfolio concept.
- <a name="hotel-booking-core"></a>[Hotel Booking Core](engineering-samples/hotel-booking-core/README.md): testable pricing, availability and date rules. [TypeScript source](engineering-samples/hotel-booking-core/src/booking-core.ts) · [CI: 10 cases](https://github.com/KamilChmi/KamilChmi/actions/runs/48791154956).

<img src="assets/branding/wizzard-profile-banner.svg" alt="WIZZARD Interactive wordmark" width="360">

<a name="technical-expertise"></a>

## Technical skills and public code samples

<a name="how-i-can-help-your-game"></a>
<a name="game-ui-and-technical-art"></a>
<a name="3d-modeling--technical-art"></a>

### What I work with

1. **[Gameplay Programming](services/game-development.md):** C#, Godot, combat, AI and physical interactions. [FORSAKEN gameplay](projects/forsaken/gameplay-systems.md)
2. **[Native Engine & Systems Engineering](case-studies/wizzard4s.md):** C++, Win32, DirectX 12, legacy Direct3D 9, and diagnostics. [PDB crash investigation](projects/wizzard4s/crash-diagnostics.md)
3. **[Web Game Development](services/web-game-development.md):** JavaScript, TypeScript, React, SVG and simulation. [WIZZARD Drive](case-studies/wizzard-drive.md)
4. **[Game UI/UX](services/game-ui-ux.md):** HUDs, telemetry, interface states and feedback. [Try the Vehicle HUD](https://chm-interactive-showcase-kamil-cde9.vercel.app/lab/vehicle-hud)
5. **[3D Modeling & Technical Art](services/technical-art.md):** Modular geometry, UVs, PBR materials, rigs and animation. [FORSAKEN technical art](projects/forsaken/technical-art.md)
6. **[Multiplayer & Game Backend](services/game-backend-development.md):** Server validation, synchronization, persistent state and SQL recovery. [Sosnowiec RPG persistence](projects/sosnowiec-rpg/multiplayer-and-persistence.md)
7. **[Game Tools & Development Infrastructure](services/game-tools-development.md):** World editors, incremental delivery, validation and rollback. [DevStudio](projects/sosnowiec-rpg/devstudio-world-editor.md) · [Debugging and development tools](services/game-development.md#additional-engineering-support)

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

<a name="engineering-samples"></a>

### Code and CI

[Two code walkthroughs: buffered combat input and stale interaction requests](recruitment/engineering-walkthroughs.md)

<a name="engineering-work-you-can-inspect"></a>

### Reproduce the results

<a name="wizzard-combat-framework-v100"></a>

- **WIZZARD Combat Framework:** [Core](engineering-samples/wizzard-combat-framework/src/Wizzard.Combat.Core) · [Combatant state](engineering-samples/wizzard-combat-framework/src/Wizzard.Combat.Core/Combatant.cs) · [Replay and training runtime](engineering-samples/wizzard-combat-framework/src/Wizzard.Combat.Core/TrainingMatch.cs) · [Architecture](engineering-samples/wizzard-combat-framework/docs/ARCHITECTURE.md) · [Tests](engineering-samples/wizzard-combat-framework/tests/Wizzard.Combat.Tests) · [CI: 33 cases per OS](https://github.com/KamilChmi/KamilChmi/actions/runs/48817522485) · [Setup](engineering-samples/wizzard-combat-framework/README.md#reproduce-the-core) · [Windows capture](engineering-samples/wizzard-combat-framework/README.md#windows-gameplay)

<a name="wizzard-physical-interaction-framework-v100"></a>

- **WIZZARD Physical Interaction Framework:** [Core rules](engineering-samples/wizzard-physical-interaction-framework/resources/wizzard_interaction/core/interaction.lua) · [Server service](engineering-samples/wizzard-physical-interaction-framework/resources/wizzard_interaction/server/service.lua) · [Client snapshots](engineering-samples/wizzard-physical-interaction-framework/resources/wizzard_interaction/client/sync.lua) · [Architecture](engineering-samples/wizzard-physical-interaction-framework/docs/ARCHITECTURE.md) · [Protocol](engineering-samples/wizzard-physical-interaction-framework/docs/PROTOCOL.md) · [Tests](engineering-samples/wizzard-physical-interaction-framework/tests) · [CI: 99 cases per OS](https://github.com/KamilChmi/KamilChmi/actions/runs/48817522527) · [Install](engineering-samples/wizzard-physical-interaction-framework/docs/INSTALL.md)

The two GameDev samples cover **132 distinct automated cases** tested on Windows and Linux. Hosted tests are distinct from the Godot headless check, the local Windows recording, and live FiveM multiplayer acceptance. I use AI-assisted implementation and procedural production where documented, alongside technical direction, source review, integration, debugging and hands-on testing. [Evidence, contributions and limitations](recruitment/technical-skills.md#reading-the-evidence)

<a name="contact"></a>

## Contact and professional opportunities

**[Email me](mailto:chmielowskikamil7@gmail.com)** with your engine, the feature or problem, and your expected scope. [Recruitment and availability](recruitment/game-development.md)

I’m available for paid freelance features, prototypes, integration, debugging and part-time remote work, with longer-term collaboration by agreement. I prefer written, asynchronous communication in English. Freelance invoicing through Useme can be arranged under agreed terms. [Start with a paid pilot](services/game-development.md#how-we-work-together).

**[chmielowskikamil7@gmail.com](mailto:chmielowskikamil7@gmail.com)** · Discord: `unclewizzard_` · [GitHub](https://github.com/KamilChmi) · [Website contact](https://chm-interactive-showcase-kamil-cde9.vercel.app/contact) · [Web studio contact](https://chmwebstudio.pl/kontakt)

**Selected links:** [Watch on YouTube](https://www.youtube.com/@wizzardinteractive) · [Instagram](https://www.instagram.com/wizzardinteractive/) · [Bluesky](https://bsky.app/profile/wizzardinteractive.bsky.social) · [LinkedIn](https://www.linkedin.com/in/kamil-chmielowski-11a095406/)
