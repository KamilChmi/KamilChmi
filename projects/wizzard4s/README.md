# WIZZARD4S | Legacy MMORPG engineering

**Kamil Chmielowski · C++ · Direct3D 12 · Win32 · SQL Server · PowerShell**

I brought an inherited MMORPG client back to playable offline Iberia on a native Direct3D 12 path. I also recovered seven legacy server builds and subsequently brought all seven services up in my private Windows development environment. Online gameplay remains unverified.

## Server Reborn — December 25, 2026

| **7/7** | **167/181** | **25** | **17/17** |
| :---: | :---: | :---: | :---: |
| Local services running | SQL requirements covered (92.3%) | Gameplay handlers restored in prepared code | Scoped HF36 world-entry checks passed |

HF35 is deployed in my private Windows environment, with 7/7 local services reported RUNNING. HF36 is a client integration candidate: three changed C++ files compiled and 17/17 scoped world-entry checks passed; no new client EXE was produced because strict linking still reports 23 SafeSEH errors. Online Iberia and private multiplayer are not yet available. SQL coverage is not a measure of game completion; reported game results are separate from public standalone tests.

[Case study](../../case-studies/wizzard4s.md) · [Full engineering evidence](engineering-report.md#december-25-milestones-and-evidence) · [Development history](engineering-history.md) · [Architecture](engineering-diagrams.md#december-25-current-integration) · [Public samples](../../engineering-samples/wizzard4s/README.md)

[![Player-controlled offline Iberia on the native DX12 client](../../assets/evidence/wizzard4s/wizzard4s-iberia-hf2.webp)](dx12-local-world.md)

*Earlier HF2 offline gameplay frame; not HF36 online evidence.* [Watch Return to Iberia](https://youtu.be/N5HgFOyUruA) · [Earlier Direct3D 9 gameplay](https://youtu.be/N_75ZfVTP1o). These come from different sessions. They do not establish matched visual parity or a frame-rate comparison.

### WIZZARD4S — Server Reborn & Native DX12 Online Integration (HF30–HF36, December 25, 2026)

I moved the private Windows development environment from zero running server services to **7/7 RUNNING** (Log, Control, Login, Patch, World, Map and Relay). HF35 was deployed locally; HF36 remains a client integration candidate.

| Milestone | Reported development result |
|---|---|
| HF30–HF31 | Transactional character persistence and local SQL integration; 76/181 → 167/181 (+91, 92.3% of SQL requirements). |
| HF31 HF1–HF2 / HF32 | Seven Windows services running; six TCP endpoints and actual patch negotiation/address handoff, as reported. |
| HF33 | 25 restored handlers in prepared MapServer code; 873/873 protocol checks |
| HF34 | 6/6 builds, 46/46 gameplay checks, 16/16 malformed-packet checks |
| HF35 | 6/6 builds, 83/83 integration checks, 15/15 malformed-packet checks, 7/7 HUD checks, 5/5 deployment/rollback simulations; 7/7 services running |
| HF36 | 17/17 scoped world-entry checks, three modified C++ files compiled; full client link failed with 23 reported SafeSEH errors. |

I improved transactional character persistence, packet validation, server-side gameplay authority and position correction, and connected the online world-state module to the native DX12 client packet path. These results are from my development reports and local deployment records, not independent end-to-end verification.

**Online gameplay is not yet available.** Remaining gates include 23 reported SafeSEH linker errors in external libraries, authorized test access, full client linking, MapServer gameplay activation and a real online Iberia session. The offline client remains preserved. No proprietary source, assets or private configuration are published.

<a name="verification"></a>

## Verification (historical checkpoints)

| Evidence | What it establishes |
|---|---|
| Windows HF3.4 offline WorldStability PASS | Passed the 600-second offline scenario. The separate batch catalog check and visual review are covered in [runtime verification](runtime-verification.md). |
| Seven strict x86 builds; 21 recorded artifact identities | Build and artifact validation, not seven running services. |
| Updated HF8 Control EXE and HF9 staging | Linked, symbol-matched and staged without activation. |
| HF11 Windows preparation and 21/21 retained artifact matches | Inactive integration tooling. I did not start services, change SQL or run online gameplay. |
| HF11 portable fixtures: 28/28 | Configuration, COFF and SQL package tests separate from Windows preparation. |
| 206 SQL dependency assessment records | Inventory, not 206 proven runtime dependencies or successful calls. |
| HF28 Windows run: 76/181 SQL bindings; modified Map Server strict build and artifact checks passed | SQL binding matrix coverage (41.99%), not overall game completion or online readiness. |
| HF29 Windows run: physical Recall tables, 5/5 controlled disconnect checkpoints, isolated character save/read round-trip completed | Owner-run local test log; production save boundary and login-startup SQL call still require validation. No new accepted bindings or activated services. [Development log](../../development-log/2026/december.md#wizzard4s-hf29--character-persistence-and-recovery). |

## Follow the work

- **Graphics and engine systems:** [GPU cache and fence lifetime](gpu-resource-management.md), [offline rendering and world interaction](dx12-local-world.md), [render timing](performance-engineering.md).
- **Native debugging and testing:** [Matching PDBs to crash evidence](crash-diagnostics.md), [runtime acceptance](runtime-verification.md), [legacy C++ modernization](native-modernization.md).
- **Build and infrastructure:** [Incremental MSBuild and startup](build-infrastructure.md), [current and historical server architecture](server-architecture.md), [illustrative SQL Server guard](sql-server-consistency-guard.md).
- **What remains:** Full client linking, remaining SQL contracts, authorized test access, MapServer gameplay activation and a verified online session.

I document my modernization and integration work. The original game, proprietary source and assets are not distributed. [Recruitment portfolio](../../recruitment/game-development.md).

I share offline Iberia walkthroughs and explain what changes in the renderer. [Subscribe on YouTube for the next update](https://www.youtube.com/@wizzardinteractive).

### Join the conversation

Follow WIZZARD4S’s offline Iberia progress and engineering notes in the [official WIZZARD Interactive Discord](https://discord.gg/K6xVHGqWfK).
