# Investigating frame pacing in a legacy Direct3D 9 client

[Engineering notes](README.md) · [Case study](../../case-studies/wizzard4s.md)

The rebuilt client entered Iberia after the 00.8.5.1 server update. My recording shows terrain, vegetation, characters and UI rendering, alongside visible stutter. The video stream’s frame rate is not the engine’s frame rate, and the recording cannot identify a GPU, driver or CPU bottleneck by itself.

The [December 11 historical recording](modernization-journey.md#01-early-optimization--historical-gameplay) is a separate visual reference with an unconfirmed revision. None of the measurements below are derived from that clip.

| Inspected 00.8.6 source | Why it matters |
| --- | --- |
| Frame deadlines use actual start and finish time; an overrun does not automatically add another full frame wait. | Corrects an avoidable scheduling delay without changing simulation cadence. |
| Scene and billboard failures stop the invalid render path, use a fallback where possible, and defer recovery outside the active scene. | Keeps frame pacing work separate from resource-lifetime and device-reset problems. |
| CPU phase timings cover input, rendering, resource setup and waits; a bounded queue moves reporting off the frame loop. | Lets developers separate types of delay without synchronous per-frame writes. CPU-side Present measurements and adapter metadata are not GPU execution timings. |
| Startup timings and an offline frame-interval summary report tail latency and stall counts. | Supports a measured comparison on the same machine and scene once the candidate can run reliably. |

The later local build succeeded and an isolated client candidate was prepared. The reviewed promotion ran into a logging-service readiness issue. For 00.8.6, the evidence does not establish accepted world entry, measured FPS gains, a GPU bottleneck, the startup target or improved stability. See the later 00.8.7 and 00.8.8 comparison below. This is local R&D on an existing MMORPG and engine, not a graphics API migration or official release.

## Recalculated world benchmark

The supplied owner CSV sessions were matched to their benchmark references and restricted to foreground-world rows with successful Present and a positive interval. Present FPS = count / summed interval seconds. P95/P99 use nearest rank; the 1% low is the reciprocal of the mean of the slowest ceiling(1% × N) intervals. Values below were recalculated from the original CSV, not from recording FPS. Both archives passed integrity checks (18/18 and 12/12 indexed SHA-256 files). No archive or raw data is published.

| Metric | 00.8.7 | 00.8.8 |
| --- | ---: | ---: |
| World intervals | 116 | 164 |
| Summed duration | 34.630 s | 34.894 s |
| Average Present FPS | 3.35 | 4.70 |
| 1% low FPS | 1.99 | 2.35 |
| P95 / P99 interval | 471.218 / 493.906 ms | 333.668 / 388.744 ms |
| Maximum interval | 511.535 ms | 461.867 ms |
| Intervals over 250 ms | 75 | 34 |
| Mean render phase | 294.413 ms | 211.272 ms |
| Mean world-object phase | 192.024 ms | 182.280 ms |
| Mean billboard phase | 89.301 ms | 18.764 ms |
| Mean Present phase | 1.399 ms | 1.198 ms |

Average Present FPS increased 40.3% across these captures; the mean billboard phase fell 79.0% and mean render phase fell 28.2%. Phases are inclusive and can overlap. All 164 intervals in the newer capture still exceeded 100 ms. These are CPU-side intervals between successful Present events, not hardware-displayed FPS or GPU execution timing. Scene, camera, settings and workload equivalence were not controlled. World-object submission remains the largest measured phase of interest, not a proven single cause. No GPU execution time is available.

## Implemented graphics paths and their limits

- **Billboard refresh:** Schedule by age of the last successful capture; prioritize initial valid capture, then defer stale textures with bounded admission and no redundant catch-up. Keep prior valid textures and fall back to geometry before the first capture. Eight attempts per frame and a soft 4 ms scheduling target do not bound driver call duration. Visual equivalence remains unaccepted.
- **Shadow submission:** Group repeated tiles into bounded triangle-list batches of up to 64 tiles, preserving winding, geometry, UV and ordering. The supplied data does not isolate a shadow-specific speedup.
- **Object-local graphics state:** Cache only successful calls, check texture bindings and invalidate around nested passes without reordering transparent work. The newer trace records **882,354 skipped / 2,048,671 scoped requests = 43.07%**; 1,166,317 scoped calls reached submission, with zero recorded failures in that scope. This is not a reduction in all Direct3D calls.
- **Vertex processing:** Check capabilities, packed matrix indices, weights and bindings; retain a software fallback. Experimental hardware skinning is optional and disabled by default; the available counters do not establish that it was active or accepted.
- **Resource diagnostics:** Check allocations, texture/buffer creation and Lock/Unlock; clean up failures while preserving pending upload data when applicable. The profiler uses bounded asynchronous logging, heartbeat and scoped counters. These changes do not constitute a streaming rewrite or a GPU diagnosis.

## DirectX 12 evidence is a separate track

I don't use the legacy Direct3D 9 comparison to claim a DX12 speedup. The later GPU work was about seeing and reducing allocation, upload and lifetime problems, not claiming a single frame-rate number. Read the [GPU resource notes](gpu-resource-management.md) for admission pressure and page reuse. The [December 17 health observation](runtime-verification.md#december-17-health-observation) logged 12,439 successful Present returns during about 15 minutes; this is an event count from a monitored run, not GPU timing or stable FPS.

### Join the conversation

Discuss WIZZARD4S’s native DirectX 12 and development milestones in the [official WIZZARD Interactive Discord](https://discord.gg/K6xVHGqWfK).
