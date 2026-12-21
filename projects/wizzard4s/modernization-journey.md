# WIZZARD4S — Engine Modernization Journey

[Engineering notes](README.md) · [Technical case study](../../case-studies/wizzard4s.md)

## 01. Early Optimization — Historical Gameplay

[<img src="../../assets/evidence/wizzard4s/wizzard4s-early-optimization-before.webp" alt="Historical WIZZARD4S gameplay: third-person character, wooded terrain, minimap and skill hotbars" width="720">](https://youtu.be/N_75ZfVTP1o)

*Historical in-engine capture from an early optimization stage. Exact client revision unconfirmed.*

[Watch the Early Optimization Showcase — BEFORE](https://youtu.be/N_75ZfVTP1o)

Recorded on December 11, 2026. This is a 23.1-second historical local capture at 1600 × 896, about 30 capture frames per second. It already reflects some optimization work; the exact client revision is unknown. The capture rate is not the engine frame rate.

The local client is already in the rendered world when the clip opens. It shows third-person character and camera movement, terrain, trees and vegetation, nearby characters and objects, and the original MMORPG interface: health and mana, hotbars, minimap and a briefly opened world map. Visible stutter and uneven motion remain. The clip does not verify the full login-to-world sequence, multi-client play, combat or quest correctness, input latency, or production readiness.

## 02. Measured Direct3D 9 Optimization

The [recalculated 00.8.7 and 00.8.8 world benchmark](performance-engineering.md#recalculated-world-benchmark) uses separate owner-run captures. It keeps foreground-world rows with successful Present events and positive intervals, then divides the retained count by the summed interval time. Workload, camera, scene and settings were not controlled. These measurements were not taken from the December 11 video.

| Metric | Recorded comparison |
| --- | --- |
| Average CPU-side Present rate | 3.35 → 4.70 FPS |
| Mean billboard phase | 89.301 → 18.764 ms |
| Mean render phase | 294.413 → 211.272 ms |
| Scoped graphics-state skips | 43.07% in the newer trace; not across all graphics calls |

These are CPU-side timings, not GPU execution or hardware-displayed FPS. The newer run remained far below the 60 FPS target.

## 03. Native Build Modernization

The [build and dependency-restoration notes](build-infrastructure.md) separate full build, incremental rebuild, isolated deployment and launch. The [recorded incremental build comparison](build-infrastructure.md#recorded-incremental-builds) documents MSBuild time and object reuse. The [PDB crash investigation](crash-diagnostics.md) shows why the exact executable and matching symbols matter.

I direct the local R&D, debug and integrate the legacy stack, and review implementation changes. The underlying 4Story game, engine, code and assets are third-party work. The portfolio distributes no private build, source archive or standalone game assets.

## First playable DirectX 12 world

**00.9.6 HF2 — First playable DirectX 12 world.** I entered Iberia and moved my character offline on the developing native C++ client. WorldSmoke and WorldStability passed in this build. The later 00.9.7 visual changes have a separate verification record; full rendering parity, online play and production validation are not established. [Read the local gameplay, renderer, GPU memory and verification notes](dx12-local-world.md).

## December 9–17 engineering timeline

| Window | What I focused on | Evidence boundary |
| --- | --- | --- |
| Dec 9–12 | Get the C++ client and local services compiling again. Fix SDK and dependency mismatches, restore local authentication, and use matching symbols to diagnose native faults. | Earlier build, launch, local service and login-path evidence; not production authentication or online play. |
| Dec 11–14 | Identify the worst legacy frame phases, then bring up the native DX12 path from login and world activation to interactive Iberia. | D3D9 traces are separate from DX12. HF2 has recorded manual offline movement and version-scoped automated passes. |
| Dec 14–16 | Address cache pressure, terrain transitions and missing world visuals; extend the character, equipment, NPC, and HUD paths. | Reported implementation and scoped checks. NPC names were seen in owner review; original targeting and dialog interaction still need end-to-end proof. |
| Dec 16–17 | Recover the local DXGI environment, monitor the client independently of the test runner, and correct the test's shutdown path. | The health trace stayed responsive; later automated completion failed. The HF3.1 include correction is not a verified Windows build or runtime pass. |

## Development history by system

I grouped the December work log here rather than presenting it as a bug-closure score. The supplied inventory has **79 tabulated records** plus build measurements, monitoring evidence, and remaining work; its estimate of “about 90” includes overlapping problems, mechanisms and milestones. Not every entry represents a separate fix or independently replayed result.

| System | Work tracked in the December history |
| --- | --- |
| Build and dependencies | Source write-attribute recovery; modern Winsock declarations; loop scope compatibility; MSVC compile-error batch; networking, control, login and map modules; NuGet and D3DX restoration; local-only legacy linker compatibility; matching artifacts; dependency-aware OBJ reuse; earlier service deployment; HF3.1 declaration visibility. [Build notes](build-infrastructure.md) |
| Login, world entry and renderer | Local service bring-up, login procedure compatibility, native DX12 device and login UI, character preview, world/map activation, cancellation and frame completeness; DXGI environment checks and render counters/HRESULT reporting. Preview and other candidate paths are not blanket validation. [Native world](dx12-local-world.md) · [Services](server-architecture.md) |
| GPU memory and frame cost | Upload pressure, fence-safe lifetime, pinned terrain objects, adaptive geometry cache, 384 MiB ceiling and reported 112 MiB pressure target, admission rejections, separate soft and hard limits, index packing and memory profiling. Older D3D9 billboard scheduling, shadow batching and state caching belong in a separate evidence track. [GPU notes](gpu-resource-management.md) · [Performance](performance-engineering.md) |
| World rendering and streaming | Sky and far geometry restoration, map fog color, terrain blending, water path, lighting, frame initialization and terrain completeness; sector transitions, and coverage counters. These changes do not establish original visual parity. [World rendering](dx12-local-world.md#later-world-rendering-and-interaction-work) |
| Characters and interfaces | Character movement and camera, skeletal pose checks, equipment rendering, native HUD and gauge bindings, NPC data and nameplates, target portrait and click feedback, partially restored panels, and audio-loading work. NPC selection, original dialogs and old audio behavior require further validation. [Local gameplay](dx12-local-world.md) |
| Launcher and patch delivery | FAST START, launch/build separation, resumable stages, normal WorldPlay, argument validation, removal of mandatory diagnostic click in manual mode, atomic acceptance writes and recovery, JSON index validation, DXGI identity and transactional baseline/rollback. [Build and launch](build-infrastructure.md) |
| Verification and diagnostics | Build reports and IDs, matching EXE/PDB, symbolized access violation, bounded memory profiling, heartbeat and health monitor, streaming counters, WorldSmoke, WorldStability, WorldLifecycle, separate shutdown events, a 64-bit test clock and locked-log/cleanup recovery. The last three mechanisms are candidates until actual Windows execution confirms them. [Runtime verification](runtime-verification.md) · [Crash diagnosis](crash-diagnostics.md) |

Remaining work includes end-to-end NPC targeting and dialogs, quests, combat and inventory progression, persistence, original asset compatibility, visual parity, stable runtime acceptance, and multiplayer. The intended player-facing updater is planned; it is not the local developer patch tool already documented.

### Join the conversation

I share WIZZARD4S gameplay footage and technical updates in the [official WIZZARD Interactive Discord](https://discord.gg/K6xVHGqWfK); join to discuss the work in progress.
