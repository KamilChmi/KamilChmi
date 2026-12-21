# FORSAKEN: technical art and animation

Make the sword meet the target the player can see, then make the world around the fight reusable. FORSAKEN’s character and environment pipelines answer those two problems with rigs tied to gameplay and a modular city kit.

## Character Modeling, Rigging & GLB Animation

![Armored FORSAKEN knight holding a two-handed sword with fire along the blade](../../assets/evidence/forsaken/forsaken-knight-fireblade.png)

*Development capture showing the armor silhouette, weapon placement and in-engine fire; the still does not establish rig or deformation quality.* [Full showcase](visual-showcase.md).

[From character rig to contact pose](#from-character-rig-to-contact-pose) is the gameplay part of the asset pipeline. For the Knight and Warden, the project record describes geometry, UVs, skinning, material authoring, skeletal clips and their GLB import into Godot. The 26-bone and 40-clip counts apply to each character asset, not the full game animation inventory.

A GLB can carry the mesh, skin and clips together. In a browser integration, the next check would be its loading, material appearance and clip playback in the actual renderer, against the agreed geometry and texture budgets. These FORSAKEN assets are not published or verified in Three.js.

## From character rig to contact pose

The Forsaken Knight and Frost Warden each have a documented 26-bone rig and 40 embedded clips per character GLB. Geometry, UVs, skinning, materials, animation and validation form one production workflow that also brings original weapon models and environment geometry into Godot. The inventory includes procedural production and is not a record of what one person made by hand.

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

## Animation and later production scope

Skeletal tracks use quaternion interpolation and blending; foot placement anchors contact in world space with pelvis correction. Ground IK and two-handed grip corrections feed the final pose used by physics-synchronized blade sampling. The cloak presentation uses a shader. Procedural animation is not motion capture.

The NPC library uses documented 26-bone rigs with 24 clips each, separate from the earlier Knight/Warden assets. The C.1.1 candidate documents 14 redesigned NPC models (678,434 triangles across the library, six shared 2048² PBR atlas maps), and six new weapon-and-sheath pairs (17,472 triangles). These are version-specific audit counts; assets combine procedural production, review and manual integration. Runtime and artistic acceptance remain pending. [City inventory](world-architecture.md) · [Item attachment and weapon parameters](rpg-item-systems.md)

## BLACK FORGE asset accounting

I use a 26-bone rig as a fitting contract. A mesh identity, variant, item entry, icon, UV/material variant, and generated Godot import are different things. The reported **60 mesh identities** cover a library and do not imply sole manual authorship. The **24 armor elements, 15 jewelry elements and 39 icons** describe separate asset types. For shoulders and cloaks I iterate on geometry, attachment offsets and weights rather than masking clipping in a showcase. [BLACK FORGE scope and footage](black-forge.md).

### Join the conversation

Follow FORSAKEN’s combat, equipment and world updates, or share feedback on the [official WIZZARD Interactive Discord](https://discord.gg/K6xVHGqWfK).
