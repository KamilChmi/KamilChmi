# FORSAKEN technical documentation

**Windows PC · Godot 4.7.2 .NET / C# / .NET 10 · Active development, pre-alpha · Steam is the distribution target, not a release.**

**December 19 status:** My installed baseline is C180 (0.5.0C.1.8.0), with 4,450 project entries checked. My C181 Warrior Rebirth notes record asset import, C# compilation, skeleton compatibility and installer regression checks. HF2 installation and in-game visual acceptance are still open. [Installation and recovery evidence](verification-and-roadmap.md#december-19-installed-baseline).

[Citizens and navigation](npc-systems.md) · [Local item ownership and economy](rpg-item-systems.md) · [Rendering and B.6 benchmark](performance-engineering.md)

I'm building FORSAKEN around responsive C# combat, equipment the player can inspect in-game, and a world that changes as they travel. I keep an installed build, a recording, and a prepared package separate in these notes.

[Gameplay and development screenshot gallery](visual-showcase.md)

**Public gameplay:** [Complete Frost Warden encounter](https://youtu.be/r5luXX3pOuk) · [20 HP highlight](https://www.youtube.com/shorts/4gOMYCCvqSc) · [All recordings and their scope](visual-showcase.md#gameplay-videos).

The full encounter shows three phases and a recorded victory. It does not identify a build or change the version-scoped installation and acceptance notes above.

| Engineering challenge | Inside the implementation |
| --- | --- |
| [Keep combat responsive without cancelling commitment](gameplay-systems.md) | State-driven combat windows, final-pose blade sweeps, bounded input, the Frost Warden and encounter hand-off |
| [Build characters whose animation serves the rules](technical-art.md) | Rigs, foot placement, two-handed grip, modular assets, PBR and quality budgets |
| [Travel between areas without leaving the previous encounter active](world-architecture.md) | Registry-driven Waygates, scene ownership, arrival validation, recoverable travel and doors |
| [Protect an expanding world from a bad update](development-infrastructure.md) | Conditional startup preparation, manifest-based updates, rollback, diagnostics and profiling |
| [Separate demonstrated play from the next milestone](verification-and-roadmap.md) | Version-scoped gameplay, implemented systems and the outstanding RPG roadmap |

I use Godot .NET and C# for gameplay and scenes, JSON for ability data, and PowerShell for versioned development updates. Character and animation assets use glTF/GLB; modular geometry includes OBJ. The earlier v0.5.0B.2 evidence used the Compatibility renderer; it does not describe the later Forward+ build.

[Back to the FORSAKEN case study](../../case-studies/forsaken.md). The project is local single-player, unreleased and documented here without private source, assets, raw reports or owner recordings.

## Flagship engineering threads

- [BLACK FORGE](black-forge.md): gear families, 3D inspection, rig fitting, and asset accounting.
- [Dynamic world and lighting](dynamic-world-systems.md): Waygates, weather, time of day, Forward+ and VoxelGI.
- [PIPELINE 4.0](pipeline-4.md): manifest-checked deltas, cache reuse, failing safely, and recorded rollback.
- [Development chronology](equipment-and-world-evolution.md#development-chronology): how the RPG grew from the encounter to the current world baseline.

### Join the conversation

I share FORSAKEN gameplay and development notes in the [official WIZZARD Interactive Discord](https://discord.gg/K6xVHGqWfK); you’re welcome to ask questions or give feedback.
