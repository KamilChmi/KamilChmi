# WIZZARD4S | Legacy MMORPG engineering

**Kamil Chmielowski · C++ · Direct3D 12 · Win32 · SQL Server · PowerShell**

I brought an inherited MMORPG client back to playable offline Iberia on a native Direct3D 12 path. I also recovered seven legacy server builds and validated an inactive integration package without switching on services or treating a local diagnostic result as online readiness.

[Concise case study](../../case-studies/wizzard4s.md) · [Full engineering report](engineering-report.md) · [30 chapters and 270 technical areas](engineering-history.md) · [Engineering diagrams](engineering-diagrams.md) · [Run the public examples](../../engineering-samples/wizzard4s/README.md)

[![Player-controlled offline Iberia on the native DX12 client](../../assets/evidence/wizzard4s/wizzard4s-iberia-hf2.webp)](dx12-local-world.md)

[Watch Return to Iberia](https://youtu.be/N5HgFOyUruA) · [Earlier Direct3D 9 gameplay](https://youtu.be/N_75ZfVTP1o). These come from different sessions. They do not establish matched visual parity or a frame-rate comparison.

## Verification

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
- **Build and infrastructure:** [Incremental MSBuild and startup](build-infrastructure.md), [historical server architecture](server-architecture.md), [illustrative SQL Server guard](sql-server-consistency-guard.md).
- **What remains:** Strict client dependency compatibility, approved service and database configuration, validation of login and persistence contracts, explicit runtime authorization, and a verified online session.

I document my modernization and integration work. The original game, proprietary source and assets are not distributed. [Recruitment portfolio](../../recruitment/game-development.md).

I share offline Iberia walkthroughs and explain what changes in the renderer. [Subscribe on YouTube for the next update](https://www.youtube.com/@wizzardinteractive).

### Join the conversation

Follow WIZZARD4S’s offline Iberia progress and engineering notes in the [official WIZZARD Interactive Discord](https://discord.gg/K6xVHGqWfK).
