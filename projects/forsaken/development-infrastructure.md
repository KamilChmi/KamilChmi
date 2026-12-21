# FORSAKEN: development infrastructure

Avoid paying the build/import cost when the inputs have not changed. When they do change, prove the update matches the intended build and keep a way back. FORSAKEN uses separate startup and patch paths to solve those two problems.

## FAST START: prepare only when needed

The startup tooling records a successful preparation and checks C# sources, assets, engine identity, managed assemblies and the import cache before reusing it. When one of those facts changes, the affected preparation is invalidated and compilation or import runs if needed. Timing reports separate preparation from launching the game, so a slow import is not mistaken for slow gameplay startup. No measured improvement across machines is claimed.

## Incremental Patch Pipeline 2.0

A PowerShell workflow applies a versioned update against a manifest of roughly 1,300 development files in the documented baseline. It treats an update as a candidate to validate and recover from, rather than a folder of files to copy over a working game. The inventory includes source, assets and development files.

1. Check the installed baseline version and hashes before changing anything.
2. Stage additions, replacements and removals against the target inventory.
3. Check SHA-256 integrity and make a transactional backup.
4. Apply the staged update and run mandatory checks.
5. Roll back on mandatory verification failure; retain diagnostics to explain the failed step.

Dry-run, status and snapshots support review and recovery. A target manifest validates file integrity and membership, not whether a render, interaction or complete playthrough works. Static inventory, automated probes and native acceptance remain separate.

## Profiling and developer tooling

Quality budgets and shared meshes, materials and textures are design choices. The city profiling mode collects frame times, 1% lows, draw calls, rendering counts, physics and processing times, and initialization timing. The available metrics do not establish benchmark values, universal improvement or a fixed FPS.

Dedicated review modes isolate characters, animations, combat input, cinematics, effects, city/door access, world travel and cleanup. Automated gameplay-rule tests and engine probes complement, rather than replace, ordinary input, graphical and stability checks. The [verification ledger](verification-and-roadmap.md) distinguishes test availability from executed results.

[Technical overview](README.md)

## FAST START measurement and rollout boundary

In the owner’s B.6 run, launcher preparation took **1.622 s**, with a cache hit and compilation and import skipped. This is launcher preparation only, not click-to-interactive gameplay.

The supplied audit reports that C.1.1 is a **32.75 MiB** patch with **109 operations**: 60 added, 49 replaced, no removal, and **3,269** target manifest entries. The exact C.1 HF1 base was reconstructed in that audit. Preflight, SHA-256 manifests, staged application, journals, backups and recovery are distinct checks rather than one guarantee of recoverability.

The owner install encountered a Windows file-replacement error. Rollback ended in `RollbackFailed` and the updater reported an unfinished transaction. At the audit cutoff there was no confirmed recovery, installed-file integrity, C.1.1 compilation or runtime acceptance. A matching baseline manifest did not establish the health of the partially updated installation.

## Pipeline 3.0: fast updates with a recoverable baseline

The reported PowerShell 5.1 workflow separates version validation, patch staging, incremental C# compilation, Godot imports, and launch. InventoryStamps accelerate unchanged-file checks and trigger hashing when timestamps change; manifests and SHA-256 establish file identity. Binary differences reduce large GLB transfers. Import progress and installation diagnostics distinguish active work from failure. Transaction records, automatic backups, staged validation, protected player saves, exact-version restoration and three-way conflict handling aim to preserve local changes and recover an eligible baseline. The later C.1.5 failure was reported to roll back successfully, separate from the C.1.1 rollback failure above. The latest installed manifest remains unconfirmed.

## Pipeline 4.0: persistent and transactional

[The dedicated PIPELINE 4.0 case study](pipeline-4.md) explains how I partition patch generation, fail-fast SHA-256 and path validation, persistent import/build/GI caches, FAST DEV, transactional backup and rollback. The historical restoration of C.1.4 and the current HF2 preflight recovery are separate events; the latter still requires a genuine installation run.

### Join the conversation

See where I take FORSAKEN next, and discuss what you’d like to see in the [official WIZZARD Interactive Discord](https://discord.gg/K6xVHGqWfK).
