# FORSAKEN: technical art and animation

Make the sword meet the target the player can see, then make the world around the fight reusable. FORSAKEN’s character and environment pipelines answer those two problems with rigs tied to gameplay and a modular city kit.

## Character Modeling, Rigging & GLB Animation

![Armored FORSAKEN knight holding a two-handed sword with fire along the blade](../../assets/evidence/forsaken/forsaken-knight-fireblade.png)

*Development capture showing the armor silhouette, weapon placement and in-engine fire; the still does not establish rig or deformation quality.* [Full showcase](visual-showcase.md).

[From character rig to contact pose](#from-character-rig-to-contact-pose) is the gameplay part of the asset pipeline. For the Knight and Warden, the project record describes geometry, UVs, skinning, material authoring, skeletal clips and their GLB import into Godot. The 26-bone and 40-clip counts apply to each character asset, not the full game animation inventory.

A GLB can carry the mesh, skin and clips together. In a browser integration, the next check would be its loading, material appearance and clip playback in the actual renderer, against the agreed geometry and texture budgets. These FORSAKEN assets are not published or verified in Three.js.

## From character rig to contact pose

The Forsaken Knight and Frost Warden each have a documented 26-bone rig and 40 embedded clips per character GLB. Geometry, UVs, skinning, materials, animation and validation form one production workflow that also brings original weapon models and environment geometry into Godot. AI-assisted and procedural production contribute to that inventory; it is not a record of what one person made by hand.

Foot placement anchors to the ground in world space: inverse kinematics, leg constraints and pelvis adjustment keep feet from floating through changes in height. A separate arm and wrist pass corrects the grip for two-handed actions. The physics clock evaluates the final pose before gameplay samples the blade. Physics still owns character movement; blending and the shader-driven cloak make that movement read clearly without changing the combat rules. See [final-pose contact](gameplay-systems.md#final-pose-weapon-contact).

## Environment materials and reusable geometry

![Timber and stone storefronts, street stalls and lanterns in Ashenhold’s commercial district](../../assets/evidence/forsaken/forsaken-ashenhold-market.png)

[See the council square and furnished interior in the gallery](visual-showcase.md#a-world-building--environment-design).

| Inventory item | Documented v0.5.0B.2 |
| --- | ---: |
| Architectural PBR materials | 27 |
| Unique texture maps | 52 |
| Maximum architectural texture resolution | 2048 × 2048 |
| UV-improved meshes | 136 |
| Dedicated interior floor finishes | 7 |
| Reusable architectural modules | 56 |

Reusable material sets let multiple modules share textures while preserving visual continuity. The kit includes 22 base-color, 15 normal and 15 packed occlusion/roughness/metallic maps. UV changes align grain, tile direction and scale across timber, roofs and floors. The kit combines reusable façades, roof sections, doors, arches, windows and interior surfaces. In the [physical building integration](world-architecture.md#physical-building-access), hinge leaves move separately from the shell and check obstructions before closing. The counts are documented inventory, not manual-authorship counts or performance benchmarks.

## Real-time atmosphere and effect budgets

Blackmere layers snowfall, fog, mist, frost and warm fire around the encounter. Godot shaders and particles cover cloth motion, blade ribbons, weapons, telegraphs and impacts. Low, Medium and High settings adjust effect budgets; availability of presets does not prove a particular frame rate or parity across hardware.

Python tooling supports asset generation, inventory and validation. Exports are integrated into Godot; Python is a development dependency, not an ordinary gameplay requirement. Assets, scripts, raw source reports and unapproved visuals remain private.

[Technical overview](README.md) · [World architecture](world-architecture.md) · [Verification and limits](verification-and-roadmap.md)
