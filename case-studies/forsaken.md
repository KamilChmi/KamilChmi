# FORSAKEN

**Original third-person dark fantasy action RPG · Windows PC · Godot .NET / C#**  
**WIZZARD Interactive · v0.5.0B.2 ASTRA documented development baseline · Not released**

In Blackmere, the player enters a frozen citadel, faces the Frost Warden and can return to Ashenhold after the encounter. Combat is built around committed attack timings, directional defense and contact with the moving blade. Ashenhold serves as an early city hub; it is not yet a populated RPG town.

## Engineering highlights

| Design problem | What the project documents |
| --- | --- |
| Make a swing consequential without relying on animation events alone | Local combat rules define when an attack can hit. Physics queries sweep between consecutive blade positions from the final skeletal pose. Per-attack tracking prevents an overlapping target from taking unintended duplicate damage. |
| Keep controls responsive without cancelling every move | Event-based input enters a bounded queue with one pending action. Timing, stamina and cooldowns are checked again when the action becomes eligible, and transient input is cleared on pause, death or travel. |
| Make the boss encounter feel continuous | The Frost Warden uses three health-driven phases and tactical decisions based on distance, defense, recovery and stamina. Entry and victory cinematics run in the live scene and hand control back to the game. |
| Keep travel and updates recoverable | Waygates use a location registry, asynchronous loading and validated arrivals. A separate PowerShell patch pipeline checks file manifests and supports rollback on mandatory verification failure. |
| Build a reusable city without a bespoke asset for every street | The documented city combines 56 reusable architectural modules, 13 building archetypes and shared PBR materials. Door hinges, obstruction checks and interior access are part of the world interaction system. |

## Evidence and contribution

The technical description covers the private v0.5.0B.2 development inventory. Earlier owner gameplay demonstrated **Ashenhold → Ashenwild → Blackmere → Ashenhold** on v0.5.0A.2 + HF1. A separate v0.5.0B.2 review reports travel between Ashenhold and Blackmere and a preliminary look at the new materials. Neither certifies every building or the complete latest build. No new runtime run was performed for this case study.

Kamil Chmielowski directs the project, defines gameplay and acceptance criteria, integrates changes and reviews local builds. Engineering and asset production use AI-assisted and procedural workflows alongside owner supervision and testing. This case study does not attribute every line or asset to the owner as independent manual work.

Source, assets and unapproved recordings remain private. For public C# source and reproducible test evidence, see the independently developed [WIZZARD Combat Framework](../engineering-samples/wizzard-combat-framework/README.md). It is not extracted FORSAKEN code.

**Explore the project:** [Technical overview](../projects/forsaken/README.md) · [Gameplay](../projects/forsaken/gameplay-systems.md) · [Technical art](../projects/forsaken/technical-art.md) · [World architecture](../projects/forsaken/world-architecture.md) · [Development infrastructure](../projects/forsaken/development-infrastructure.md) · [Verification and roadmap](../projects/forsaken/verification-and-roadmap.md)
