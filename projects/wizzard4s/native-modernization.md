# Native Windows client and Direct3D 9

[Engineering notes](README.md) · [Case study](../../case-studies/wizzard4s.md)

## Bringing the client onto a current toolchain

The migration addressed old Visual Studio project definitions and moved native compilation to Visual Studio 2022 Build Tools and MSVC v143. The work spanned Win32, MFC, ATL, STL, Windows SDK integration, DirectX and D3DX dependencies, and zlib. Reported issues included type and declaration mismatches, missing dependencies, unresolved linker symbols, static library integration, and compatibility with older binary interfaces and calling conventions.

A practical outcome was a documented build producing an executable and PDB debugging symbols on the same baseline. The report records native Windows 11 launch. Legacy library and Windows safety compatibility constraints keep the client suitable for isolated local testing only. An executable launch is not a successful authenticated world join or a production-readiness judgment.

## Working within the existing renderer

The renderer remains **Direct3D 9**. The project report records changes around renderer and device handling, frame limits, the network queue, and audio thread priorities. The broader engineering work includes device creation, lost-device handling and resets, window and Alt+Tab recovery, texture and renderer resource lifetimes, background processing, busy waiting, and thread synchronization.

A priority is keeping resources valid across window and device changes while avoiding unnecessary work in the background. Broader graphics stability, resource streaming, and memory optimization are ongoing. No Direct3D 11/12 migration, repeatable GPU profile, or measured frame-time improvement is claimed.
