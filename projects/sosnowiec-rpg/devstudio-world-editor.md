# DevStudio: editing a live game world without editing the live scene

[Engineering notes](README.md) · [Game tools services](../../services/game-tools-development.md)

The embedded editor manages projects and layers; the game client handles picking, ghost placements, snapping and multi-object transforms. Transforms become proposed changes, not final state. A project contains a versioned scene document with objects, layers, links and catalog dependencies. Individual elements also have revisions.

1. **Edit.** The server checks the editor’s project role, reservations, locked layers and expected revisions before applying mutations.
2. **Review.** Compare or restore previous revisions. Undo and redo submit new revisions and check for conflicting changes instead of blindly overwriting newer edits.
3. **Preview.** Stage the scene in an isolated game dimension, keep track of participants and restore their placement when the preview closes.
4. **Publish.** Check asset readiness and the state of the target instance, stage the replacement, verify persisted publication state and compensate if world activation fails.

This is source evidence for permission-aware, revisioned world tooling. It is not proof of multi-editor throughput or a new native acceptance pass. The normal DevStudio entry point failed in the owner’s reported 05.5.6.18 runtime, despite the implemented editor and recovery paths.
