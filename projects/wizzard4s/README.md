# WIZZARD4S engineering notes

[Return to case study](../../case-studies/wizzard4s.md)

WIZZARD4S is a local research project using an existing legacy MMORPG codebase. The baseline described here is **Stage 00.8.5**. This section separates inherited project scale from the work of restoring, debugging, and building it.

| Measure | Documented figure | What it describes |
| --- | ---: | --- |
| C++ source files | 1,248 | Existing codebase |
| Header files | 1,349 | Existing codebase |
| Visual Studio solutions | 38 | Existing development environment |
| Server services | 7 | Local service environment described by the report |
| Files in the integrated development package | 4,629 | Stage 00.8.5 inventory, not authored output |
| Native objects | 290 | Documented build inventory, not an incremental benchmark |

## Read by discipline

- [Server, sessions, and database](server-architecture.md): local service orchestration, prior world-entry evidence, and a least-privilege logging repair.
- [Native client and renderer](native-modernization.md): MSVC toolchain migration, Windows launch evidence, and Direct3D 9 work.
- [Crash diagnostics](crash-diagnostics.md): narrowing a generic access violation to a UI lifecycle rule.
- [Build and launch engineering](build-infrastructure.md): differentiating a full build, incremental rebuild, isolated deployment, and ordinary launch.

## Evidence boundary

The project report records native build and launch of the modernized client on Windows 11. It separately records a full local world entry with an earlier client. No new runtime or performance test was run for this portfolio update. The latest client-to-world path, repeatable rendering stability, performance baselines, and production security remain unverified.

These notes are a newly written, sanitized account of AI-assisted project work and integration. They do not distribute any original game source, build packages, binaries, assets, symbols, player data, runtime logs, or configuration.
