# FORSAKEN: technical art and animation

## From character rig to contact pose

The Forsaken Knight and Frost Warden are original project characters, each documented with a 26-bone rig and 40 embedded clips per character GLB. The production workflow covers geometry, UVs, skinning, material authoring, animation and validation. It also integrates original weapon models and environmental geometry. These are project assets produced with AI-assisted and procedural workflows; the inventory is not a claim that every model, texture or clip was manually made by one person.

Ground-based foot placement uses world-space anchoring, inverse kinematics, leg constraints and pelvis adjustment. Two-handed actions use grip correction with arm and wrist constraints. Physics-clock evaluation lets final skeletal pose corrections feed the blade samples used by gameplay. Gameplay physics still controls movement; visual blending and a shader-driven cloak are separate presentation concerns. See [final-pose contact](gameplay-systems.md#final-pose-weapon-contact).

## Environment materials and reusable geometry

| Inventory item | Documented v0.5.0B.2 |
| --- | ---: |
| Architectural PBR materials | 27 |
| Unique texture maps | 52 |
| Maximum architectural texture resolution | 2048 × 2048 |
| UV-improved meshes | 136 |
| Dedicated interior floor finishes | 7 |
| Reusable architectural modules | 56 |

The map inventory covers 22 base-color, 15 normal and 15 packed occlusion/roughness/metallic maps. The modular kit shares geometry, materials and textures where possible. UV changes are intended to align grain, tile direction and material scale on timber, roofs and floors. These are development inventory figures, not a measured rendering-performance result.

## Real-time atmosphere and effect budgets

Blackmere layers snowfall, fog, mist, frost and warm fire around the encounter. Godot shaders and particles cover cloth motion, blade ribbons, weapons, telegraphs and impacts. Low, Medium and High settings adjust effect budgets; availability of presets does not prove a particular frame rate or parity across hardware.

Python tooling supports asset generation, inventory and validation. Exports are integrated into Godot; Python is a development dependency, not an ordinary gameplay requirement. Assets, scripts, raw source reports and unapproved visuals remain private.

[Technical overview](README.md) · [World architecture](world-architecture.md) · [Verification and limits](verification-and-roadmap.md)
