# FORSAKEN: visibility, batching and measured performance

[Project index](README.md) · [World architecture](world-architecture.md) · [Verification limits](verification-and-roadmap.md)

## B.6 rendering and scene cost

B.6 groups repeated wall sections into local MultiMesh instances while preserving geometry, materials and physical collision. It also sectors distant landscape, applies selected LOD and visibility budgets, and adjusts vegetation, particle and shadow costs. In the analyzed wall sections, render nodes fell from 306 to 108 (64.7%). The project audit describes 51 optimized wall sections, 18 local MultiMesh groups, 82 redundant landscape instances removed and 48 distant sectors. The node figure applies only to the measured wall family, not city draw calls or overall frame time.

## Owner-run B.6 benchmark

RTX 4050 Laptop GPU, Compatibility/OpenGL, 1280 × 720, quality preset 1; reported 60-second run, 7,919 frames.

| Metric | B.6 |
| --- | ---: |
| Average FPS | 131.98 |
| 1% low FPS | 43.85 |
| Mean frame time | 7.58 ms |
| P95 / P99 frame time | 11.75 / 17.16 ms |
| Mean sampled draw calls | 1,821.7 |

These are owner-run measurements reported in the supplied technical audit. The raw FORSAKEN frame CSV was not supplied, and the portfolio update did not recalculate frame statistics. There is no controlled earlier comparison. This result predates the production NPC population and does not apply to C.1, C.1.1, 1080p or Forward+. Compatibility/OpenGL is the documented owner-tested default; Forward+/Vulkan remains experimental, not custom Vulkan development.

## Measurement design

The tooling provides a five-second quick check and a 60-second benchmark with warm-up, frame-time percentiles, draw-call sampling, adapter and renderer metadata, and selected memory and managed-runtime counters. The synthetic population check exercises animation at 0–100 characters, not 100 autonomous, navigation-enabled production NPCs.

## Forward+, CPU and GPU budgets

I use MultiMesh for repeated vegetation, shared materials, visibility ranges, bounded shadow casters, shorter shadow ranges, and lower shader sample counts. Texture/material lookup and runtime asset caches aim to reduce repeated CPU-side work. Forward+ adds lighting features but does not make them free: TAA, SSAO, SSIL, probes, weather and VoxelGI need separate review on representative scenes. Selective GI generation primarily reduces developer update time, not measured in-game frame time. [Graphics and regional lighting](dynamic-world-systems.md) · [Bake reuse](pipeline-4.md).

The December history includes FPS and low-percentile readings from different recordings and conditions. I don't average them together or claim a build-to-build speedup. Stable 60 FPS at 1080p on the RTX 4050 Laptop GPU remains a target, not achieved evidence.

### Join the conversation

Follow FORSAKEN’s combat, equipment and world updates, or share feedback on the [official WIZZARD Interactive Discord](https://discord.gg/K6xVHGqWfK).
