# WIZZARD4S: Rebuilding a legacy MMORPG client

**00.9.6 HF2 — First playable DirectX 12 world.** Kamil entered Iberia and manually controlled the character offline on the developing native C++ client. WorldSmoke and WorldStability passed in this build. The 00.9.7 visual fixes are pending owner runtime review; full rendering parity, online play and production validation are not established. [DirectX 12 case study](../projects/wizzard4s/dx12-local-world.md).

**00.8.8 milestone:** The owner ran the rebuilt legacy client in the local world. In two owner-run captures, billboard timing fell from **89.301 to 18.764 ms** and the overall Present rate rose from **3.35 to 4.70 FPS**. These CPU-side intervals were independently recalculated; scene and workload were not controlled. The client remains well below the 60 FPS target. [Benchmark and limitations](../projects/wizzard4s/performance-engineering.md#recalculated-world-benchmark) · [MSBuild and incremental reuse](../projects/wizzard4s/build-infrastructure.md#recorded-incremental-builds)

**Native C++ / Win32 · Direct3D 9 · SQL Server · Local R&D · 00.8.5.1 world entry / 00.8.6 build**

Restore a seven-service MMORPG stack, then rebuild its native Windows client without losing the ability to diagnose failures across graphics, networking, and the database. Stage 00.8.5 documents a native Windows 11 build and launch using MSVC v143. The earlier client completed the local login-to-world path first. After the 00.8.5.1 local server update, Kamil also recorded the rebuilt client entering Iberia. The recording showed severe stutter. The 00.8.6 build succeeded, but final deployment and measured gains were not established for that version. The 00.8.8 evidence above is a separate milestone.

[Debugging and technical integration services](../services/game-development.md#additional-engineering-support)

## Historical gameplay evidence

This December 11, 2026 recording shows the local client already in the game world, with uneven motion that motivates the frame-pacing investigation. It is not the separately documented 00.8.5.1 entry or an identified benchmark run.

[<img src="../assets/evidence/wizzard4s/wizzard4s-early-optimization-before.webp" alt="Historical WIZZARD4S gameplay: third-person character, wooded terrain, minimap and skill hotbars" width="720">](https://youtu.be/N_75ZfVTP1o)

*Historical in-engine capture from an early optimization stage. Exact client revision unconfirmed.*

[Watch the Early Optimization Showcase — BEFORE](https://youtu.be/N_75ZfVTP1o) · [Modernization journey](../projects/wizzard4s/modernization-journey.md)

## From access violation to root cause

The Windows client was exiting with a native access violation. The investigation matched the failing executable to its PDB, resolved the failure to the message-dialog lifecycle, and traced it to a close path that tried to remove an entry from an empty stack. A guard was added to both affected client variants. The diagnosis and change are documented; an independent regression rerun is still missing.

## What changed

- **Native build:** Moved the client to Visual Studio 2022 Build Tools and MSVC v143, resolving compiler, linker, and legacy dependency issues. The build produced a matching executable and symbol file.
- **Service and database recovery:** Restored the local services, verified database backup and restore, and resolved legacy ODBC and collation issues. The logging repair restored a missing daily destination and granted the writer only the insert permission it needed.
- **Graphics and development tooling:** Added CPU-side frame-phase instrumentation, adjusted frame scheduling and hardened Direct3D 9 error paths in the 00.8.6 source. [Performance investigation](../projects/wizzard4s/performance-engineering.md). Split full build, incremental rebuild, isolated deployment, and launch so each can be measured and diagnosed separately.

The existing project inventory contains **1,248 C++ source files, 1,349 headers, 38 Visual Studio solutions, seven services, and 4,629 files** in the integrated development package. These figures describe the environment, not individual authorship.

## Role and evidence

Kamil directed the local work under WIZZARD Interactive, supervised AI-assisted implementation, integrated the components, and oversaw local testing and debugging. This is a documentation-only case study on third-party technology, not an official release or a claim to the original game, engine, code, or assets. This portfolio shows recorded gameplay and documentation, not the original code, builds or standalone game assets.

[Crash investigation](../projects/wizzard4s/crash-diagnostics.md) · [Engineering notes and verification](../projects/wizzard4s/README.md) · [GameDev portfolio](../recruitment/game-development.md)

**Working on something similar?** [Scoped debugging and native integration support](../services/game-development.md#additional-engineering-support) · [Contact](https://chm-interactive-showcase-kamil-cde9.vercel.app/contact)
