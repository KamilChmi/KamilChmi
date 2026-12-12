# Native crash investigation: a message-dialog close path

[Engineering notes](README.md) · [Case study](../../case-studies/wizzard4s.md)

**Outcome: localized a native access violation to an unchecked empty-stack operation and added a guard in both affected client variants.**

1. **Identify the failure.** The client exited with a native access violation. The diagnostic record captured which build and module failed and a module-relative location.
2. **Resolve it against matching symbols.** The executable’s own PDB mapped the failure back to a message-dialog lifecycle function. Symbols from another build would not be reliable evidence.
3. **Follow the state change.** The close path assumed a dialog entry was present and removed it without checking whether the stack was empty.
4. **Protect the invariant.** The change guards the removal path so it only operates on an existing entry. The report records the correction in both variants.

Finding an empty-stack operation was only useful after locating it in the failing build. The same build-aware diagnostics also record where startup stopped, Winsock and graphics errors, and device resets, so a client crash is not confused with an unavailable network service. The [00.8.6 performance instruments](performance-engineering.md) are separate from crash symbolization; their presence does not establish that the earlier failure cannot recur.

**Verification:** The investigation and corrective change are documented; the original sequence was not independently replayed for this portfolio. No code, offsets, private symbols, or raw logs are included.
