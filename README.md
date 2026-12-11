<img src="assets/branding/wizzard-interactive.jpg" alt="WIZZARD Interactive — Independent Game Development" width="100%">

# Kamil Chmielowski

**Game Developer | Lead Developer at Imperial Roleplay | Gameplay Systems & Native C++**  
Poland · Programming since 2020 · Available for paid international remote work

I help game teams build new mechanics, fix unreliable systems and integrate features into existing games. My strongest work is FiveM/Lua, C# gameplay in Godot and in-game UI. At Imperial Roleplay, I lead technical development as its sole active developer.

**[Hire me for your project](services/game-development.md)** · **[Review my engineering experience](recruitment/game-development.md)** · **[Contact](#contact)**  
[Watch gameplay](https://www.youtube.com/watch?v=sCjpi1mm2Hg) · [Inspect source](#engineering-samples) · [Technical leadership](#current-project-role) · [Technical skills](recruitment/technical-skills.md)

## How I Can Help Your Game

- **Gameplay systems:** Build or fix combat, abilities and timed gameplay states. [C# combat code and tests](engineering-samples/wizzard-combat-framework/README.md).
- **FiveM development:** Add a custom Lua/CfxLua resource or make an existing interaction reliable. [Imperial rescue systems](case-studies/emergency-response.md).
- **Game UI and HUD:** Turn game-state updates into a usable HUD or NUI screen. [Interactive vehicle HUD](https://chm-interactive-showcase-kamil-cde9.vercel.app/lab/vehicle-hud).
- **Multiplayer interactions:** Keep two players from claiming the same object and recover interrupted actions. [Lua interaction framework](engineering-samples/wizzard-physical-interaction-framework/README.md).
- **Debugging and integration:** Trace a gameplay failure or native crash before scoping the fix. [Native crash case study](projects/wizzard4s/crash-diagnostics.md).
- **Vehicle gameplay:** Integrate handling, checkpoints, drift or tuning. [WARSAW RACING](case-studies/warsaw-racing.md).
- **Technical art and asset integration:** Fit rigs, modular assets and materials to actual gameplay constraints. [FORSAKEN technical art](projects/forsaken/technical-art.md).

**[Explore Game Development Services](services/game-development.md)** · Start with one feature or a focused paid pilot.

## Current project role

**[Imperial Roleplay: Lead Developer](experience/imperial-roleplay.md)** · I set technical priorities, develop and integrate FiveM resources, connect gameplay to NUI, and prepare fixes and releases. [Imperial Fire Department](case-studies/emergency-response.md) shows those responsibilities through a physical rescue; the [Vehicle HUD](case-studies/vehicle-hud.md) shows the interface side.

## Game development

### IMPERIAL FIRE DEPARTMENT

**FiveM / CfxLua / NUI · Recorded solo gameplay and private source audit**

Equip the engine, stabilize a wreck, extract the patient, load the ambulance and hand the same patient to a medic. Server-controlled progression waits for observed transfers, while animation and vehicle-local anchors keep physical interactions aligned.

[<img src="https://i.ytimg.com/vi/sCjpi1mm2Hg/maxresdefault.jpg?sqp=-oaymwEmCIAKENAF8quKqQMa8AEB-AH-CYAC0AWKAgwIABABGFwgXChcMA8=&amp;rs=AOn4CLAhX7Xg8bKSSt1qznB6bZFHComp3A" alt="Imperial Fire Department: moving the rescued patient onto a stretcher." width="640">](https://www.youtube.com/watch?v=sCjpi1mm2Hg)

**[Watch the 3:28 showcase](https://www.youtube.com/watch?v=sCjpi1mm2Hg)** · [Rescue systems and recovery](case-studies/emergency-response.md)

### FORSAKEN

**Original third-person dark fantasy action RPG · Godot .NET / C# · In development**

Explore Ashenhold, Ashenwild and Blackmere and fight the Frost Warden. The combat system buffers input without cutting short committed attacks, samples the moving blade from the animated pose, and hands control to and from in-engine cinematics.

[Game and engineering case study](case-studies/forsaken.md) · [World, combat and technical art](projects/forsaken/README.md)

### WARSAW RACING

**Roblox / Luau · Vehicle gameplay and open-world engineering · Private source audit**

A custom controller turns player input into Ackermann steering, torque and surface-aware tire forces. Race rules use the resulting motion for directional checkpoints and drift scoring. Scripted rivals drive through the same simulation path.

[Vehicle and racing case study](case-studies/warsaw-racing.md) · [Vehicle physics](projects/warsaw-racing/vehicle-physics.md)

## Engineering samples

**Two inspectable game-code samples · 132 automated cases passed on each of Windows and Linux**

| Sample | What to inspect | Reproduce it |
| --- | --- | --- |
| <a name="wizzard-combat-framework-v100"></a>**WIZZARD Combat Framework** · C# / .NET / Godot | Deterministic 60 Hz combat, explicit commitment, input buffering and hit deduplication | [Source and setup](engineering-samples/wizzard-combat-framework/README.md) · [Architecture](engineering-samples/wizzard-combat-framework/docs/ARCHITECTURE.md) · [Tests](engineering-samples/wizzard-combat-framework/tests/Wizzard.Combat.Tests) · [33-case CI](https://github.com/KamilChmi/KamilChmi/actions/runs/48817522485) · [Windows gameplay](engineering-samples/wizzard-combat-framework/README.md#windows-gameplay) |
| <a name="wizzard-physical-interaction-framework-v100"></a>**WIZZARD Physical Interaction Framework** · Lua / CfxLua | One winner for each contested object reservation, revisioned state and transfer recovery | [Source and setup](engineering-samples/wizzard-physical-interaction-framework/README.md) · [Architecture](engineering-samples/wizzard-physical-interaction-framework/docs/ARCHITECTURE.md) · [Tests](engineering-samples/wizzard-physical-interaction-framework/tests) · [99-case CI](https://github.com/KamilChmi/KamilChmi/actions/runs/48817522527) |

## Native engine and multiplayer infrastructure

### WIZZARD4S

**C++ / Win32 / Direct3D 9 / SQL Server · Legacy MMORPG modernization**

Rebuild a legacy Windows client with MSVC v143, bring up a seven-service local stack and use matching PDBs to trace a crash to a faulty lifecycle assumption. [Read the native engineering case study](case-studies/wizzard4s.md) · [Follow the crash investigation](projects/wizzard4s/crash-diagnostics.md)

## Game UI and technical art

- <a name="vehicle-telemetry-and-nui"></a>**[Imperial Vehicle HUD](case-studies/vehicle-hud.md):** turn speed, RPM, gears and fuel updates into responsive instruments. [Try the independent browser exhibit](https://chm-interactive-showcase-kamil-cde9.vercel.app/lab/vehicle-hud).
- **[FORSAKEN technical art](projects/forsaken/technical-art.md):** integrate skeletal rigs, pose correction and PBR environments with gameplay and animation.
- <a name="wizzard-drive"></a>**[WIZZARD Drive](case-studies/wizzard-drive.md):** compare procedural vehicle geometry and near-field clipping in a browser renderer.

## Web and business software

<a name="hotel-booking-core"></a>[Hotel Booking Core](engineering-samples/hotel-booking-core/README.md) · <a name="tatra-grand-resort"></a>[Tatra Grand Resort](case-studies/tatra-grand-resort.md) · <a name="dommur"></a>[DOMMUR](case-studies/dommur.md) · <a name="bistro-coffee--cookies"></a>[Bistro](case-studies/bistro-reservations.md) · <a name="maison-noir"></a>[MAISON NOIR](case-studies/maison-noir.md) · [CHM Web Studio](https://chmwebstudio.pl/)

## Contact

I’m available for paid international remote roles and contracts in gameplay, game systems, game UI and tools. I work best with written, asynchronous communication.

**[Tell me what you’re building](https://chm-interactive-showcase-kamil-cde9.vercel.app/contact)** · [Paid pilots and delivery](services/game-development.md#how-we-work-together) · Discord: `unclewizzard_` · [Web studio contact](https://chmwebstudio.pl/kontakt)

[Evidence, ownership and verification](recruitment/technical-skills.md#reading-the-evidence) · [Full recruitment page](recruitment/game-development.md)
