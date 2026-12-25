# Engineering walkthroughs: public code and project evidence

These public samples show how I approach problems that also come up in my game projects. I commissioned the samples and reviewed the implementation. They are not extracts from the private projects or evidence of sole authorship.

## C#: accept the next input without cutting off the current attack

**Problem.** Dropping a button press during recovery makes combat feel unresponsive. Starting it immediately lets it interrupt a committed action.

**Engineering decision and implementation.** Keep input arrival separate from action execution. [Read the input queue and tick order](https://github.com/KamilChmi/wizzard-combat-framework/blob/main/src/Wizzard.Combat.Core/Combatant.cs#L83-L124): the tick processes action phases and expiry before trying pending and new inputs.

**Verification and result.** The isolated sample lets readers inspect and rerun a deterministic combat loop. [Test sources](https://github.com/KamilChmi/wizzard-combat-framework/tree/main/tests/Wizzard.Combat.Tests) · [CI: 33 cases per operating system](https://github.com/KamilChmi/wizzard-combat-framework/actions/runs/50603436826) · [Provenance](https://github.com/KamilChmi/wizzard-combat-framework/blob/main/docs/PROVENANCE.md). These are core-rule tests, not validation of FORSAKEN's engine integration or animation.

## Lua: reject an action that targets an old interaction state

**Problem.** A player can act on an object after someone else has already changed it. Reapplying that stale action could break ownership or duplicate a transfer.

**Engineering decision and implementation.** Track one reservation and give each authoritative object state a revision. The [request path](https://github.com/KamilChmi/wizzard-physical-interaction/blob/main/resources/wizzard_interaction/core/interaction.lua#L211-L236) rejects an outdated revision and returns current state rather than mutating the object.

**Verification and result.** The sample separates the interaction rules from platform adapters. [Test sources](https://github.com/KamilChmi/wizzard-physical-interaction/tree/main/tests) · [CI: 99 cases per operating system](https://github.com/KamilChmi/wizzard-physical-interaction/actions/runs/50603582363) · [Provenance](https://github.com/KamilChmi/wizzard-physical-interaction/blob/main/docs/PROVENANCE.md). The hosted run uses isolated fixtures and mocked adapters; it does not establish live FiveM multiplayer acceptance.

## WIZZARD4S: from strict builds to a controlled local service deployment

**Problem.** A passing build is not a running service, and a running service is not working online gameplay. A partial database operation or invalid protocol data must not be mistaken for an accepted game action.

**Engineering decision and implementation.** Separate artifact acceptance, SQL requirements, transactional persistence, service health and protocol checks into version-specific stages. The December 25 development record describes reporting each layer separately, preserving the accepted offline client, and keeping the HF36 client candidate distinct from the deployed HF35 server baseline.

**Verification and result.** The owner deployment records report 7/7 services running after HF35, 167/181 SQL requirements met and 25 restored handlers in prepared MapServer code. HF36 passed 17/17 scoped entry checks and three changed files compiled, but the full client still fails to link. No actual online session is claimed. [Technical evidence](../projects/wizzard4s/engineering-report.md#december-25-milestones-and-evidence) · [Runtime evidence](../projects/wizzard4s/runtime-verification.md#december-25-runtime-and-candidate-evidence).

**Inspect related public demonstrations:** [Server Infrastructure](https://github.com/KamilChmi/wizzard-server-infrastructure) · [DX12 Engineering](https://github.com/KamilChmi/wizzard-dx12-engineering) · [Deployment Tools](https://github.com/KamilChmi/wizzard-deployment-tools). These are existing standalone samples, not the private game implementation or evidence of its runtime.

[Back to my portfolio](../README.md) · [Email me about paid work](mailto:chmielowskikamil7@gmail.com)
