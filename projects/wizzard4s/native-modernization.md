# Rebuilding the native Windows client

[Engineering notes](README.md) · [Case study](../../case-studies/wizzard4s.md)

## Migration to MSVC v143

The client moved to Visual Studio 2022 Build Tools and MSVC v143. That meant updating old project definitions, resolving C++ type and declaration mismatches, and getting Win32, MFC, ATL, STL, Windows SDK, D3DX, and zlib dependencies to build and link together. Binary interface and calling-convention compatibility mattered because parts of the client still depended on older static libraries.

Stage 00.8.5 reports a matching executable and PDB from the build and a successful launch on Windows 11. That pair also makes it possible to connect a native failure to the correct build’s source. Legacy library and Windows safety compatibility still limit this client to isolated local testing; the subsequent 00.8.5.1 server update enabled owner-recorded local world entry with the rebuilt client.

## Direct3D 9 device lifecycle

The renderer work focuses on maintaining a valid device and resources through window transitions and device resets. The report records changes around renderer and device handling, frame limits, the network queue, and audio thread priorities. The wider work concerns lost-device handling, Alt+Tab recovery, texture and resource lifetimes, and reducing unnecessary background work.

The renderer remains **Direct3D 9**. Broader graphics stability, resource streaming, and memory work are ongoing. There was no Direct3D 11/12 migration, repeatable GPU profile or measured frame-time improvement. See the [00.8.6 performance investigation](performance-engineering.md) for what the reviewed update actually instruments.

## 00.8.8 local evidence

The supplied evidence records another MSVC v143/Win32 build with matching artifacts, a controlled client validation/deployment step, and an owner-observed Iberia session. Ordinary launch is separate from build, dependency preparation and deployment. [Measured build and launch boundaries](build-infrastructure.md#recorded-incremental-builds) · [Render-state and billboard investigations](performance-engineering.md).

## Native DirectX 12 milestone

I carried the build and crash-diagnosis practices from the legacy renderer into the native DX12 work. The [first playable offline Iberia run](dx12-local-world.md#offline-milestone) is the evidence for local controller input and rendering in that build. It is not proof of full migration, parity or multiplayer. See [December engineering history](modernization-journey.md#december-917-engineering-timeline) for what changed after it.

### Join the conversation

Follow WIZZARD4S’s offline Iberia progress and engineering notes in the [official WIZZARD Interactive Discord](https://discord.gg/K6xVHGqWfK).
