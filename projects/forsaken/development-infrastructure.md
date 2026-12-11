# FORSAKEN: development infrastructure

## FAST START: prepare only when needed

The startup tooling records a successful preparation and reuses it when C# sources, assets, engine identity, managed assemblies and the import cache still match. Changes invalidate the relevant preparation, so compilation and import run conditionally. Startup timing reports help distinguish preparation from launching the game. The design reduces avoidable work; it does not establish a measured startup improvement on every machine.

## Incremental Patch Pipeline 2.0

A private PowerShell workflow handles versioned updates against a manifest of roughly 1,300 development files in the documented baseline. That count includes source, assets and development files, not personal lines of code.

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
