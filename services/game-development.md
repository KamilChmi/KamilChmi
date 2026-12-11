# Game Development Services — WIZZARD Interactive

**I help game teams build a feature, integrate it into an existing project, or investigate why it fails.** My strongest work is in FiveM/Lua, C# gameplay in Godot, and in-game interfaces. I’m Kamil Chmielowski, the current Lead Developer at Imperial Roleplay.

**[Tell me what you’re building](https://chm-interactive-showcase-kamil-cde9.vercel.app/contact)** · Discord: `unclewizzard_` · [Review engineering experience](../recruitment/game-development.md)

Based in Poland. Paid international remote collaboration, with written, asynchronous communication. A single feature, a paid pilot or ongoing project support can all work. Price, dates and terms are agreed after scoping.

## Primary services

### FiveM gameplay and custom resources

Add a job or interaction mechanic, build a custom resource, or fix unreliable behavior in an existing one. I can work on equipment and object lifecycles, character and vehicle interactions, server-side gameplay checks and NUI integration. You can hire me for one feature without commissioning an entire server.

**Relevant work:** [Imperial Roleplay technical leadership](../experience/imperial-roleplay.md) · [Physical rescue gameplay](../case-studies/emergency-response.md) · [Public CfxLua interaction code](../engineering-samples/wizzard-physical-interaction-framework/README.md). I assess compatibility with your specific framework, resource versions and dependencies before quoting.

### Gameplay systems in C# and Godot

Implement an ability, encounter or interactive world object; improve an attack that feels unresponsive; or define how cooldowns, resources and input flow through gameplay states. A scoped prototype can establish the rules before the feature is integrated into the wider game.

**Relevant work:** [Playable combat lab and tests](../engineering-samples/wizzard-combat-framework/README.md) · [FORSAKEN combat and encounters](../projects/forsaken/gameplay-systems.md). My strongest directly inspectable C# engine evidence is Godot, not production Unity or Unreal work.

### Game UI, HUD and NUI

Build and wire a HUD, a contextual menu or a gameplay interface from an existing design. When the display lags the game, I trace which data is sent, when it updates and how the UI handles missing or stale state.

**Relevant work:** [Imperial Vehicle HUD](../case-studies/vehicle-hud.md) · [Try the independent telemetry demo](https://chm-interactive-showcase-kamil-cde9.vercel.app/lab/vehicle-hud) · [Imperial rescue NUI](../case-studies/emergency-response.md).

## Additional engineering support

- **Multiplayer interactions:** Resolve competing claims on shared objects, define which side owns a state change, and recover cancelled interactions or disconnects. [Public Lua sample](../engineering-samples/wizzard-physical-interaction-framework/README.md) shows exclusive reservations and revisioned state; its adapter tests are mocked, not a live multiplayer acceptance run.
- **Debugging and existing-project integration:** Investigate a broken mechanic, animation handoff, client/server boundary or intermittent build issue. An investigation can deliver a reproducible diagnosis and repair proposal even when a fix has not yet been agreed. See [Imperial recovery](../projects/imperial-fire-department/networking-and-recovery.md) and [a native crash investigation](../projects/wizzard4s/crash-diagnostics.md).
- **Vehicle gameplay:** Integrate steering and telemetry, ordered checkpoints, drift scoring, scripted rivals, tuning, or damage-dependent handling. See [WARSAW RACING](../case-studies/warsaw-racing.md), [Imperial HUD](../case-studies/vehicle-hud.md) and [WIZZARD Drive](../case-studies/wizzard-drive.md). This is game physics integration, not real-vehicle simulation certification.
- **Development tools and release automation:** Reduce risky manual steps with versioned packages, integrity checks, diagnostics and a recovery path. See [FORSAKEN patch tooling](../projects/forsaken/development-infrastructure.md), [WIZZARD4S build tooling](../projects/wizzard4s/build-infrastructure.md) and [hosted regression tests](../README.md#engineering-samples).

**Specialist work, scoped first:** Native Windows C++ modernization, legacy game infrastructure, performance investigation, and technical art or asset integration are possibilities after I review the baseline. For assets, we can scope modular models, rig or animation integration, UV/PBR materials and in-game placement. See [FORSAKEN technical art](../projects/forsaken/technical-art.md), [WARSAW world systems](../projects/warsaw-racing/world-and-navigation.md) and [Imperial spatial interactions](../projects/imperial-fire-department/physical-interactions.md). For an engine outside my strongest samples, we start by checking the tooling and requirements.

## What Can You Hire Me For?

| What your team needs | A practical first assignment | Example evidence |
| --- | --- | --- |
| A new mechanic | Implement one feature against an agreed result and a small set of edge cases. | [Combat Framework](../engineering-samples/wizzard-combat-framework/README.md) |
| A brittle FiveM resource | Reproduce one failure, trace the state change, then scope the repair and regression check. | [Imperial recovery](../projects/imperial-fire-department/networking-and-recovery.md) |
| A HUD that reflects live game state | Wire one telemetry feed or UI flow and verify it against representative states. | [Vehicle HUD](../case-studies/vehicle-hud.md) |
| Combat that drops inputs | Review commitment windows and buffering, then test clear input sequences. | [Combat architecture](../engineering-samples/wizzard-combat-framework/docs/ARCHITECTURE.md) |
| Two players claiming the same object | Define the ownership rule, reject stale operations and agree how to verify recovery. | [Interaction architecture](../engineering-samples/wizzard-physical-interaction-framework/docs/ARCHITECTURE.md) |
| Race or drift gameplay | Integrate the rules with your controller and validate an event from entry to result. | [WARSAW racing systems](../projects/warsaw-racing/racing-systems.md) |
| Builds that are hard to update | Scope a versioned package, baseline check and rollback route. | [FORSAKEN development tooling](../projects/forsaken/development-infrastructure.md) |
| More capacity on an existing game | Agree one milestone with a reviewable change, acceptance criteria and an integration handoff. | [Imperial project responsibilities](../experience/imperial-roleplay.md) |

## What You Receive

For an agreed implementation: editable code and original assets included in scope, subject to agreed rights; setup and configuration guidance; the agreed verification or regression checks; and delivery notes covering dependencies, known limits and any support. On an existing project I provide a scoped patch or changed files, identify the compatible baseline and document recovery when appropriate. For investigation-only work, the deliverable can instead be evidence, a diagnosis and recommended next steps. Revisions, support, ownership and third-party rights are agreed before work starts.

## How we work together

1. **Describe the problem.** A short written message with the engine and desired result is enough.
2. **Scope the work.** Review the baseline, access requirements, dependencies and what counts as done.
3. **Agree terms.** Confirm deliverables, price or rate, schedule, communication and ownership.
4. **Implement in milestones.** Share written updates and flag problems that affect scope.
5. **Verify and deliver.** Provide the agreed evidence and integration notes.
6. **Accept and support.** Review the acceptance criteria and handle fixes within the agreed support scope.

**Start with a focused paid assignment.** One ability, one HUD flow or one well-described defect is a good pilot. We can agree what a successful result looks like before deciding whether to expand the work.

## Need help with your game? Tell me what you are building.

**[Open the contact page](https://chm-interactive-showcase-kamil-cde9.vercel.app/contact)** or message **`unclewizzard_`** on Discord. You don’t need a finished brief. Start with the problem and engine; add anything you already know:

~~~text
Game / project:
Engine / framework:
Feature or problem:
Current state:
What should be delivered:
Preferred deadline / budget if known:
Relevant links or examples:
~~~

Please don’t send credentials or private source in your first message. We can agree what access is needed during scoping.

[Portfolio](../README.md) · [Recruitment and public code](../recruitment/game-development.md)
