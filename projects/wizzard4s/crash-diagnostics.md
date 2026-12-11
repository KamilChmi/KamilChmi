# Native crash diagnosis: message-dialog lifecycle

[Engineering notes](README.md) · [Case study](../../case-studies/wizzard4s.md)

| Step | Reported finding |
| --- | --- |
| Problem | The Windows client exited with a native access violation. |
| Evidence | The report identifies the failing module and a module-relative address. Matching the executable to its PDB mapped the failure back to a message-dialog lifecycle function. |
| Root cause | A close path removed an entry from a stack without checking whether the stack contained an entry. |
| Corrective change | The report records a guard in both affected client variants. In generic terms: an empty queue or stack must stop the removal path before it changes the container. |
| Verification status | The diagnosis and correction are reported. This portfolio update did not independently repeat the original failure or confirm a regression pass. |

The useful engineering lesson is the order of diagnosis. Record which build failed, resolve the crash against the exact symbols produced by that build, then trace the function’s assumptions before changing it. The build identifier is what lets someone reproduce the diagnosis later without accidentally using symbols from a different executable.

The report also describes startup phase timing, native exceptions, Winsock errors, graphics HRESULTs, device resets, and high-level network diagnostics. This public page omits actual offsets, private symbol names, raw logs, and protocol details.
