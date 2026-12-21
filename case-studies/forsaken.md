# FORSAKEN: building a dark fantasy RPG and keeping its builds recoverable

**Godot .NET / C# · Blender · Vulkan Forward+ · Windows PC · Pre-alpha**

I started with a character and a boss fight. Once a swing had to follow the blade on screen and the player had to carry equipment and state between locations, the work stopped being just an encounter. I had to design the rules, connect them to animation and art, and find a way to update the game without breaking my last working build.

[Watch the Frost Warden fight](https://youtu.be/r5luXX3pOuk) · [Engineering index](../projects/forsaken/README.md) · [PIPELINE 4.0 case study](../projects/forsaken/pipeline-4.md)

[<img src="../assets/evidence/forsaken/frost-warden-phase-two-gameplay.webp" alt="FORSAKEN: Frost Warden and player in close combat, with a circular attack cue and the ability HUD" width="720">](https://youtu.be/r5luXX3pOuk)

*Actual gameplay from an earlier development recording. It is not a BLACK WORLD HF2 capture. The recorded fight reaches all three phases and ends in a victory with 20 HP.*

## Engineering highlights

| Design problem | What I worked on | What the evidence supports |
| --- | --- | --- |
| Combat should respond without canceling a committed swing | Buffer the next action, check stamina and cooldowns again before executing, and sweep the blade between sampled final animation poses. Deduplicate hits within an attack. | The recording shows telegraphs, abilities, and an encounter victory. It doesn't independently verify individual hit rules or every animation. [C# combat](../projects/forsaken/gameplay-systems.md#final-pose-weapon-contact) |
| The camera and armor need to follow the player, not fight them | Use collision-aware third-person distance, improve walk/run/sprint transitions and foot contact, and fit equipment and cloth to the character's rig. | A 26-bone rig and attachment/weight revisions are documented. Exact fit, movement quality and occlusion still need wider testing. [Motion and technical art](../projects/forsaken/technical-art.md) |
| Equipment should be understandable before a purchase | Design a 15-slot character loadout, separate ownership from presentation, and let the player inspect and try on 3D items without committing a transaction. | Equipment and merchant clips show local interactions. They don't demonstrate every item, a completed purchase, or persistence after restart. [RPG systems](../projects/forsaken/rpg-item-systems.md) · [BLACK FORGE](../projects/forsaken/black-forge.md) |
| Three regions need to share a world clock without looking the same | Develop Ashenhold, Ashenwild, and Blackmere around Waygate travel, then separate time of day, weather, local GI, and rendering profiles. | Earlier local travel and scene captures establish specific interactions. The reported clock and weather features still need visual and performance validation across regions. [Dynamic world](../projects/forsaken/dynamic-world-systems.md) |
| A bad update must not erase a usable build | Validate the baseline and delta by hash, reuse imports and C# builds when inputs allow it, and keep stage-level diagnostics and rollback. | A recorded C.1.5 failure was followed by restoration of the 4,164-file C.1.4 baseline. This does not certify the current HF2 installer. [PIPELINE 4.0](../projects/forsaken/pipeline-4.md) |

## Selected visual evidence

[<img src="../assets/evidence/forsaken/ashenhold-night-street.webp" alt="Ashenhold night development capture with practical lighting and a local Night / Clear HUD" width="720">](../projects/forsaken/visual-showcase.md#ashenhold-after-dark)

I used the [Ashenhold walkthrough](https://youtu.be/E1isOMbNfB4) to show the city at player scale. The separate nighttime capture shows one lighting state, not a weather transition or acceptance of the later HF2 installer.

| Interaction | What to look for |
| --- | --- |
| [Frost Warden combat](https://youtu.be/r5luXX3pOuk) | Telegraphs, changing cooldowns, phase transitions, and the recorded victory. |
| [Equipment V4](https://www.youtube.com/shorts/wIWVmmwS5jA) | Character preview, slot layout, and item stats. |
| [Weapon Shop](https://www.youtube.com/shorts/CXrHChE6EGE) | A sword preview and readable item stats. Not a completed purchase or persistence test. |

[More gameplay frames and capture notes](../projects/forsaken/visual-showcase.md)

## From boss prototype to RPG architecture

I took the project from an encounter prototype through BLACK FORGE equipment, a three-region world, Forward+ lighting, time of day and weather, and a transactional update workflow. The December history reports **three equipment families, 24 armor elements, 15 jewelry elements, 39 icons, and 60 mesh identities**. It also reports an earlier BLACK WORLD package with **71 new meshes** and a **4,421-file** managed target. Identities, variants, item definitions, managed files, and source code aren't interchangeable measures.

[Full development chronology](../projects/forsaken/equipment-and-world-evolution.md#development-chronology) · [Asset accounting](../projects/forsaken/black-forge.md) · [Verification ledger](../projects/forsaken/verification-and-roadmap.md)

## Evidence and contribution

I direct the game, set gameplay and acceptance criteria, integrate changes, and review local builds. I review the procedural asset pipeline and check how the results fit in-game. Asset counts describe what is in the build, not what I made by hand. This portfolio doesn't distribute the game source, art assets, or private logs.

**[Latest installed checkpoint: C180](../projects/forsaken/verification-and-roadmap.md#december-19-installed-baseline).** C181 installation and in-game acceptance are still open.

**December 18 recovery:** My Windows recovery run restored BLACK WORLD HF2 (0.5.0C.1.7.1), verified all 4,421 managed files, and completed asset import and C# compilation. The HUMAN REBORN candidate failed final validation when Godot rewrote generated import metadata. I prepared a focused installer fix; the corrected install and character gameplay still need testing. Stable 60 FPS, production readiness, and a Steam release are not established. [Current evidence](../projects/forsaken/verification-and-roadmap.md#december-17-baseline-and-update-status).

I share boss fights and world-building playtests as I develop FORSAKEN. [Subscribe on YouTube for the next update](https://www.youtube.com/@wizzardinteractive).

### Join the conversation

Follow FORSAKEN’s combat, equipment and world updates, or share feedback on the [official WIZZARD Interactive Discord](https://discord.gg/K6xVHGqWfK).
