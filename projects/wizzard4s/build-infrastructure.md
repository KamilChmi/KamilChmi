# Build, deployment, and launch engineering

[Engineering notes](README.md) · [Case study](../../case-studies/wizzard4s.md)

A rebuilt legacy client is easier to diagnose if someone can identify the binary that actually ran, recover the matching symbols, and return to the last usable installation. WIZZARD4S keeps four operations distinct:

| Operation | Engineering decision |
| --- | --- |
| **Full build** | Detect MSVC and the Windows SDK, restore dependencies, verify signed NuGet packages, then build with MSBuild and report the resulting executable and PDB together. |
| **Incremental rebuild** | Keep a persistent workspace and reuse valid objects and libraries when dependency changes permit it. |
| **Test deployment** | Verify package integrity with SHA-256 manifests, preserve the original installation, and retain a way back. Local health monitoring and a stop mechanism support isolated runs. |
| **Ordinary launch** | Start a previously built and checked executable without forcing compilation or a scan of the full source tree on every launch. |

**Documented measurement:** The Stage 00.8.5 full native build took **37 min 12 s** and reported **290 objects**. This is the time for one full build, not a benchmark improvement. A subsequent 00.8.6 local build log recorded 47 min 17 s, 250 objects written and 40 not rewritten. Those counts establish partial reuse in that run, not the reason each object rebuilt or a speedup. It was not a controlled comparison with the earlier build. Incremental dependency coverage and time to interactive still need separate measurements. Build outputs, logs, credentials, and deployment settings remain private.
