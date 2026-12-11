# Build, deployment, and launch engineering

[Engineering notes](README.md) · [Case study](../../case-studies/wizzard4s.md)

The build workflow addresses three distinct operations. A fast launcher does not imply a fast compiler, and neither proves that the client reaches the game world.

| Operation | Reported design | Evidence and limit |
| --- | --- | --- |
| Full native build | Detect MSVC and the Windows SDK, restore dependencies, verify signed NuGet packages, run MSBuild, and produce a report and matching executable/symbols. | Stage 00.8.5 full build: **37 min 12 s**, with **290 objects** reported. This is one documented measurement, not an improvement claim. |
| Incremental rebuild | Use a persistent workspace and reuse valid objects and libraries when dependencies allow. | The infrastructure is documented. Comparative timings, dependency-invalidation coverage, and gains have not been independently measured. |
| Isolated test deployment | Track package integrity with SHA-256 manifests, preserve the original installation, and retain a rollback path. Local health monitoring and a stop mechanism support test operation. | Documented local tooling, not a release or production deployment claim. |
| Ordinary launch | Start a previously built and checked executable without rebuilding or rescanning the entire source tree. | The FAST START path is documented. Time-to-interactive targets and performance gains are not verified. |

Build output, credentials, operational configuration, and logs remain private. The purpose of the write-up is to show where repeatability and diagnostics belong in the workflow, not to distribute the client.
