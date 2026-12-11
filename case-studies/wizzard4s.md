# WIZZARD4S: Legacy MMORPG restoration & native C++ modernization

**Windows PC · C++ / Win32 · Direct3D 9 · SQL Server · Local R&D · Stage 00.8.5**

WIZZARD4S documents the work of bringing an existing MMORPG development stack back up locally and compiling its legacy client with a modern Windows toolchain. The difficult part was separating failures that look identical to a player: a stale client, a service that is running but not ready, a database dependency, or a crash in the client itself.

## Three engineering examples

- **Native client migration.** The project moved the build to Visual Studio 2022 Build Tools and MSVC v143. It addressed compiler and linker errors, restored dependencies, and produced a matching executable and symbol file. The Stage 00.8.5 report records a successful native build and launch on Windows 11. It does not show that this build entered the game world.
- **Service and database restoration.** The project report describes seven local service roles, from authentication and world coordination to patching and event logging. One repair restored a missing daily logging destination and gave the writer only the insert permission it needed. An earlier client reached the world after authentication and character selection; that result does not carry over to the modernized client.
- **Native crash diagnosis.** A reported access violation was traced with matching build symbols to a message-dialog lifecycle operation on an empty stack. A guard was added in the reported client variants. The incident documents the diagnosis and corrective change, not a separately repeated regression pass.

## What the evidence supports

| Milestone | Evidence and limit |
| --- | --- |
| Earlier local client entered the world | Reported complete login-to-world path. No evidence that this holds for Stage 00.8.5 or a multi-client session. |
| Stage 00.8.5 built and launched on Windows 11 | Recorded in the project report. No public binary, independent reproduction, end-to-end authorization, or graphical acceptance. |
| Direct3D 9 lifecycle and pacing work | The report describes code changes around device handling and frame limits. No renderer migration, stability certification, or measured performance gain. |

## Scope and contribution

This is documentation of AI-assisted engineering, technical supervision, integration, and local testing under WIZZARD Interactive. The underlying game, engine, codebase, and assets are third-party material. This case study is not an official release or a claim of authorship. No source, executables, media, symbols, or environment configuration from the original project are distributed here.

**Read more:** [Engineering notes](../projects/wizzard4s/README.md) · [Native crash diagnosis](../projects/wizzard4s/crash-diagnostics.md) · [GameDev portfolio](../recruitment/game-development.md)
