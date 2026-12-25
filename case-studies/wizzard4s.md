# WIZZARD4S: Bringing Iberia back on a native DirectX 12 client

**C++ / Win32 · MSVC v143 · Direct3D 9 and 12 · Local MMORPG R&D**

I started with a legacy Windows client that was difficult to build and even harder to diagnose. I wanted to get back into Iberia on a native DirectX 12 renderer without losing the character, camera, and world behavior that made the original game recognizable. On December 14 I entered Iberia and moved my character in the offline development build. That was the milestone. It wasn't the end of the migration.

**Server Reborn · December 25, 2026**

| **7/7** | **167/181** | **25** | **17/17** |
| :---: | :---: | :---: | :---: |
| Local services running | SQL requirements covered (92.3%) | Gameplay handlers restored in prepared code | Scoped HF36 world-entry checks passed |

**December 25, 2026 · HF35 deployed locally · HF36 client integration candidate.** The offline DX12 client is preserved; the new client has not linked (23 reported SafeSEH errors). Online Iberia and private multiplayer are not yet available.

[Full current evidence](../projects/wizzard4s/engineering-report.md#december-25-milestones-and-evidence) · [Architecture](../projects/wizzard4s/engineering-diagrams.md#december-25-current-integration) · [Engineering timeline](../projects/wizzard4s/engineering-history.md) · [What I tested](../projects/wizzard4s/runtime-verification.md)

[<img src="../assets/evidence/wizzard4s/wizzard4s-iberia-hf2.webp" alt="Offline native DX12 gameplay in Iberia, with the player character and work-in-progress HUD" width="640">](../projects/wizzard4s/dx12-local-world.md)

*Actual frame from my offline HF2 session, after I took manual control of my character. The sky, terrain transitions, and HUD still had gaps. The frame shows an in-world view and HUD; it doesn't demonstrate movement or establish the graphics API on its own.*

## What changed

| Challenge | What I worked on | What the evidence supports |
| --- | --- | --- |
| Make a legacy client buildable and diagnosable | Modernize the Win32/MSVC toolchain, restore SDK dependencies and local services, and keep each executable paired with its symbols. | Earlier Windows build and launch, scoped local service recovery, and a symbolized message-dialog crash diagnosis. Not production deployment. |
| Bring up a native renderer without losing the world | Connect map activation and streaming to terrain, world objects, characters, equipment, and basic HUD; separate draw data from upload lifetime. | Manually controlled offline Iberia on HF2, with scoped smoke and stability passes on that build. Later visual changes carry their own validation status. |
| Make memory failures visible | Add admission and lifetime counters, track fence-completed uploads, separate soft cache pressure from the hard cap, and reduce index storage where eligible. | One trace reported **1,406 pinned resources and 422 allocation rejections** as the effective target went from **384 to 112 MiB**. The design response is reported; the numbers do not prove a before/after improvement. |
| Make local iteration and failures easier to reproduce | Reuse valid build objects, start the existing binary through FAST START, validate patch manifests and retain rollback, and distinguish a responsive client from a test that can close itself. | Separate build, launcher, health, and automated-suite records. The December 17 health sample stayed responsive; automated completion was not confirmed for that run. |

[Build and launch](../projects/wizzard4s/build-infrastructure.md) · [GPU resources](../projects/wizzard4s/gpu-resource-management.md) · [Offline rendering and gameplay](../projects/wizzard4s/dx12-local-world.md) · [Crash diagnosis](../projects/wizzard4s/crash-diagnostics.md)

## Historical gameplay evidence

[<img src="../assets/evidence/wizzard4s/wizzard4s-early-optimization-before.webp" alt="Earlier Direct3D 9 development gameplay in Iberia with visible vegetation and the legacy HUD" width="640">](https://youtu.be/N_75ZfVTP1o)

[Watch the earlier Direct3D 9 gameplay](https://youtu.be/N_75ZfVTP1o). It shows the world already running, with visible stutter. Its exact source revision isn't known. The native DX12 frame above comes from a different run. Read these in sequence: an already playable historical D3D9 client, then the offline milestone where I regained manual character movement with the native renderer. These captures aren't a controlled performance or visual parity comparison. [Native build and verification details](../projects/wizzard4s/dx12-local-world.md)

## From access violation to root cause

I matched the failing executable with its PDB and traced a native crash to a close path that could remove a dialog from an empty stack. A guard was added in both affected variants. The diagnosis and correction are documented; the original failure sequence was not independently replayed for this portfolio. [Follow the investigation](../projects/wizzard4s/crash-diagnostics.md).

## Measurements that changed how I worked

| Evidence | What I can say |
| --- | --- |
| MSVC build samples | **45 min 36 s**, **9 min 10 s**, **52.35 s**, and **15.41 s** on different revisions and build scopes. These aren't a controlled speedup comparison. |
| Earlier Direct3D 9 traces | Mean billboard CPU phase: **89.301 → 18.764 ms**. The later trace averaged **4.70 successful Present events/sec**. No matched workload or claim about DX12 speed. |
| December 17 local health observation | **285.35 ms** launcher overhead, **899.67 s** of monitoring, **12,439** successful Present returns and **0 unsafe** samples. Monitoring observed responsiveness. It did not establish automated shutdown or stability acceptance. |

[Build measurement scope](../projects/wizzard4s/build-infrastructure.md#selected-december-build-measurements) · [Legacy trace method](../projects/wizzard4s/performance-engineering.md#recalculated-world-benchmark) · [December 17 health evidence](../projects/wizzard4s/runtime-verification.md#december-17-health-observation)

## Role and evidence

I direct the work, review implementation changes, and handle integration, debugging, and hands-on local validation. I don't claim sole authorship or ownership of inherited 4Story technology. This portfolio includes approved gameplay imagery and documentation, not the original code, binaries, assets, raw logs, or infrastructure.

A longer Windows run earlier stopped presenting frames around a window-state change; the original trigger is not verified. A later HF3.4 offline retest passed WorldSmoke, WorldWindow and WorldStability. The batch catalog still failed and visual review remained open. [Later runtime evidence](../projects/wizzard4s/runtime-verification.md#december-17-window-state-retest). Full DX12 migration, original NPC dialogs and combat systems, stable 60 FPS, visual parity, production readiness, and multiplayer are not verified.

## Server Reborn and current status

I moved beyond build-only preparation: the December 25 local deployment records report all seven HF35 Windows services running. I increased coverage of the scoped SQL requirements from 76/181 to 167/181 (+91), restored 25 gameplay handlers in prepared source, and compiled three modified C++ files in the HF36 native DX12 client candidate.

The 873/873 protocol checks and HF35's 83/83 integration checks are reported scoped development checks, not evidence that a player authenticated. HF36's 17/17 world-entry checks did not produce a fully linked client or a real online session. **Current boundary:** HF35 is the locally deployed server baseline, with MapServer still in server-only mode. HF36 changes are a separate client candidate. Authorized client dependencies and test access, strict full-client linking, approved gameplay activation, authenticated entry into Iberia and real gameplay/persistence tests remain open. Private multiplayer requires a separate multi-client test. The existing offline executable was preserved but not rerun after HF36. Public standalone CI tests do not exercise the private game.

**Historical foundation (December 19–20):** seven strict server builds, 21 EXE/PDB/MAP artifact identities, HF8 Control Server binary validation, HF9 staging and HF11 inactive preparation; 28/28 portable HF11 fixtures were separate from the Windows receipt. Those milestones remain valid within their original scope.

[Engineering landing](../projects/wizzard4s/README.md) · [Full report](../projects/wizzard4s/engineering-report.md) · [Development history](../projects/wizzard4s/engineering-history.md) · [Standalone samples](../engineering-samples/wizzard4s/README.md) · [Recruitment portfolio](../recruitment/game-development.md)

### Join the conversation

I share WIZZARD4S gameplay footage and technical updates in the [official WIZZARD Interactive Discord](https://discord.gg/K6xVHGqWfK); join to discuss the work in progress.
