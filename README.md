# Kamil Chmielowski

**Founder & Game Developer — WIZZARD Interactive**  
Gameplay · Systems · Engine · Tools Programming  
**[Lead Developer — Imperial Roleplay](experience/imperial-roleplay.md)** · Independent FiveM project

I build gameplay systems and the tools I use to test and ship them. I work in C++, C#, Lua and Luau across DirectX 12, Godot .NET, FiveM and Roblox Studio. At Imperial Roleplay, I set technical priorities, define gameplay architecture, debug integrations and prepare releases.

[Public code and tests](#engineering-samples) · [Recruitment portfolio](recruitment/game-development.md) · [Email](mailto:chmielowskikamil7@gmail.com) · [LinkedIn](https://www.linkedin.com/in/kamil-chmielowski-11a095406/) · [YouTube](https://www.youtube.com/@wizzardinteractive) · [Discord](https://discord.gg/K6xVHGqWfK)

<a name="about-me"></a>
<a name="explore-my-work-in-60-seconds"></a>
<a name="featured-gameplay-and-project-showcases"></a>
<a name="game-development"></a>

## Currently developing

I share new gameplay, world updates, and engineering milestones from all three projects. [Subscribe to WIZZARD Interactive on YouTube](https://www.youtube.com/@wizzardinteractive) to see what I build and test next.

<a name="wizzard4s"></a>
<a name="native-engine-and-multiplayer-infrastructure"></a>

### [WIZZARD4S · C++ / Win32 / DirectX 12](projects/wizzard4s/README.md)

**SERVER REBORN — December 25, 2026**

| **7/7** | **167/181** | **25** | **17/17** |
| :---: | :---: | :---: | :---: |
| Local services running | SQL requirements covered (92.3%) | Gameplay handlers restored in prepared code | Scoped HF36 world-entry checks passed |

My native DX12 modernization brought Iberia back to playable offline movement. HF35 is locally deployed; HF36 is an unlinked client candidate. Online gameplay and private multiplayer remain pending. Results are reported from private development records, not public CI.

[Case study](case-studies/wizzard4s.md) · [Engineering report](projects/wizzard4s/engineering-report.md#december-25-milestones-and-evidence) · [History](projects/wizzard4s/engineering-history.md) · [Architecture](projects/wizzard4s/engineering-diagrams.md#december-25-current-integration) · [Watch original offline gameplay](https://youtu.be/N5HgFOyUruA)

[<img src="assets/evidence/wizzard4s/wizzard4s-iberia-hf2.webp" alt="Player character and work-in-progress HUD during a native DirectX 12 offline Iberia run (earlier HF2)" width="520">](projects/wizzard4s/dx12-local-world.md)

*Earlier HF2 offline gameplay frame; not HF36 online evidence.*

<a name="forsaken"></a>
<a name="warsaw-racing"></a>

| Project | What I built and where to see it |
| --- | --- |
| **[FORSAKEN](case-studies/forsaken.md)** · C# / Godot .NET | I built combat, equipment and world systems for a dark-fantasy RPG. [Frost Warden fight](https://youtu.be/r5luXX3pOuk) · [Inventory, merchant and world evidence](projects/forsaken/visual-showcase.md) · [itch.io devlog](https://unclewizzard.itch.io/forsaken) |
| **[WARSAW RACING](case-studies/warsaw-racing.md)** · Luau / Roblox | I built vehicle handling, workshop tuning and a dealership UI that checks purchase eligibility. [Motor Gallery](https://youtu.be/tvYAvAOxSMk) · [Driving, tuning and MERIDIAN showcase](projects/warsaw-racing/gameplay-showcase.md) · [itch.io devlog](https://unclewizzard.itch.io/warsaw-racing) |

<a name="technical-expertise"></a>
<a name="technical-skills-and-public-code-samples"></a>
<a name="what-i-work-with"></a>
<a name="how-i-can-help-your-game"></a>
<a name="game-ui-and-technical-art"></a>
<a name="3d-modeling--technical-art"></a>
<a name="code-and-ci"></a>
<a name="reproduce-the-results"></a>
<a name="engineering-work-you-can-inspect"></a>

## Engineering samples

<a name="wizzard-combat-framework"></a>
<a name="wizzard-combat-framework-v100"></a>
<a name="wizzard-physical-interaction-framework"></a>
<a name="wizzard-physical-interaction-framework-v100"></a>

| Repository | What the sample demonstrates | Verification scope |
| --- | --- | --- |
| [Combat Framework](https://github.com/KamilChmi/wizzard-combat-framework) | Fixed-step combat, buffered input and replay in C# | [33 core tests per OS (Windows and Linux)](https://github.com/KamilChmi/wizzard-combat-framework/actions/runs/50603436826) |
| [DX12 Engineering](https://github.com/KamilChmi/wizzard-dx12-engineering) | Fence retirement, cache admission and frame-gap detection in C++17 | [Three C++ test targets per job](https://github.com/KamilChmi/wizzard-dx12-engineering/actions/runs/51857306996) |
| [Physical Interaction](https://github.com/KamilChmi/wizzard-physical-interaction) | Lua reservations, state revisions and recovery | [99 portable and mocked cases per OS](https://github.com/KamilChmi/wizzard-physical-interaction/actions/runs/50603582363) |
| [Gameplay Systems](https://github.com/KamilChmi/wizzard-gameplay-systems) | C# inventory and equipment rules | [11 standalone .NET checks per OS](https://github.com/KamilChmi/wizzard-gameplay-systems/actions/runs/50603648526) |
| [Server Infrastructure](https://github.com/KamilChmi/wizzard-server-infrastructure) | Offline SQL contract and executable-metadata fixtures | [16 synthetic fixture checks per job](https://github.com/KamilChmi/wizzard-server-infrastructure/actions/runs/51857302551) |
| [Deployment Tools](https://github.com/KamilChmi/wizzard-deployment-tools) | Incremental installation and rollback in PowerShell | [12 fixtures per OS plus a Windows PowerShell 5.1 rollback check](https://github.com/KamilChmi/wizzard-deployment-tools/actions/runs/50603673074) |
| [Roblox Engineering](https://github.com/KamilChmi/wizzard-roblox-engineering) | Luau elevator scheduling with FIFO priority lanes, stale-arrival protection and recovery | [21 native Linux cases; test scope](https://github.com/KamilChmi/wizzard-roblox-engineering/blob/main/docs/verification.md) · [Windows/Linux CI](https://github.com/KamilChmi/wizzard-roblox-engineering/actions/runs/50610409267) |

These standalone examples make the engineering decisions easy to inspect and the tests easy to rerun. [Evidence and limitations](recruitment/technical-skills.md) · [Annotated code walkthroughs](recruitment/engineering-walkthroughs.md)

## Previous projects and experience

<a name="current-project-role"></a>
<a name="imperial-fire-department"></a>
<a name="imperial-hud"></a>
<a name="vehicle-telemetry-and-nui"></a>

- **[Imperial Roleplay](experience/imperial-roleplay.md) · Independent lead developer.** I integrated server-owned rescue state, physical interactions and NUI. [Recorded solo rescue](https://www.youtube.com/watch?v=sCjpi1mm2Hg) · [Vehicle HUD](case-studies/vehicle-hud.md)
- <a name="sosnowiec-rpg"></a>**[Sosnowiec RPG](case-studies/sosnowiec-rpg.md).** I worked on Lua systems, persistence, the DevStudio world editor and CEF integration in MTA:SA.
- <a name="wizzard-drive"></a>**[WIZZARD Drive](case-studies/wizzard-drive.md).** I built a browser driving simulation with camera-space clipping, traffic and live instruments. [Try the portfolio demos](https://chm-interactive-showcase-kamil-cde9.vercel.app/)

## Latest development updates

**[The official WIZZARD Interactive Discord is open](development-log/2026/discord-community.md).** Follow the three games, share feedback, or ask a question in the community.

[December engineering log](development-log/2026/december.md) · [All development updates](development-log/README.md). My December notes include WIZZARD4S offline runtime checks, seven-service activation and native DX12 client integration candidate, FORSAKEN patch recovery, and WARSAW RACING dealership and MERIDIAN footage.

## Contact and professional opportunities

I'm available for paid remote GameDev work on gameplay, integration, debugging and tools. I prefer written communication in English. [Tell me about your project](mailto:chmielowskikamil7@gmail.com) · [See the work I can take on](recruitment/game-development.md)

<a name="web-and-business-software"></a><a name="tatra-grand-resort"></a><a name="dommur"></a><a name="bistro-coffee--cookies"></a><a name="maison-noir"></a><a name="hotel-booking-core"></a><a name="contact"></a>
[Separate web and business software portfolio](recruitment/web-and-business-software.md)
