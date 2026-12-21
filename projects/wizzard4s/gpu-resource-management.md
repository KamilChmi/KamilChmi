# WIZZARD4S: GPU resources, geometry, and lifetime

[Engineering index](README.md) · [Local world](dx12-local-world.md) · [Runtime verification](runtime-verification.md)

I started looking at residency and upload lifetime separately after a frame could still present while important draw work was skipped. A return from Present isn't a guarantee that every resource was uploaded or every object made it into the frame.

| Area | Reported implementation | Evidence and limits |
| --- | --- | --- |
| Upload pressure | Replace a shared 16 MiB buffer with demand-allocated 2 MiB pages under a 128 MiB dynamic limit. Track fence completion before reusing pages, and separate uploads from draw data. | One earlier run recorded 1,094 upload-related skips out of 1,190 total; a later sample recorded zero. The workloads were not controlled. The cap is not a permanent reservation. |
| Geometry residency | Introduce an adaptive cache and separate the soft trim target from the hard admission ceiling. Track pinned terrain resources and don't reclaim resources still in GPU use. | The development history reports an effective budget dropping from 384 to 112 MiB, 1,406 pinned resources, and 422 allocation rejections in the pressure trace. These are diagnostic counts, not a measurement of the fix. |
| Index data | Pack index buffers where supported instead of paying the wider representation cost for every eligible mesh. | Reported implementation; no general memory or frame-time improvement has been measured here. |
| Character drawing | Reuse eligible bone palettes and keep skinning, equipment, and upload counters separate. | HF2 notes cover palette completeness and sampled changes in local bone pose, distinct from character translation. This is not animation parity for every model. |
| Instrumentation | Add allocation, cache and draw counters, HRESULTs, and a reported 68-field profiler schema. Inspect memory pressure alongside frame completeness and sector transitions. | Counters describe the sampled workload. They don't prove leak-free behavior, hardware-displayed FPS, or equivalent results across GPUs. |

The useful next test is a repeated route with the same build, graphics settings, camera, traversal, and hardware, comparing first-frame cost and steady-state admission, upload failures, cache behavior, frame completeness, and frame-time distributions. That is a validation plan, not a completed benchmark.

[Legacy Direct3D 9 measurements](performance-engineering.md#recalculated-world-benchmark) are separate from these native DX12 resource changes.

### Join the conversation

Discuss WIZZARD4S’s native DirectX 12 and development milestones in the [official WIZZARD Interactive Discord](https://discord.gg/K6xVHGqWfK).
