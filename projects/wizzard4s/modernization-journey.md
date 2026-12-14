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

Kamil directed the local R&D, debugged and integrated the legacy stack, and reviewed AI-assisted implementation. The underlying 4Story game, engine, code and assets are third-party work. The portfolio distributes no private build, source archive or standalone game assets.

## First playable DirectX 12 world

**00.9.6 HF2 — First playable DirectX 12 world.** Kamil entered Iberia and manually controlled the character offline on the developing native C++ client. WorldSmoke and WorldStability passed in this build. The 00.9.7 visual fixes are pending owner runtime review; full rendering parity, online play and production validation are not established. [Read the local gameplay, renderer, GPU memory and verification notes](dx12-local-world.md).
