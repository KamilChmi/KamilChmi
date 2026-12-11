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
