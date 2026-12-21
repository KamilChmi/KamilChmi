# Native crash investigation: a message-dialog close path

[Engineering notes](README.md) · [Case study](../../case-studies/wizzard4s.md)

**Outcome: localized a native access violation to an unchecked empty-stack operation and added a guard in both affected client variants.**

1. **Identify the failure.** The client exited with a native access violation. The diagnostic record captured which build and module failed and a module-relative location.
2. **Resolve it against matching symbols.** The executable’s own PDB mapped the failure back to a message-dialog lifecycle function. Symbols from another build would not be reliable evidence.
3. **Follow the state change.** The close path assumed a dialog entry was present and removed it without checking whether the stack was empty.
4. **Protect the invariant.** The change guards the removal path so it only operates on an existing entry. The report records the correction in both variants.

Finding an empty-stack operation was only useful after locating it in the failing build. The same build-aware diagnostics also record where startup stopped, Winsock and graphics errors, and device resets, so a client crash is not confused with an unavailable network service. The [00.8.6 performance instruments](performance-engineering.md) are separate from crash symbolization; their presence does not establish that the earlier failure cannot recur.

**Verification:** The investigation and corrective change are documented; the original sequence was not independently replayed for this portfolio. No code, offsets, private symbols, or raw logs are included.

## Runtime health and measurement limits

Matching EXE/PDB and module-relative fault locations support crash diagnosis. A heartbeat and separate watchdog record process and system memory, graphics context and bounded profiler output; resource/state-failure counters are distinguishable from crash evidence.

In one 00.8.8 sample (56 rows over about 117 seconds), observed peak private bytes were 968.2 MiB and peak working set 941.1 MiB; minimum available system memory was 835.4 MiB. Those are different quantities, not system commit. A sustained-growth heuristic flagged 35 rows, which warrants a longer test but does not establish a leak. The sample recorded no GPU reset event; its short window cannot rule out historical or future GPU resets, hangs or long-session problems. The owner reported improved desktop stability alongside browser slowdown; game timing remained poor. See [CPU-side measurements](performance-engineering.md#recalculated-world-benchmark).

## Responsive runtime versus failed teardown

I use a separate heartbeat and health recorder so a runner that fails to finish doesn't automatically get labeled a renderer hang. On December 17, the CSV recorded **426** samples: **420** ordinary observations, **6** slow-rendering observations without a hang, and **0** unsafe states. The renderer kept returning from Present and the diagnostics recorded a successful final result code. The run nevertheless failed the later stability acceptance because the process did not exit as expected and the diagnostic log stayed locked.

[The full evidence breakdown](runtime-verification.md#december-17-health-observation) separates the measurement window, runtime response, and test termination. The later HF3.1 header change still needs Windows build and lifecycle verification.

### Join the conversation

I share WIZZARD4S gameplay footage and technical updates in the [official WIZZARD Interactive Discord](https://discord.gg/K6xVHGqWfK); join to discuss the work in progress.
