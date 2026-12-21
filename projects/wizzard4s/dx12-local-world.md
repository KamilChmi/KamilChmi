# WIZZARD4S — First playable DirectX 12 world

[Engineering notes](README.md) · [Modernization journey](modernization-journey.md) · [Technical case study](../../case-studies/wizzard4s.md)


![Character moving toward a timber building in Iberia in the 00.9.6 HF2 client](../../assets/evidence/wizzard4s/wizzard4s-iberia-hf2.webp)

*A frame from my local offline HF2 recording. The HUD is not final.*

## Offline milestone

On December 14, 2026, I entered Iberia and moved my character offline on the developing C++/DirectX 12 client, 00.9.6 HF2. The same build recorded WorldSmoke PASS (19.301 seconds), and WorldStability PASS (621.307 seconds). My recorded session still had an incomplete sky and horizon, harsh terrain transitions, and empty HUD states. The 00.9.7 implementation candidate addresses those issues with restored sky and fog data, terrain material blending, and HUD initialization; it is pending owner runtime review. Complete visual parity, stable 60 FPS, online play, multiplayer, skills, quests, and production acceptance are not established.

## From login to what appears on screen

The native renderer uses a Direct3D 12 device, DXGI, GPU command queues and fences, HLSL shaders, DDS textures and instanced geometry. Its implemented scope includes terrain, world objects, materials, player camera, basic game UI, and skeletal character and equipment rendering. Profiling and DRED diagnostics aid fault investigation. An earlier diagnostic sample recorded 4,564 successful Present operations and zero Direct3D 9 device creations; that is neither FPS nor proof that every legacy path was removed.

Earlier local client and service records describe the login and character-selection flow, including server and channel lists. I keep those observations separate from the native DX12 offline footage and from the seven later server builds. The earlier reports record 20 session-related and 297 incomplete-packet checks passing; they do not establish working online authentication or multiplayer in the current build. [Server build and inactive integration evidence](README.md#verification).

The offline path activates map data, loads terrain sectors and streams cells and world objects before initializing the local character and camera. BSP ownership, world coverage and asset parity remain in development. One diagnostic trace recorded 361 map cells, 972 world objects, 13,019 instances, and 22 material operations. These are trace counters, not a complete census or engine limits.

## Skeletal rendering and GPU uploads

The character path renders a 132-bone skeleton and seven out of seven tested equipment elements. HF2 checks full bone palettes and separates skeletal pose changes from global translation and rotation. An earlier sample recorded 244 Present operations, 243 complete gameplay frames, 2,430 character render operations, 486 equipment render operations, 191 idle frames, 52 movement frames, 52 position changes, and zero rendering skips. These counters do not establish frame rate.

A shared 16 MiB buffer was replaced with demand-allocated 2 MiB pages under a 128 MiB dynamic limit. Fence-completed pages can be reclaimed and reused; resource uploads are separate from drawing data, and bone palettes can be reused. One earlier sample reported 1,094 upload-related skips out of 1,190 total; a later sample had zero. Workloads were not controlled and the later result is not a guarantee. The 128 MiB is a limit, not a permanent reservation.

## Build, launch, and diagnosis

A later incremental build recorded 79.03 seconds and reused 289 of 291 object files (99.3%), against 122.69 seconds in an earlier run with different changes or cache conditions. Launcher overhead in the HF2 smoke run was 309.79 ms versus 619.27 ms in an earlier report. Neither measures time to interactive login. FAST START launches an existing verified build without recompiling. A player-facing automatic launcher is planned, not shipped. Workspace cleanup reportedly reclaimed 61.78 GB; that is developer storage, not a runtime optimization.

Resumable checks and bounded runtime CSV/evidence capture separate build, installation, launch, automated checks, and owner validation. Native diagnostics pair build IDs, exception codes and relative addresses with matching PDBs. An earlier renderer access violation was localized to an object render routine; animated-texture pointer handling was investigated, not established here as a final fix. The historical Direct3D 9 comparison remains separate, with 89.301 to 18.764 ms measured for billboards and 4.70 CPU-side Present FPS in the later trace.

This is local R&D on third-party technology. No proprietary source, binaries, assets, raw logs, or signing material are distributed.

## Later world rendering and interaction work

After the first offline run, I focused on the parts that made Iberia look unfinished: missing sky and far geometry, abrupt terrain transitions, fog and lighting, water, and incomplete first frames. The 00.9.7–00.9.8 reports describe a sky/fog restoration pass, terrain material blending, better frame initialization, water in DX12 and NPC name rendering. The first HF2 recording predates these fixes and is not their acceptance evidence.

The HUD work includes a reported **22 gauge bindings** in an earlier diagnostic pass. NPC population and names were shown in a later local review; targeting, target portraits and click feedback were implementation work, not confirmation of a complete selection-to-dialog flow. The owner review did not establish working original dialog. Audio restoration needs separate tests. World streaming has scoped sector-transition evidence, not coverage of every zone or asset.

[GPU resource decisions](gpu-resource-management.md) · [Runtime evidence by build](runtime-verification.md)

### Join the conversation

Follow WIZZARD4S’s offline Iberia progress and engineering notes in the [official WIZZARD Interactive Discord](https://discord.gg/K6xVHGqWfK).
