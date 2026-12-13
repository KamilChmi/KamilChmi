# 3D Modeling & Technical Art

I’m Kamil Chmielowski. I help game teams build and integrate modular environments, prepare UVs and PBR materials, and connect rigs and animations to gameplay. A useful first assignment is one game-ready asset set, one representative environment section, or one interaction that needs to line up in-engine.

**Looking for a 3D artist?** [See environments](#environment-modeling-and-modular-architecture) · [See characters and weapons](#character-modeling-rigging-and-animation) · [Start with one paid asset](#start-with-one-asset-or-interaction).

## What I can help with

- **Modular models and environment kits.** Plan reusable components around a representative space. Scope scale, placement, collisions and material reuse alongside the geometry so the pieces work in the level, not just in a preview.
- **Characters, weapons and props.** Scope one concept, character or equipment model and agree its intended visual style, reference, geometry budget, material needs and target-engine handoff. The examples below show an integrated dark-fantasy pipeline, not mastery of every style or rigging standard.
- **Materials and asset integration.** Improve UVs, prepare PBR materials and maps, and bring the asset into your project with agreed import settings. Budget geometry, textures and effects for your target platform before promising a performance result.
- **Rigs and gameplay animation.** Integrate existing rigs and clips, tune grips and foot placement, or align an interaction to a moving object. Keep player control, collision and gameplay state in sync with what the animation shows.

## Environment modeling and modular architecture

![Timber and stone storefronts, street stalls and lanterns in Ashenhold’s commercial district](../assets/evidence/forsaken/forsaken-ashenhold-market.png)

Ashenhold shows timber and masonry facades composed into a playable-scale street. [See the council building and furnished interior](../projects/forsaken/visual-showcase.md#a-world-building--environment-design).

Ashenhold’s [modular building kit and material pipeline](../projects/forsaken/technical-art.md#environment-materials-and-reusable-geometry) documents 56 reusable architectural modules, 27 PBR materials, 52 unique texture maps, 136 UV-improved meshes and seven interior floor finishes. The pieces cover façades, roofs, openings and interior surfaces; [the world architecture](../projects/forsaken/world-architecture.md#physical-building-access) shows how modules, collision and hinged doors fit together. Counts describe the v0.5.0B.2 project inventory. Geometry and texture budgets are scoped per assignment, not inferred from that inventory.

## Character modeling, rigging and animation

![Armored FORSAKEN knight holding a two-handed sword with fire along the blade](../assets/evidence/forsaken/forsaken-knight-fireblade.png)

FORSAKEN’s knight in engine: armor, held weapon and flame effect in the same frame. The project’s [technical art notes](../projects/forsaken/technical-art.md) document rigging and animation separately. [Full gameplay showcase](../projects/forsaken/visual-showcase.md).

See the [Forsaken Knight and Frost Warden GLB pipeline](../projects/forsaken/technical-art.md#character-modeling-rigging--glb-animation): geometry, UVs, skinning, material setup, skeletal clips and in-engine pose corrections. For a browser game, a first paid asset can establish triangles, materials, rig constraints and clips on the actual target renderer. The existing character example was integrated in Godot; it does not certify Three.js compatibility or a client triangle budget.

## Project evidence

| Project | What to inspect |
| --- | --- |
| **FORSAKEN · Godot .NET** | The character rigs use foot anchoring and two-handed grip correction. Combat samples blade contact after the final pose is evaluated. Ashenhold’s modular kit combines reusable geometry, UV improvements and shared PBR materials. [Rig and material pipeline](../projects/forsaken/technical-art.md) · [Final-pose collision](../projects/forsaken/gameplay-systems.md#final-pose-weapon-contact) |
| **WARSAW RACING · Roblox / Luau** | A metropolitan scene separates roads, districts and geometry; residential entrances use actual hinges and obstruction checks. [City layout and physical doors](../projects/warsaw-racing/world-and-navigation.md#physical-residential-doors) |
| **Imperial Fire Department · FiveM** | Local attachment points align equipment and patient poses through extraction, stretcher transport and ambulance loading. [Spatial alignment and animation](../projects/imperial-fire-department/physical-interactions.md) · [Watch the approved rescue showcase](https://www.youtube.com/watch?v=sCjpi1mm2Hg) |

**Evidence and attribution.** The linked project records explain Kamil’s integration and review work, procedural and AI-assisted production, third-party dependencies and verification scope. The FORSAKEN and WARSAW examples are documentation only. This page does not distribute their game assets or add unapproved visuals.

## SOSNOWIEC RPG: model, texture and collision integration

The private audit cross-checked scene definitions and packaged model, texture and collision dependencies. [Content integration and attribution](../projects/sosnowiec-rpg/technical-art.md) separates integration from ownership of the base game and third-party assets.

## Start with one asset or interaction

**Start with a small paid assignment.** Good pilots include a character concept, a scoped weapon or prop, a modular environment piece, or one rig/animation integration. Tell me the target engine and send a reference if you have one. We’ll agree scope, deliverable and source/export formats, price, deadline, acceptance criteria (for example scale, pivot, materials or an in-engine check), and usage and ownership rights before work starts. Decide on broader work after reviewing the first asset.

[Email chmielowskikamil7@gmail.com](mailto:chmielowskikamil7@gmail.com) · Discord: `unclewizzard_` · [All game development services](game-development.md)

Paid international remote collaboration, with written, asynchronous communication.

[Version-scoped Ashenhold production](../projects/forsaken/world-architecture.md) documents modular buildings, articulated doors, landscape layers and atmosphere. [Latest NPC and weapon integration](../projects/forsaken/technical-art.md#animation-and-later-production-scope) separates assisted asset production, authored integration and pending runtime acceptance.
