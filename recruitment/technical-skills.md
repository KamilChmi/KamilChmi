# Engineering competencies

Each competency points to public code, a recorded scenario or a documented engineering milestone. [Choose a recruitment path](game-development.md#find-the-work-that-fits-your-team) or [compare the verification levels](#detailed-evidence-matrix).

## Gameplay evidence at a glance

- **Combat and RPG interfaces:** [Frost Warden encounter](https://youtu.be/r5luXX3pOuk) · [Equipment V4](https://www.youtube.com/shorts/wIWVmmwS5jA) · [Weapon Shop](https://www.youtube.com/shorts/CXrHChE6EGE) · [C# combat code](../engineering-samples/wizzard-combat-framework/README.md).
- **Vehicle UI and local interactions:** [Motor Gallery price and balance](https://youtu.be/tvYAvAOxSMk) · [Tuning and driving](https://youtu.be/z03YUEdWXWU) · [MERIDIAN single-run frames](../projects/warsaw-racing/gameplay-showcase.md#meridian-elevator-and-commercial-interiors).
- **Native engine bring-up:** [DX12 offline evidence](../projects/wizzard4s/dx12-local-world.md) · [Earlier D3D9 gameplay](https://youtu.be/N_75ZfVTP1o) · [Verification limits](../case-studies/wizzard4s.md#historical-gameplay-evidence).

## Competencies at a glance

- **Gameplay engineering**: C# combat rules control commitment, cooldowns and hit deduplication at 60 Hz. In the RPG, physics samples the animated blade and encounter logic drives a phased boss. [Public Combat Framework](../engineering-samples/wizzard-combat-framework/README.md) · [FORSAKEN gameplay](../projects/forsaken/gameplay-systems.md)
- **Multiplayer and game systems**: CfxLua reserves a shared entity, rejects stale operations and recovers interrupted transfers. Imperial coordinates a patient and equipment through multiple physical actions. [Public interaction architecture](../engineering-samples/wizzard-physical-interaction-framework/docs/ARCHITECTURE.md) · [Imperial networking and recovery](../projects/imperial-fire-department/networking-and-recovery.md)
- **Native C++ and engine engineering**: Move a Win32 client to MSVC v143, work across Direct3D 9 device and resource lifecycles, and match native symbols before diagnosing a crash. [Native modernization](../projects/wizzard4s/native-modernization.md) · [GPU cache and frame continuity samples](../engineering-samples/wizzard4s/README.md) · [PDB crash investigation](../projects/wizzard4s/crash-diagnostics.md)
- **Native server and SQL integration:** Recover a seven-service legacy Windows environment, introduce transactional persistence and validate gameplay protocol contracts. [December 25 evidence table](../projects/wizzard4s/engineering-report.md#december-25-milestones-and-evidence) · [Current service architecture](../projects/wizzard4s/server-architecture.md) · [Runtime gates](../projects/wizzard4s/runtime-verification.md#december-25-runtime-and-candidate-evidence).
- **Vehicle gameplay and simulation**: Ackermann steering, drivetrain and tire contact logic feed Roblox physics; checkpoint, damage, drift and tuning systems interpret vehicle state. [WARSAW physics](../projects/warsaw-racing/vehicle-physics.md) · [Racing and scripted drivers](../projects/warsaw-racing/racing-systems.md) · [Gameplay chapters](../projects/warsaw-racing/gameplay-showcase.md) · [Workshop UI and development credits](https://youtu.be/z03YUEdWXWU)
- **Game UI programming**: Separate incoming Lua telemetry and NUI messages from how speed, RPM, gears and fuel are presented. [Vehicle HUD case study](../case-studies/vehicle-hud.md) · [Try the independent HUD](https://chm-interactive-showcase-kamil-cde9.vercel.app/lab/vehicle-hud)
- **3D modeling, technical art and animation**: Bring skeletal rigs, pose correction and PBR scenes into gameplay; placement offsets and animation phases support actual interactions. [3D portfolio](../services/technical-art.md) · [FORSAKEN technical art](../projects/forsaken/technical-art.md) · [Imperial spatial interactions](../projects/imperial-fire-department/physical-interactions.md)
- **Development tools and infrastructure**: Versioned PowerShell patching verifies baselines and manifests, with rollback. Native builds restore dependencies and produce matching symbols. Local MMORPG services integrate through SQL Server, 32-bit ODBC and Docker/WSL2. [FORSAKEN PIPELINE 4.0](../projects/forsaken/pipeline-4.md) · [WIZZARD4S build tooling](../projects/wizzard4s/build-infrastructure.md) · [Local services](../projects/wizzard4s/server-architecture.md)
- **Testing and technical diagnostics**: xUnit and Lua cases cover timing, simultaneous requests and recovery. Static release checks separate syntax and integrity from what actually happened in the game. [C# CI · 33 cases](https://github.com/KamilChmi/KamilChmi/actions/runs/48812363475) · [Lua CI · 99 cases](https://github.com/KamilChmi/KamilChmi/actions/runs/48812869540) · [Imperial verification](../projects/imperial-fire-department/verification.md)
- **Game tools programming**: Separate scene data, revisions, concurrent edit safeguards and published snapshots. [DevStudio world editor](../projects/sosnowiec-rpg/devstudio-world-editor.md)
- **Gameplay backend and persistence**: Keep durable operation outcomes and ownership distinct from session entities; apply transactions to selected financial writes. [Database architecture](../projects/sosnowiec-rpg/database-architecture.md) · [Multiplayer and persistence](../projects/sosnowiec-rpg/multiplayer-and-persistence.md)
- **Technical leadership**: Decide priorities, develop and integrate FiveM resources, and protect existing behavior as changes move toward release. [Current Imperial Roleplay project role](../experience/imperial-roleplay.md)

<a name="technical-evidence-matrix"></a>

## Standalone repositories

| Sample | What I can demonstrate | Verification scope |
| --- | --- | --- |
| [Combat Framework](https://github.com/KamilChmi/wizzard-combat-framework) | Fixed-step combat, buffered input and replay in C# | [33 core tests per OS (Windows and Linux)](https://github.com/KamilChmi/wizzard-combat-framework/actions/runs/50603436826) |
| [DX12 Engineering](https://github.com/KamilChmi/wizzard-dx12-engineering) | Fence retirement, cache admission and frame-gap detection in C++17 | [Three CTest targets per job; no GPU or driver tests](https://github.com/KamilChmi/wizzard-dx12-engineering/actions/runs/50604303464) |
| [Physical Interaction](https://github.com/KamilChmi/wizzard-physical-interaction) | Lua reservations, state revisions and recovery | [99 portable and mocked cases per OS; no live FiveM test](https://github.com/KamilChmi/wizzard-physical-interaction/actions/runs/50603582363) |
| [Gameplay Systems](https://github.com/KamilChmi/wizzard-gameplay-systems) | C# inventory and equipment rules | [11 tests per OS; not a runnable Godot project](https://github.com/KamilChmi/wizzard-gameplay-systems/actions/runs/50603648526) |
| [Server Infrastructure](https://github.com/KamilChmi/wizzard-server-infrastructure) | Offline SQL contract and executable-metadata fixtures | [16 fixtures per job; no live SQL Server or binary validation](https://github.com/KamilChmi/wizzard-server-infrastructure/actions/runs/50604335500) |
| [Deployment Tools](https://github.com/KamilChmi/wizzard-deployment-tools) | Incremental installation and rollback in PowerShell | [12 fixtures per OS plus Windows PowerShell 5.1; no production deployment](https://github.com/KamilChmi/wizzard-deployment-tools/actions/runs/50603673074) |
| [Roblox Engineering](https://github.com/KamilChmi/wizzard-roblox-engineering) | Luau elevator scheduling with FIFO priority lanes, stale-arrival protection and recovery | [21 native Linux cases; test scope](https://github.com/KamilChmi/wizzard-roblox-engineering/blob/main/docs/verification.md) · [Windows/Linux CI](https://github.com/KamilChmi/wizzard-roblox-engineering/actions/runs/50610409267) |

## Detailed evidence matrix

The hosted evidence covers **33 C# + 99 Lua game-framework cases on each of Windows and Linux** and **10 separate TypeScript business-rule cases** ([CI](https://github.com/KamilChmi/KamilChmi/actions/runs/48791154956)). The 142 total counts each case once. The historical framework runs are retained in the matrix above.

| Engineering example | Evidence level and limit |
| --- | --- |
| [Combat Framework: fixed-tick combat, replay and Godot adapter](../engineering-samples/wizzard-combat-framework/docs/VERIFICATION.md) | Public C# source and hosted Windows/Linux core tests. Independent Linux headless Godot check is separate from the [reviewed Windows recording](../engineering-samples/wizzard-combat-framework/README.md#windows-gameplay). |
| [Physical Interaction Framework: reservations, entity identity and recovery](../engineering-samples/wizzard-physical-interaction-framework/docs/VERIFICATION.md) | Public Lua source; hosted portable and mocked adapter suites. No independent live two-client FiveM acceptance. |
| [Imperial rescue: animations, spatial transforms, NUI and versioned delivery](../case-studies/emergency-response.md) | Approved local gameplay and static standalone audit. Historical Lua/NUI reports are not a fresh rerun or multi-crew proof. |
| [FORSAKEN: contact sampling, boss phases, asynchronous travel and procedural art](../projects/forsaken/verification-and-roadmap.md) · [In-engine visual showcase](../projects/forsaken/visual-showcase.md) | Private implementation and asset inventory. Earlier gameplay and travel evidence are scoped to their versions. Eight stills show the first two boss phases; the [full Frost Warden recording](https://youtu.be/r5luXX3pOuk) separately shows all three and the 20 HP victory. Neither establishes build identity, independent runtime acceptance or performance. |
| [WARSAW: fleet, racing, damage and upgrades](../projects/warsaw-racing/verification.md) | Static CP10 audit, earlier local observations and the separate edited December 12 showcase. No resolved build match, production save/rejoin or multiplayer matchmaking verification. |
| [WARSAW: A*, priority queue and world door interactions](../projects/warsaw-racing/world-and-navigation.md) | The inspected A* implementation is in the inactive legacy GPS path. Current city and doors are separate systems. |
| [Sosnowiec RPG: tools, persistent systems, CEF and content](../projects/sosnowiec-rpg/verification.md) | Private implementation and reproducible static checks. No independent MTA, migration execution or multiplayer acceptance. |
| [WIZZARD4S: native C++ integration, DirectX 12, and MSVC/MSBuild](../case-studies/wizzard4s.md) | I integrated and tested manually controlled offline Iberia on an HF2 native DX12 build. The first HF1 health trace supports responsiveness only. A separate local HF3.4 suite passed the offline gameplay scenarios, but not the batch catalog or visual acceptance. HF11 historically prepared inactive tooling; December 25 records report HF35 deployed, seven local services running and 167/181 SQL requirements. HF36 client source compiled in part with 17/17 scoped entry checks, but the full client did not link and online gameplay is unverified. [SQL and build evidence](../projects/wizzard4s/engineering-report.md). [Native world](../projects/wizzard4s/dx12-local-world.md) · [Runtime evidence](../projects/wizzard4s/runtime-verification.md). |
| [WIZZARD Drive: projective geometry and clipping](../case-studies/wizzard-drive.md) · [Hotel Booking Core: deterministic TypeScript rules](../engineering-samples/hotel-booking-core/README.md) | Browser rendering comparison and public TypeScript tests. Separate [Tatra](../case-studies/tatra-grand-resort.md) and [Bistro](../case-studies/bistro-reservations.md) reports cover private local database work, not public production back ends. |

## Recent version-scoped evidence

- **December 25 — WIZZARD4S HF30–HF36:** 7/7 local service startup, 167/181 SQL requirements, 25 restored handlers in prepared MapServer source and 873/873 protocol checks. HF35 deployed locally; HF36 is a candidate with 17/17 scoped entry checks, three compiled C++ files, and 23 reported SafeSEH link errors. [Evidence register](../projects/wizzard4s/engineering-report.md#december-25-milestones-and-evidence). These are private development reports, distinct from public CI or real online gameplay.

[Offline DX12 and GPU uploads](../projects/wizzard4s/dx12-local-world.md) · [Roblox/Luau automotive world](../projects/warsaw-racing/automotive-world.md) · [Godot/C# equipment and rendering](../projects/forsaken/equipment-and-world-evolution.md). Recent project reports are kept separate from historical benchmarks and hosted engineering-sample CI.

- **NPC behaviour:** [Citizen tasks, branching dialogue and bounded A*](../projects/forsaken/npc-systems.md). Selected C.1 HF1 owner observations are distinct from C.1.1 source inventory and static route coverage.
- **RPG architecture and UI:** [Item identity, equip flow, merchant checks and local saves](../projects/forsaken/rpg-item-systems.md). Inventory and merchant integration belong to the delivered C.1.1 candidate, pending installation and runtime acceptance.
- **Graphics and technical art:** [Modular city and environment production](../projects/forsaken/world-architecture.md) · [B.6 batching and owner benchmark](../projects/forsaken/performance-engineering.md). The benchmark does not include the newer production population.
- **Native engine and tooling:** [Raw-CSV recalculation](../projects/wizzard4s/performance-engineering.md#recalculated-world-benchmark) · [MSBuild records](../projects/wizzard4s/build-infrastructure.md#recorded-incremental-builds). Versioned work on a third-party engine, not a production performance or stability claim.

## Match the claim to the evidence

- **Implemented and tested:** Run the [C# core](../engineering-samples/wizzard-combat-framework/README.md) or [Lua portable and mocked suites](../engineering-samples/wizzard-physical-interaction-framework/README.md). These do not replace a live engine or multiplayer test.
- **Owner-observed runtime:** Review the [original FORSAKEN recordings](../projects/forsaken/visual-showcase.md#gameplay-videos) or [WIZZARD4S historical gameplay](../projects/wizzard4s/modernization-journey.md). A recording verifies the actions it shows, not later revisions.
- **Delivered source awaiting acceptance:** [FORSAKEN C.1.1 items and equipment](../projects/forsaken/rpg-item-systems.md) remain pending installation and runtime acceptance.
- **Private implementation audit:** [WARSAW RACING](../projects/warsaw-racing/verification.md) and [SOSNOWIEC RPG](../projects/sosnowiec-rpg/verification.md) document inspected systems; private repositories are not part of this portfolio.
- **In progress or planned:** Follow the [development log](../development-log/README.md). The WIZZARD4S evidence separates early Direct3D 9 performance traces, native DX12 offline gameplay, HF35 local service deployment and HF36 candidate validation. It does not establish a complete migration or multiplayer.

## Reading the evidence

I publish standalone samples so readers can inspect the code and rerun the tests. The project reports describe my technical direction, integration and testing; they distinguish source review, recorded gameplay and reported milestones. The sample repositories document provenance and contributions. I lead Imperial Roleplay as an independent project.

[Recruitment tracks](game-development.md) · [Portfolio](../README.md) · [Email me](mailto:chmielowskikamil7@gmail.com) · [Website contact](https://chm-interactive-showcase-kamil-cde9.vercel.app/contact)

For a fuller Godot integration example, I documented how [FORSAKEN's RPG systems](../case-studies/forsaken.md), [equipment and rig](../projects/forsaken/black-forge.md), and [Forward+ world](../projects/forsaken/dynamic-world-systems.md) connect. The case study separates earlier playable footage from later prepared updates and install checks.
