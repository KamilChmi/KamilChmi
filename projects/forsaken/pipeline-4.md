# PIPELINE 4.0: updating FORSAKEN without replacing the whole game

[FORSAKEN case study](../../case-studies/forsaken.md) · [Earlier pipeline work](development-infrastructure.md) · [Verification ledger](verification-and-roadmap.md)

Every large update made me rebuild or reimport things that hadn't changed. Worse, an installer failure could leave me unsure which version was actually on disk. I wanted smaller deliveries, a clear answer about which phase had failed, and a way to restore the previous build.

## How I split the update

| Phase | Decision | What it establishes |
| --- | --- | --- |
| Generate the patch | Compare exact baseline and target manifests; package the authored delta instead of copying the whole project. Keep the target inventory distinct from the number of operations in the patch. | The proposed change set, not runtime acceptance. |
| Fail fast | Check the version and SHA-256 hashes, archive integrity, dependency references and normalized relative paths before writes. Reject conflicting baselines, invalid paths and no-op replacements instead of applying them optimistically. | The inputs match the update contract. An installer that stops here hasn't validated or installed the update. |
| Reuse valid work | Keep a persistent workspace for Godot imports, C# compilation, and generated lighting. Reuse an output only when its input and environment fingerprints match. Rebuild invalid inputs instead of trusting timestamps alone. | A cache hit for that step, not a graphics or gameplay pass. |
| Validate the change | FAST DEV focuses on baseline and payload checks, import and C# build. Selectively generate VoxelGI for affected regions, and time the expensive phases independently. Full release regression has a separate gate. | A focused development check, not a full release certification. |
| Apply transactionally | Stage and back up the affected files, track phase boundaries, and verify the resulting inventory before accepting it. Roll back on a failed mandatory gate; retain diagnostics and backup state for interrupted updates. | A verified install or verified restoration needs its own report, not just a successful archive check. |

## Where recovery mattered

- **One confirmed recovery in the local record:** after a failed C.1.5 update, rollback reportedly restored the exact **4,164-file C.1.4 baseline**. That's evidence for that recovery, not proof that every later interruption will roll back successfully.
- **Version conflict:** CP311 and CP312 were not interchangeable. I recovered the intended baseline and used a three-way merge rather than forcing the update across incompatible files. PowerShell 5.1 JSON array handling and installer initialization changes addressed separate setup errors.
- **BLACK WORLD preflight:** one attempted update rejected an identical replacement. A subsequent attempt rejected a backslash-style ZIP entry path. HF2 was prepared to normalize ZIP paths while retaining validation. That attempt stopped before writes. A later Windows recovery confirmed BLACK WORLD HF2 as the restored baseline, as described below.

## How much data did an update transfer?

| Delivery | Approximate size | Scope |
| --- | ---: | --- |
| Earlier C.1.6.3 full export | 1.065 GB | Full project delivery. |
| Original BLACK WORLD incremental patch | 6.25 MB | Delta for a specific baseline and target, not a standalone copy. |

Using decimal units, that's about **99.4% less data to transfer** for those two packages. They are different delivery scopes, not a comparison of compression ratios on the same inputs, a measured saving for every update, or the verified size or acceptance of HF2. **4,421 managed files** describes the target inventory; it is not the number of files in the patch or a count of source files.

In a later HUMAN REBORN install on Windows, asset import and C# compilation passed, but Godot rewrote generated import metadata and final validation did not pass. Initial recovery stopped because the bytes on disk did not match the recorded state. My recovery run then restored BLACK WORLD HF2, verified **4,421/4,421** managed files and completed asset import and C# compilation. That is a verified rollback in the owner-run log, not an accepted HUMAN REBORN install or a gameplay pass.

The follow-up installer correction is intended to validate the engine-generated metadata without loosening hash checks for authored source. Its Windows installation and runtime checks remain pending. No installer, project files, or private logs are distributed here.

### Join the conversation

See where I take FORSAKEN next, and discuss what you’d like to see in the [official WIZZARD Interactive Discord](https://discord.gg/K6xVHGqWfK).
