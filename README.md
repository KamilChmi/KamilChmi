# Kamil Chmielowski

**Game Developer & Technical Generalist**  
**WIZZARD Interactive · Lead Developer at Imperial Roleplay**  
Poland · Programming since 2020 · Paid international remote collaboration

I build gameplay mechanics, browser games and interfaces that respond to live game state. I also integrate 3D assets, rigs and animation, debug existing systems and build development tools. Available for one paid feature, a scoped pilot or ongoing remote collaboration in writing.

**Contact:** [chmielowskikamil7@gmail.com](mailto:chmielowskikamil7@gmail.com) · Discord: `unclewizzard_`
[Recruitment](recruitment/game-development.md) · [Selected games](#game-development) · [Public source and CI](#engineering-samples)

## How I Can Help Your Game

- **[Game Programming](services/game-development.md):** Mechanics, combat, AI, gameplay state and technical integration. [C# source and demo](engineering-samples/wizzard-combat-framework/README.md).
- **[Web Game Development](services/web-game-development.md):** Browser gameplay, simulation, rendering and game state in TypeScript. [WIZZARD Drive](case-studies/wizzard-drive.md).
- **[Game UI/UX](services/game-ui-ux.md):** HUDs, menus, telemetry and feedback tied to game state. [Interactive vehicle HUD](https://chm-interactive-showcase-kamil-cde9.vercel.app/lab/vehicle-hud).
- **[3D Modeling & Technical Art](services/technical-art.md):** Modular environments, UVs and PBR materials, character rigs and GLB animation. [FORSAKEN technical art](projects/forsaken/technical-art.md).

[Game Tools](services/game-tools-development.md) · [Game Backend](services/game-backend-development.md) · [Debugging and development tools](services/game-development.md#additional-engineering-support) · [Start with a paid pilot](services/game-development.md#how-we-work-together)

## Current project role

**[Lead Developer — Imperial Roleplay](experience/imperial-roleplay.md)** · As the project’s sole active developer, I set technical priorities, implement Lua/CfxLua resources, integrate gameplay and NUI, troubleshoot failures and prepare releases. [Imperial Fire Department](case-studies/emergency-response.md) shows those responsibilities through a physical rescue; the [Vehicle HUD](case-studies/vehicle-hud.md) shows the interface side.

## Game development

### IMPERIAL FIRE DEPARTMENT

**FiveM / CfxLua / NUI · Recorded solo gameplay and private source audit**

Equip the engine, stabilize a wreck, extract the patient, load the ambulance and hand the same patient to a medic. Server-controlled progression waits for observed transfers, while animation and vehicle-local anchors keep physical interactions aligned.

[<img src="https://i.ytimg.com/vi/sCjpi1mm2Hg/maxresdefault.jpg?sqp=-oaymwEmCIAKENAF8quKqQMa8AEB-AH-CYAC0AWKAgwIABABGFwgXChcMA8=&amp;rs=AOn4CLAhX7Xg8bKSSt1qznB6bZFHComp3A" alt="Imperial Fire Department: moving the rescued patient onto a stretcher." width="640">](https://www.youtube.com/watch?v=sCjpi1mm2Hg)

**[Watch the 3:28 showcase](https://www.youtube.com/watch?v=sCjpi1mm2Hg)** · [Rescue systems and recovery](case-studies/emergency-response.md)

### FORSAKEN

**Original third-person dark fantasy action RPG · Godot .NET / C# · In development**

Explore Ashenhold, Ashenwild and Blackmere and fight the Frost Warden. The combat system buffers input without cutting short committed attacks, samples the moving blade from the animated pose, and hands control to and from in-engine cinematics.

The developing world uses modular environments and integrated character rigs and animation. The Frost Warden encounter builds through multiple phases.

[Gameplay screenshot gallery](projects/forsaken/visual-showcase.md) · [Game and engineering case study](case-studies/forsaken.md) · [World, combat and technical art](projects/forsaken/README.md)

<a href="projects/forsaken/visual-showcase.md#a-world-building--environment-design"><img src="assets/evidence/forsaken/forsaken-ashenhold-market.png" alt="Timber and stone storefronts, street stalls and lanterns in Ashenhold’s commercial district" width="46%"></a>
<a href="projects/forsaken/visual-showcase.md#d-gameplay--boss-encounters"><img src="assets/evidence/forsaken/forsaken-frost-warden-phase-2.png" alt="Frost Warden Phase 2 with player and boss health bars, ability cooldowns and a blue ground telegraph" width="46%"></a>

*Ashenhold’s commercial district and the Frost Warden’s Frozen Wrath phase, captured during development.*

### SOSNOWIEC RPG

**MTA:SA / Lua / MariaDB / CEF · World tools and persistent gameplay**

DevStudio separates editable scenes from published snapshots; server-side systems connect player progression and vehicle ownership to persistent records. [Engineering case study](case-studies/sosnowiec-rpg.md) · [How DevStudio works](projects/sosnowiec-rpg/devstudio-world-editor.md)

### WARSAW RACING

**Roblox / Luau · Vehicle gameplay and open-world engineering · Private source audit**

A custom controller turns player input into Ackermann steering, torque and surface-aware tire forces. Race rules use the resulting motion for directional checkpoints and drift scoring. Scripted rivals drive through the same simulation path.

[Vehicle and racing case study](case-studies/warsaw-racing.md) · [Vehicle physics](projects/warsaw-racing/vehicle-physics.md)

## Engineering samples

### Engineering Work You Can Inspect

**Two public game frameworks · 132 distinct automated cases passed on each of Windows and Linux**

| Sample | What to inspect | Reproduce it |
| --- | --- | --- |
| <a name="wizzard-combat-framework-v100"></a>**WIZZARD Combat Framework** · C# / .NET / Godot | Deterministic 60 Hz combat, explicit commitment, input buffering and hit deduplication | [Combatant state and input](engineering-samples/wizzard-combat-framework/src/Wizzard.Combat.Core/Combatant.cs) · [Training runtime](engineering-samples/wizzard-combat-framework/src/Wizzard.Combat.Core/TrainingMatch.cs) · [Architecture](engineering-samples/wizzard-combat-framework/docs/ARCHITECTURE.md) · [Tests](engineering-samples/wizzard-combat-framework/tests/Wizzard.Combat.Tests) · [33-case CI](https://github.com/KamilChmi/KamilChmi/actions/runs/48817522485) · [Setup and Windows gameplay](engineering-samples/wizzard-combat-framework/README.md#windows-gameplay) |
| <a name="wizzard-physical-interaction-framework-v100"></a>**WIZZARD Physical Interaction Framework** · Lua / CfxLua | One winner for each contested object reservation, revisioned state and transfer recovery | [Interaction state and requests](engineering-samples/wizzard-physical-interaction-framework/resources/wizzard_interaction/core/interaction.lua) · [Client snapshots](engineering-samples/wizzard-physical-interaction-framework/resources/wizzard_interaction/client/sync.lua) · [Architecture](engineering-samples/wizzard-physical-interaction-framework/docs/ARCHITECTURE.md) · [Tests](engineering-samples/wizzard-physical-interaction-framework/tests) · [99-case CI](https://github.com/KamilChmi/KamilChmi/actions/runs/48817522527) · [Setup](engineering-samples/wizzard-physical-interaction-framework/docs/INSTALL.md) |

## Native engine and multiplayer infrastructure

### WIZZARD4S

**C++ / Win32 / Direct3D 9 / SQL Server · Legacy MMORPG modernization**

Rebuild a legacy Windows client with MSVC v143, bring up a seven-service local stack and use matching PDBs to trace a crash to a faulty lifecycle assumption. Local Iberia entry on the rebuilt client is owner-recorded; the later build does not establish a performance fix. [Read the native engineering case study](case-studies/wizzard4s.md) · [Follow the crash investigation](projects/wizzard4s/crash-diagnostics.md)

## Game UI and technical art

### 3D Modeling & Technical Art

I work on modular environments, materials, rig and animation integration, and the placement that makes an asset usable in game. [Explore the work and how it fits into gameplay](services/technical-art.md).

- <a name="vehicle-telemetry-and-nui"></a>**[Imperial Vehicle HUD](case-studies/vehicle-hud.md):** turn speed, RPM, gears and fuel updates into responsive instruments. [Try the independent browser exhibit](https://chm-interactive-showcase-kamil-cde9.vercel.app/lab/vehicle-hud).
- **[FORSAKEN technical art](projects/forsaken/technical-art.md):** integrate skeletal rigs, pose correction and PBR environments with gameplay and animation.
- <a name="wizzard-drive"></a>**[WIZZARD Drive](case-studies/wizzard-drive.md):** compare procedural vehicle geometry and near-field clipping in a browser renderer.

<img src="assets/branding/wizzard-profile-banner.svg" alt="WIZZARD Interactive — Gameplay, UI and 3D" width="520">

## Web and business software

<a name="hotel-booking-core"></a>[Hotel Booking Core](engineering-samples/hotel-booking-core/README.md) · <a name="tatra-grand-resort"></a>[Tatra Grand Resort](case-studies/tatra-grand-resort.md) · <a name="dommur"></a>[DOMMUR](case-studies/dommur.md) · <a name="bistro-coffee--cookies"></a>[Bistro](case-studies/bistro-reservations.md) · <a name="maison-noir"></a>[MAISON NOIR](case-studies/maison-noir.md) · [CHM Web Studio](https://chmwebstudio.pl/)

## Contact

**Have a game project? Let’s work together.** Send the engine and what you want to get working. I’m available for one feature, a paid prototype, a technical fix or ongoing support by agreement. I work in writing, asynchronously.

**[chmielowskikamil7@gmail.com](mailto:chmielowskikamil7@gmail.com)** · Discord: `unclewizzard_` · [Website contact](https://chm-interactive-showcase-kamil-cde9.vercel.app/contact)  
[Game development services](services/game-development.md) · [Recruitment and public code](recruitment/game-development.md) · [Web studio contact](https://chmwebstudio.pl/kontakt)

[Evidence, ownership and verification](recruitment/technical-skills.md#reading-the-evidence)
