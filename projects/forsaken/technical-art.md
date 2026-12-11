# FORSAKEN: technical art and animation

Make the sword meet the target the player can see, then make the world around the fight reusable. FORSAKEN’s character and environment pipelines answer those two problems with rigs tied to gameplay and a modular city kit.

## From character rig to contact pose

The Forsaken Knight and Frost Warden each have a documented 26-bone rig and 40 embedded clips per character GLB. Geometry, UVs, skinning, materials, animation and validation form one production workflow that also brings original weapon models and environment geometry into Godot. AI-assisted and procedural production contribute to that inventory; it is not a record of what one person made by hand.

Foot placement anchors to the ground in world space: inverse kinematics, leg constraints and pelvis adjustment keep feet from floating through changes in height. A separate arm and wrist pass corrects the grip for two-handed actions. The physics clock evaluates the final pose before gameplay samples the blade. Physics still owns character movement; blending and the shader-driven cloak make that movement read clearly without changing the combat rules. See [final-pose contact](gameplay-systems.md#final-pose-weapon-contact).

## Environment materials and reusable geometry

| Inventory item | Documented v0.5.0B.2 |
| --- | ---: |
| Architectural PBR materials | 27 |
| Unique texture maps | 52 |
| Maximum architectural texture resolution | 2048 × 2048 |
| UV-improved meshes | 136 |
| Dedicated interior floor finishes | 7 |
| Reusable architectural modules | 56 |

Reusable material sets let multiple modules share textures while preserving visual continuity. The kit includes 22 base-color, 15 normal and 15 packed occlusion/roughness/metallic maps. UV changes align grain, tile direction and scale across timber, roofs and floors. Those counts describe the development inventory; frame-rate evidence is tracked separately.

## Real-time atmosphere and effect budgets

Blackmere layers snowfall, fog, mist, frost and warm fire around the encounter. Godot shaders and particles cover cloth motion, blade ribbons, weapons, telegraphs and impacts. Low, Medium and High settings adjust effect budgets; availability of presets does not prove a particular frame rate or parity across hardware.

Python tooling supports asset generation, inventory and validation. Exports are integrated into Godot; Python is a development dependency, not an ordinary gameplay requirement. Assets, scripts, raw source reports and unapproved visuals remain private.

[Technical overview](README.md) · [World architecture](world-architecture.md) · [Verification and limits](verification-and-roadmap.md)
