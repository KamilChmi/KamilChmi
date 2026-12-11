# FORSAKEN technical documentation

FORSAKEN is a private Windows PC project by WIZZARD Interactive. The documented v0.5.0B.2 ASTRA baseline uses Godot .NET, C# and the GL Compatibility renderer. C# owns gameplay rules and scene coordination; editable JSON configures abilities; Python supports asset generation and validation; PowerShell supports the development and patch workflow. Character and animation assets use glTF/GLB, while modular environment geometry includes OBJ. Custom Godot shaders integrate with the project’s PBR and VFX presentation.

| Topic | What to look for |
| --- | --- |
| [Gameplay systems](gameplay-systems.md) | State-driven combat, final-pose collision, bounded input, boss encounters, UI and feedback |
| [Technical art](technical-art.md) | Rigs, foot placement, two-handed grip, modular assets, PBR and quality budgets |
| [World architecture](world-architecture.md) | Registry-driven Waygates, scene ownership, arrival validation, recoverable travel and doors |
| [Development infrastructure](development-infrastructure.md) | Conditional startup preparation, manifest-based updates, rollback, diagnostics and profiling |
| [Verification and roadmap](verification-and-roadmap.md) | What is documented, what was exercised, and which systems remain planned |

The scope here is local single-player gameplay. Steam is a release objective, not current availability, and networked gameplay is not claimed. No private source, assets, raw reports or owner recordings are distributed with these pages.

[Back to the FORSAKEN case study](../../case-studies/forsaken.md)
