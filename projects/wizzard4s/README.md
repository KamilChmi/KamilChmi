# WIZZARD4S engineering notes

**00.9.6 HF2 — First playable DirectX 12 world.** I entered Iberia and moved my character offline on the developing native C++ client. WorldSmoke and WorldStability passed in this build. The later 00.9.7 visual changes have a separate verification record; full rendering parity, online play and production validation are not established. [DX12 local world](dx12-local-world.md).

**00.8.8 evidence:** Local integration and recorded world entry are distinct from the rendering outcome. Independently recalculated owner-run results show **3.35 → 4.70 CPU-side Present FPS**; this is still far below 60 FPS. Compare the [render timings](performance-engineering.md#recalculated-world-benchmark) and [incremental build evidence](build-infrastructure.md#recorded-incremental-builds).

[Return to case study](../../case-studies/wizzard4s.md) · [Modernization journey and historical gameplay](modernization-journey.md)

I work on WIZZARD4S as a local R&D project: recover the legacy C++ build and services, bring up the native DX12 renderer, then test what the player can actually do offline. I keep building, launching, local login, world activation, and interactive play as separate checkpoints.

| Engineering thread | What it shows |
| --- | --- |
| [Crash investigation](crash-diagnostics.md) | Used the matching PDB to turn an access violation into a concrete lifecycle fix. |
| [Native client and renderer](native-modernization.md) | Rebuilt and launched the native client with MSVC v143; worked on the existing Direct3D 9 renderer. |
| [Server and database recovery](server-architecture.md) | Restored the seven-service local environment and isolated a SQL logging failure. |
| [GPU resource management](gpu-resource-management.md) | Upload pages, fences, cache pressure, index packing, and measurable next checks. |
| [Automated runtime verification](runtime-verification.md) | Separates manual play, health monitoring, test completion, and next acceptance gates. |
| [Build and launch engineering](build-infrastructure.md) | Separated dependency restoration, builds, isolated deployment, and normal startup. |

## Verification

The December 17 health record reports 899.67 seconds of responsiveness with zero unsafe samples. It is not a pass for the automated stability run. [Compare the evidence](runtime-verification.md#december-17-health-observation).

| Milestone | What is documented |
| --- | --- |
| Native build and launch | Stage 00.8.5 report: rebuilt executable launched on Windows 11; matching PDB generated. |
| Login to world | Earlier client first; then owner-recorded local Iberia entry on the rebuilt client after 00.8.5.1. No final 00.8.6 world-entry or multi-client acceptance. |
| Crash correction | Root cause, reported guard, and affected variants. Independent regression replay is outstanding. |
| [Performance investigation](performance-engineering.md) | Source-inspected timing instruments and error handling; owner build log verified. No measured gain was established for 00.8.6. Separate 00.8.7/00.8.8 owner runs show a scoped increase in CPU-side Present rate, not controlled workload equivalence or a stability certification. |

No new runtime or performance tests were run for this portfolio revision. The underlying third-party game and code are not distributed. These pages are original summaries of my project direction, integration, and local R&D, including where I used AI-assisted implementation.
