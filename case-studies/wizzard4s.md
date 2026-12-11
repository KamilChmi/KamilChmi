# WIZZARD4S: Rebuilding a legacy MMORPG client

**Native C++ / Win32 · Direct3D 9 · SQL Server · Local R&D · Stage 00.8.5**

Restore a seven-service MMORPG stack, then rebuild its native Windows client without losing the ability to diagnose failures across graphics, networking, and the database. Stage 00.8.5 documents a native Windows 11 build and launch using MSVC v143. An **earlier** client completed the local login-to-world path; world entry with the modernized client is still open.

[Debugging and technical integration services](../services/game-development.md#additional-engineering-support)

## From access violation to root cause

The Windows client was exiting with a native access violation. The investigation matched the failing executable to its PDB, resolved the failure to the message-dialog lifecycle, and traced it to a close path that tried to remove an entry from an empty stack. A guard was added to both affected client variants. The diagnosis and change are documented; an independent regression rerun is still missing.

## What changed

- **Native build:** Moved the client to Visual Studio 2022 Build Tools and MSVC v143, resolving compiler, linker, and legacy dependency issues. The build produced a matching executable and symbol file.
- **Service and database recovery:** Restored the local services, verified database backup and restore, and resolved legacy ODBC and collation issues. The logging repair restored a missing daily destination and granted the writer only the insert permission it needed.
- **Graphics and development tooling:** Worked on Direct3D 9 device handling and frame limits. Split full build, incremental rebuild, isolated deployment, and launch so each can be measured and diagnosed separately.

The existing project inventory contains **1,248 C++ source files, 1,349 headers, 38 Visual Studio solutions, seven services, and 4,629 files** in the integrated development package. These figures describe the environment, not individual authorship.

## Role and evidence

Kamil directed the local work under WIZZARD Interactive, supervised AI-assisted implementation, integrated the components, and oversaw local testing and debugging. This is a documentation-only case study on third-party technology, not an official release or a claim to the original game, engine, code, or assets. No original implementation or artifacts are distributed.

[Crash investigation](../projects/wizzard4s/crash-diagnostics.md) · [Engineering notes and verification](../projects/wizzard4s/README.md) · [GameDev portfolio](../recruitment/game-development.md)

**Working on something similar?** [Scoped debugging and native integration support](../services/game-development.md#additional-engineering-support) · [Contact](https://chm-interactive-showcase-kamil-cde9.vercel.app/contact)
