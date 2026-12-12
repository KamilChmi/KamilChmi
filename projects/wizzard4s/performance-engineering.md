# Investigating frame pacing in a legacy Direct3D 9 client

[Engineering notes](README.md) · [Case study](../../case-studies/wizzard4s.md)

The rebuilt client entered Iberia after the 00.8.5.1 server update. Kamil’s recording shows terrain, vegetation, characters and UI rendering, alongside visible stutter. The video stream’s frame rate is not the engine’s frame rate, and the recording cannot identify a GPU, driver or CPU bottleneck by itself.

| Inspected 00.8.6 source | Why it matters |
| --- | --- |
| Frame deadlines use actual start and finish time; an overrun does not automatically add another full frame wait. | Corrects an avoidable scheduling delay without changing simulation cadence. |
| Scene and billboard failures stop the invalid render path, use a fallback where possible, and defer recovery outside the active scene. | Keeps frame pacing work separate from resource-lifetime and device-reset problems. |
| CPU phase timings cover input, rendering, resource setup and waits; a bounded queue moves reporting off the frame loop. | Lets developers separate types of delay without synchronous per-frame writes. CPU-side Present measurements and adapter metadata are not GPU execution timings. |
| Startup timings and an offline frame-interval summary report tail latency and stall counts. | Supports a measured comparison on the same machine and scene once the candidate can run reliably. |

The later local build succeeded and an isolated client candidate was prepared. The reviewed promotion ran into a logging-service readiness issue. No accepted 00.8.6 world entry, measured FPS gain, validated GPU bottleneck, startup target or stability improvement is claimed. This is local R&D on an existing MMORPG and engine, not a graphics API migration or official release.
