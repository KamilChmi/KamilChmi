# Game Development Services — WIZZARD Interactive

**Need a gameplay feature, a custom HUD or a broken system fixed?** I’m Kamil Chmielowski, a game developer and technical generalist. I take on scoped gameplay features, browser game development, UI integration and technical fixes. I currently lead development at Imperial Roleplay.

**[chmielowskikamil7@gmail.com](mailto:chmielowskikamil7@gmail.com)** · Discord: `unclewizzard_` · [Review engineering experience](../recruitment/game-development.md)

Based in Poland. Paid international remote collaboration, with written, asynchronous communication. A single feature, a paid pilot or ongoing project support can all work. Price, dates and terms are agreed after scoping.

**[Web Game Development](web-game-development.md)** · **[Game UI/UX](game-ui-ux.md)** · **[3D Modeling & Technical Art](technical-art.md)**

## Primary services

### Gameplay systems in C# and Godot

[See FORSAKEN in engine](../projects/forsaken/visual-showcase.md): world construction, character and weapon integration, and the first two visible phases of the Frost Warden encounter. The visuals complement the engineering notes below.

Implement an ability, encounter or interactive world object; improve an attack that feels unresponsive; or define how cooldowns, resources and input flow through gameplay states. A scoped prototype can establish the rules before the feature is integrated into the wider game.

**Relevant work:** [Playable combat lab and tests](../engineering-samples/wizzard-combat-framework/README.md) · [FORSAKEN combat and encounters](../projects/forsaken/gameplay-systems.md). My strongest directly inspectable C# engine evidence is Godot, not production Unity or Unreal work.

### FiveM gameplay and custom resources

Add a job or interaction mechanic, build a custom resource, or fix unreliable behavior in an existing one. I can work on equipment and object lifecycles, character and vehicle interactions, server-side gameplay checks and NUI integration. You can hire me for one feature without commissioning an entire server.

**Relevant work:** [Imperial Roleplay technical leadership](../experience/imperial-roleplay.md) · [Physical rescue gameplay](../case-studies/emergency-response.md) · [Public CfxLua interaction code](../engineering-samples/wizzard-physical-interaction-framework/README.md). I assess compatibility with your specific framework, resource versions and dependencies before quoting.

### Game UI, HUD and NUI

Build and wire a HUD, a contextual menu or a gameplay interface from an existing design. When the display lags the game, I trace which data is sent, when it updates and how the UI handles missing or stale state.

**Relevant work:** [Imperial Vehicle HUD](../case-studies/vehicle-hud.md) · [Try the independent telemetry demo](https://chm-interactive-showcase-kamil-cde9.vercel.app/lab/vehicle-hud) · [Imperial rescue NUI](../case-studies/emergency-response.md) · [Game UI/UX services](game-ui-ux.md).

**Not sure where to start?** Pick one feature, one defect or one interface for a [paid pilot](#how-we-work-together). [Send a short project brief](#have-a-game-project-lets-work-together).

## Additional engineering support

[Game Tools Development](game-tools-development.md) · [Game Backend Development](game-backend-development.md)

- **Multiplayer interactions:** Resolve competing claims on shared objects, define which side owns a state change, and recover cancelled interactions or disconnects. [Public Lua sample](../engineering-samples/wizzard-physical-interaction-framework/README.md) shows exclusive reservations and revisioned state; its adapter tests are mocked, not a live multiplayer acceptance run.
- **Debugging and existing-project integration:** Investigate a broken mechanic, animation handoff, client/server boundary or intermittent build issue. An investigation can deliver a reproducible diagnosis and repair proposal even when a fix has not yet been agreed. See [Imperial recovery](../projects/imperial-fire-department/networking-and-recovery.md) and [a native crash investigation](../projects/wizzard4s/crash-diagnostics.md).
- **Vehicle gameplay:** Integrate steering and telemetry, ordered checkpoints, drift scoring, scripted rivals, tuning, or damage-dependent handling. See [WARSAW RACING](../case-studies/warsaw-racing.md), [Imperial HUD](../case-studies/vehicle-hud.md) and [WIZZARD Drive](../case-studies/wizzard-drive.md). This is game physics integration, not real-vehicle simulation certification.
- **Development tools and release automation:** Reduce risky manual steps with versioned packages, integrity checks, diagnostics and a recovery path. See [FORSAKEN patch tooling](../projects/forsaken/development-infrastructure.md), [WIZZARD4S build tooling](../projects/wizzard4s/build-infrastructure.md) and [hosted regression tests](../README.md#engineering-samples).

### 3D Modeling, Technical Art and Animation Integration

Prepare a modular model, integrate a rig or PBR materials, or make a tool, weapon grip or character pose line up during an interaction. We agree on the asset list, engine requirements and acceptance in-game before implementation. [Review the 3D and technical art work](technical-art.md).

**Specialist work, scoped first:** Native Windows C++ modernization, legacy game infrastructure, performance investigation and work in other engines start with a review of the baseline and tooling.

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

**Start with a small paid assignment.** One ability or NPC interaction, one HUD component, one well-described defect, a small animation integration or a narrow tooling fix is enough. An investigation can deliver a reproducible diagnosis rather than a code change. Before starting, agree the scope, deliverable and format, price, deadline, acceptance checks, and usage and ownership rights. Review the first delivery before deciding whether to expand the work.

See the [three-phase FORSAKEN recording](../projects/forsaken/visual-showcase.md#frost-warden--complete-three-phase-fight) for gameplay presentation and the [public C# rules sample](../engineering-samples/wizzard-combat-framework/README.md) for code and CI evidence.

## Have a game project? Let’s work together.

**[chmielowskikamil7@gmail.com](mailto:chmielowskikamil7@gmail.com)** · Discord: `unclewizzard_` · [Website contact](https://chm-interactive-showcase-kamil-cde9.vercel.app/contact). You don’t need a finished brief. Start with the problem and engine; add anything you already know:

~~~text
Game / project (one or two sentences):
Engine / framework and version:
Feature to build or issue to reproduce:
Expected deliverable and what counts as done:
Approximate budget or range:
Target date and any hard deadline:
Public reference, clip or screenshot (optional):
~~~

Please don’t send credentials or private source in your first message. We can agree what access is needed during scoping.

[Portfolio](../README.md) · [Recruitment and public code](../recruitment/game-development.md)

For newer gameplay examples, see [FORSAKEN citizens and navigation](../projects/forsaken/npc-systems.md) and [C.1.1 item ownership and equipment](../projects/forsaken/rpg-item-systems.md). The item candidate is documented at source level, with runtime acceptance pending.
