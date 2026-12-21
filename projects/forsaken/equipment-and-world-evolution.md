# FORSAKEN — Equipment, character motion, and world evolution

[Project notes](README.md) · [Gameplay evidence](visual-showcase.md#gameplay-videos) · [Development infrastructure](development-infrastructure.md)

FORSAKEN is a Windows PC pre-alpha RPG in Godot .NET/C#. Steam is the distribution target, not a release. C.1.7.1 BLACK WORLD HF2 is the verified restored local baseline after a later rollback. This does not establish gameplay acceptance. The C.1.5.1.1 material below is historical. Milestones below come from separate reports and should not be read as a single accepted build.


![Player in Ashenhold’s stone market with lit stalls and the in-game HUD](../../assets/evidence/forsaken/forsaken-ashenhold-lighting-review.webp)

*Cropped frame from the owner’s Lighting Reborn II review. This is the before state for the next lighting pass.*

## Equipment and item systems

The inventory work adds drag-and-drop, sorting, six bags, a larger character panel, 3D equipment previews, and stat comparisons. The item system separates ownership from visual equipment attachment and prepares save migration; the footage does not establish migration or persistence. BLACK FORGE IV–VII develops Ironbound, Ashen Vanguard, and Obsidian Sovereign armor families, helmets, shoulders, cloaks, and jewelry. The reported inventory includes 24 armor items, 15 jewelry items, 39 icons, and a library with 60 mesh identities compatible with the 26-bone rig. The library includes variants and generated assets, not 60 unique hand-modeled meshes. The workflow includes Blender, steel/leather/fabric PBR materials, high-to-low detail projection, and skeletal fitting.

THE FINAL FORGE connects a rebuilt merchant and physical trading station to seven reported displayed equipment models, inspection, rotating and zoomable previews, character fitting, and cached equipment assets. The Showcase camera adds orbit, FOV, and HUD controls. Public shop footage shows browsing and stats, not completed purchases. [Item engineering](rpg-item-systems.md) · [Technical art](technical-art.md)

## Motion and character integration

HUMAN MOTION CP2 revises walk, run, sprint, step timing, foot locking and IK, animation transitions, and third-person camera collisions. Multi-angle review reported 484 samples, not 484 separate animations. CHARACTER REBORN reports changes to 16 GLBs, roughly 8–10% narrower shoulder armor, rebuilt cloak geometry, and revised materials for 14 NPC models. The work targets compatibility with the existing UVs, weights, moves, and equipment. Full anatomical reconstruction and realistic locomotion remain open goals.

## Rendering and three locations

GRAPHICS REVOLUTION moves the reported default from Compatibility/OpenGL to Forward+/Vulkan, retaining Compatibility as fallback. It integrates TAA, SSAO, SSIL, a physically modeled sky, reflections, tiered shadows, and rendering presets. Tonemapping moved from filmic settings toward AgX. The reported material pass adds 8 procedural ground families (24 maps) and 17 photographic Poly Haven families (51 maps), with 76 material bindings. The photographic textures are third-party assets, distinct from original procedural work.

| Area | Reported development scope |
| --- | --- |
| Ashenhold | All 13 building types revised; seven market stalls; walls and castle surroundings; 232 curb segments and 9,396 paving elements; entrance and lighting improvements across 30 interiors. |
| Ashenwild | 155 vegetation objects revised; 110 undergrowth clusters and 48 distant trees added; rock, ruin, terrain, and landscape work with MultiMesh vegetation grouping. |
| Blackmere | 14 rock formations, revised citadel surroundings, cold lighting and sky work, and less fog around the architecture. |

LIGHTING REBORN I and II revise 58 light sources and 30 lit interiors, add six local reflection probes, and adjust sky radiance, SSIL, PCSS on higher settings, AgX, exposure, and post-processing. Interior lighting fades in and out; each region has its own treatment. The owner still flagged dark characters and hard shadows. LIGHTING REBORN III is the next checkpoint, not a completed result.

## Scoped performance work

The reported MultiMesh pass reduced rendering objects from 206 to 125 in its affected scope (39.3%); the affected facade shader dropped from 7 to 4 texture samples (42.9%). Further work adjusts LOD and 76 visibility ranges, disables shadow casting on 58 decorative objects, and tunes shadow distances, active lights, and reflection-probe updates. These counts do not imply the same gain in FPS. The reported target manifest grew from 3,269 to 4,164 entries (+895), including generated assets, variants and tooling, not 895 separately modeled or verified installed assets. [Version-scoped performance](performance-engineering.md)

## Development chronology

| Milestone | What I worked on | Where to inspect it |
| --- | --- | --- |
| A/B foundations | Third-person control and camera, state-driven C# combat, boss behavior, regional travel, and early patch tools. | [Gameplay](gameplay-systems.md) · [World](world-architecture.md) |
| BLACK FORGE I–III | Shape a gear library around the character with PBR, rigging, and attachment fitting. | [Technical art](technical-art.md) |
| BLACK FORGE IV–VII | Define original families and icons; refine fit, geometry and materials; add merchant display, inspection, and non-committing try-on. | [BLACK FORGE](black-forge.md) · [Items](rpg-item-systems.md) |
| REALISM and Graphics Revolution | Locomotion, camera spherecast, collision proxies, terrain revisions, and Forward+ integration. | [Gameplay](gameplay-systems.md) · [Dynamic world](dynamic-world-systems.md) |
| C.1.4–C.1.5 and Lighting Reborn | Expand architecture and environments; revise character/armor integration, lighting profiles, sky, and VoxelGI. Separate failed installs and rollback from graphics changes. | [PIPELINE 4.0](pipeline-4.md) · [Verification](verification-and-roadmap.md) |
| WORLD SOUL through C.1.6.3 | Add the world clock, region-aware weather, wet surfaces, lightning, capital architecture, and persistent update tooling. | [Time and weather](dynamic-world-systems.md) · [Build engineering](pipeline-4.md) |
| C.1.7 ETERNAL DARKNESS | Integrate the world and atmosphere pass. I reviewed an actual local night-city recording; it isn't a complete acceptance test. | [Evidence ledger](verification-and-roadmap.md#december-17-baseline-and-update-status) |
| C.1.7.1 BLACK WORLD HF2 | Prepare the next architectural update and installer recovery. Original package inspection found 71 new OBJ meshes and the target manifest reports 4,421 managed files. | [Preflight and recovery](pipeline-4.md#where-recovery-mattered). A subsequent Windows recovery verified this restored baseline. |

### Join the conversation

Follow FORSAKEN’s combat, equipment and world updates, or share feedback on the [official WIZZARD Interactive Discord](https://discord.gg/K6xVHGqWfK).
