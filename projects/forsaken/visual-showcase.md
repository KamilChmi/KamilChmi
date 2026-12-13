# FORSAKEN — Gameplay & Development Showcase

**Original third-person dark fantasy action RPG · Godot .NET / C# · In development**

Eight in-engine screenshots supplied by Kamil Chmielowski, dated December 12, 2026 by their original filenames. The exact build is not confirmed. These are development captures, not release media or a fresh gameplay test.

[Technical case study](../../case-studies/forsaken.md) · [Engineering notes](README.md) · [Recruitment portfolio](../../recruitment/game-development.md)

## Gameplay videos

These recordings show local development gameplay from an unreleased project. They are separate from the eight stills below and do not establish an exact build or C.1.1 runtime acceptance. YouTube’s custom thumbnails are AI-assisted promotional artwork, not frames from the recordings.

### Frost Warden — complete three-phase fight

[Watch the full encounter](https://youtu.be/r5luXX3pOuk) · [Watch the 20 HP Short](https://www.youtube.com/shorts/4gOMYCCvqSc). The recording follows **The Guardian**, **Frozen Wrath** and **Eternal Winter**, with third-person sword combat, fire and frost effects, attack telegraphs, changing health and resource bars, and visible ability and cooldown feedback. The encounter ends in victory with **20 HP** remaining. The Short is an edit of the same encounter, not a second run.

The published edit uses original FORSAKEN compositions re-rendered with newly synthesized instruments; combat effects were reconstructed from the project’s original sound assets. [Combat implementation and verification limits](gameplay-systems.md#frost-warden). The footage doesn’t identify an exact build or independently validate hit detection, balance or performance.

### FORSAKEN — The First Waygate

[Watch the Waygate Short](https://www.youtube.com/shorts/7pCk1lMOiac). This vertical gameplay excerpt shows Ashenhold's Waygate, dialogue with its custodian and the destination choices. It does not show a completed teleport.

### FORSAKEN — Building a Medieval City for My Own RPG

[Watch the Medieval Town Short](https://www.youtube.com/shorts/X8GY75XgRTc). Authentic in-engine Ashenhold footage moves from a furnished room past the Council and the glowing Waygate, then looks back over the town from the ramparts. The edit uses AM Puck synthetic English narration. It shows a local development environment, not a finished city or a completed teleport.

### FORSAKEN — My RPG Finally Has an Inventory System

[Watch the Equipment Short](https://www.youtube.com/shorts/BPjibJPuXlY). The in-engine clip shows drag-and-drop item movement and sorting in the inventory, an overview of equipped gear, and Arms & Steel merchant dialogue and weapon stat comparisons in Ashenhold. It does not show a completed purchase or equipment swap, or establish that inventory persists between sessions. See the [RPG item systems notes](rpg-item-systems.md) for separate implementation evidence.

### FORSAKEN — Exploring Ashenhold | Godot 3D RPG

[Watch Exploring Ashenhold on YouTube](https://youtu.be/E1isOMbNfB4). A third-person walkthrough shows the modular city environment at player scale: streets, structures, and the Waygate area. See the [world architecture notes](world-architecture.md) for what has separately been documented and tested.

### FORSAKEN — NPC Dialogue & Weapon Shop | Godot RPG

[Watch NPC Dialogue & Weapon Shop on YouTube](https://youtu.be/6Cz6QfX5p_A). A weapons merchant opens the shop interface; the player browses swords and their displayed stats, then opens a separate NPC dialogue near the Waygate. See the [NPC systems](npc-systems.md) and [item engineering notes](rpg-item-systems.md). The recording does not show a completed purchase or validate equipment persistence, progression, or multiplayer.

**YouTube Short:** [Building an RPG Weapon Shop in Godot](https://www.youtube.com/shorts/CXrHChE6EGE) is a vertical excerpt of the merchant interface. Use the full recording above for context; neither demonstrates a completed purchase.

## A. World building & environment design

### Ashenhold commercial district

![Armored player on an Ashenhold market street lined by timber-and-stone buildings, stalls and lanterns](../../assets/evidence/forsaken/forsaken-ashenhold-market.png)

Timber framing, masonry, stalls and irregular rooflines give the street its shape. Paving, lanterns and market frontage connect the buildings at player scale.

### Ashen Council

![The stone Ashen Council facade with repeated arched windows and red banners across a paved square](../../assets/evidence/forsaken/forsaken-ashenhold-council.png)

The arched windows, stone facade and flanking timber buildings frame a civic square with a distinct focal point.

### Furnished building interior

![Stone-floored Ashenhold interior with arched windows, shelving, tables, chairs and a rug](../../assets/evidence/forsaken/forsaken-building-interior.png)

Furniture and shelving break up an otherwise open stone room, while the window and floor materials distinguish the interior from the street.

These are selected parts of a developing city, not a fully populated Ashenhold. See [world architecture](world-architecture.md) and [materials and reusable geometry](technical-art.md#environment-materials-and-reusable-geometry) for the modular production approach.

## B. World travel & locations

### Ashenhold Waygate

![The player faces a blue-green Waygate in Ashenhold, with a choose-destination prompt beneath the character](../../assets/evidence/forsaken/forsaken-ashenhold-waygate.png)

A luminous gateway stands out from the surrounding timber buildings. The contextual prompt communicates how to begin choosing a destination; the capture does not show the menu opening or travel completing.

### Blackmere castle

![The Blackmere Waygate glowing beside the player in front of a fortified castle gate and braziers](../../assets/evidence/forsaken/forsaken-blackmere-castle.png)

The same visual language anchors the gate against a darker courtyard and a fortified stone entrance. Earlier, version-scoped travel evidence is recorded in the [verification ledger](verification-and-roadmap.md) and [world architecture](world-architecture.md).

## C. Character modeling & technical art

### Knight and fireblade

![Close view of the knight’s layered dark armor and two-handed sword with orange flames along the blade](../../assets/evidence/forsaken/forsaken-knight-fireblade.png)

The close-up shows the armored silhouette, metal surfaces, how the sword sits in the hands, and orange fire against cool stone. The static frame does not establish topology, deformation or animation quality. [Character integration, rigs and animation](technical-art.md#character-modeling-rigging--glb-animation) documents the separate implementation evidence and credits owner direction, integration, procedural production and AI assistance.

## D. Gameplay & boss encounters

### Frost Warden — Phase 1 / The Guardian

![The player approaches the Frost Warden in a torch-lit arena; both health displays and the Phase 1 label are visible](../../assets/evidence/forsaken/forsaken-frost-warden-phase-1.png)

The third-person approach shows player vitality and endurance, the boss’s health bar and phase label, four ability icons and the contextual target-lock instruction.

### Frost Warden — Phase 2 / Frozen Wrath

![The Phase 2 Frost Warden and player with a flaming sword inside a blue circular attack warning, with ability cooldown timers visible](../../assets/evidence/forsaken/forsaken-frost-warden-phase-2.png)

The preparation label and blue ground ring telegraph an attack. Player and boss bars, ability cooldown numbers and contextual combat controls stay visible during the exchange.

[Combat architecture and encounter phases](gameplay-systems.md#frost-warden) explains the underlying systems. The stills remain limited to the first two phases; [the complete recording](#frost-warden--complete-three-phase-fight) separately shows Phase 3. Neither the stills nor the video are a test of hit detection, response times, animation responsiveness, balance or performance. The source project and unapproved assets and recordings remain private.
