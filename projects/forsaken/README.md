# FORSAKEN technical documentation

**Windows PC · Godot 4.7.2 .NET / C# / .NET 10 · Active development, pre-alpha · Steam is the distribution target, not a release.**

Last owner-launched: **v0.5.0C.1 HF1 ASTRA LOCAL DEV**. Latest delivered source: **v0.5.0C.1.1 ASTRA LOCAL DEV**, awaiting successful installation, build and runtime acceptance.

[Citizens and navigation](npc-systems.md) · [Local item ownership and economy](rpg-item-systems.md) · [Rendering and B.6 benchmark](performance-engineering.md)

FORSAKEN ties animation, physics and gameplay together inside a single encounter, then carries the player and their state into the developing game world. The same project has to keep iteration safe as the city, assets and combat grow. These notes follow those three jobs: resolve a hit, move between scenes, and ship a recoverable change.

[Gameplay and development screenshot gallery](visual-showcase.md)

[Public gameplay videos: Ashenhold and NPC dialogue / weapon shop](visual-showcase.md#gameplay-videos)

| Engineering challenge | Inside the implementation |
| --- | --- |
| [Keep combat responsive without cancelling commitment](gameplay-systems.md) | State-driven combat windows, final-pose blade sweeps, bounded input, the Frost Warden and encounter hand-off |
| [Build characters whose animation serves the rules](technical-art.md) | Rigs, foot placement, two-handed grip, modular assets, PBR and quality budgets |
| [Travel between areas without leaving the previous encounter active](world-architecture.md) | Registry-driven Waygates, scene ownership, arrival validation, recoverable travel and doors |
| [Protect an expanding world from a bad update](development-infrastructure.md) | Conditional startup preparation, manifest-based updates, rollback, diagnostics and profiling |
| [Separate demonstrated play from the next milestone](verification-and-roadmap.md) | Version-scoped gameplay, implemented systems and the outstanding RPG roadmap |

The documented Windows PC baseline is v0.5.0B.2 ASTRA: Godot .NET / GL Compatibility, C# gameplay and scene coordination, editable JSON ability configurations, Python asset generation and validation, and PowerShell development tooling. Character and animation assets use glTF/GLB; modular geometry includes OBJ. Godot shaders support PBR materials and effects.

[Back to the FORSAKEN case study](../../case-studies/forsaken.md). The project is local single-player, unreleased and documented here without private source, assets, raw reports or owner recordings.
