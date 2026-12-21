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

## Recorded incremental builds

| Evidence | 00.8.6 | 00.8.7 | 00.8.8 |
| --- | ---: | ---: | ---: |
| Script-reported duration | 47 min 17 s | 252.9992772 s | 122.6864001 s |
| Full MSBuild log elapsed | Not supplied for this comparison | 4 min 12.00 s | 2 min 1.94 s |
| Warnings / errors in full log | Not supplied for this comparison | 301 / 0 | 243 / 0 |
| Existing objects at entry | Not compared | 290 | 290 |
| Rewritten / not rewritten | Not compared | 9 / 281 | 10 / 280 |

Both newer runs report reuse of the dependency cache. Script time includes its own build workflow boundary; MSBuild log elapsed is a separate measurement. The newer script duration was 51.5% lower than 00.8.7; the historical 47-minute record is roughly 23.1:1 against 00.8.8. These are recorded elapsed times across different changes and cache conditions, not controlled compiler speed or evidence that all the warning reductions are fixes. Full rebuild, dependency preparation, incremental build, controlled test deployment and ordinary launch are separate steps. The documented legacy SafeSEH exception applies only to isolated local development; production promotion remains blocked with that configuration.

The owner-reported 00.8.8 launcher overhead was **619.27 ms**. This measures the launcher, not time to interactive login.

## Later local build and launch samples

See the [00.9.x build and launch samples](dx12-local-world.md#build-launch-and-diagnosis) for 79.03 seconds of incremental build time, 289 of 291 object files reused, and 309.79 ms of launcher overhead in the HF2 smoke run. These figures come from separate runs and do not measure total login time.

## Selected December build measurements

| Revision | Recorded elapsed | Interpretation |
| --- | ---: | --- |
| 00.9.6 | 45 min 36 s | Broad MSVC client build recorded in the development history. |
| 00.9.7 | 9 min 10 s | Separate later build, not a rerun of the same inputs. |
| 00.9.7 HF1 | 52.35 s | Incremental sample; reuse and changed inputs affect elapsed time. |
| 00.9.9 HF1 | 15.41 s | Narrow later sample, not the duration of a clean build or an estimate for another computer. |

I use these measurements to see how expensive an iteration actually was, not to advertise a compiler speedup. Input scope, dependency state, cache, and build boundaries differ across records. Launcher overhead in the Dec 17 observation was **285.35 ms**; it excludes login and world loading.

**FAST START and rollback.** Ordinary WorldPlay starts the previously built client without compiling, rehashing the full source tree, or waiting for test-only clicks. Resumable stages keep build/verification separate from launch. The developer updater validates the baseline and payload against a manifest before writing, records the installed state atomically, and preserves a rollback path. The December history includes PowerShell 5.1 acceptance-write recovery and JSON index validation fixes. These are local workflow mechanisms, not a released player updater or blanket package acceptance.

[Automated shutdown validation](runtime-verification.md#shutdown-recovery-and-remaining-validation) remains separate from build and deployment verification.

### Join the conversation

Discuss WIZZARD4S’s native DirectX 12 and development milestones in the [official WIZZARD Interactive Discord](https://discord.gg/K6xVHGqWfK).
