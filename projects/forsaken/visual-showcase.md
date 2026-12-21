# FORSAKEN — Gameplay & Development Showcase

**Original third-person dark fantasy action RPG · Godot .NET / C# · In development**

I captured these eight screenshots during development on December 12, 2026. They show the game at that point; the exact build is unknown.

[Technical case study](../../case-studies/forsaken.md) · [Engineering notes](README.md) · [Recruitment portfolio](../../recruitment/game-development.md)

## Gameplay videos

These are local development recordings. The linked frames are sampled from actual gameplay, not YouTube's promotional artwork. An edited recording establishes the interactions visible in that run, not an exact build or later runtime acceptance.

### Frost Warden — complete three-phase fight

[<img src="../../assets/evidence/forsaken/frost-warden-phase-two-gameplay.webp" alt="FORSAKEN: Frost Warden and player in close combat, with a circular attack cue and the ability HUD" width="720">](https://youtu.be/r5luXX3pOuk)

[Watch the full encounter](https://youtu.be/r5luXX3pOuk) · [Watch the 20 HP Short](https://www.youtube.com/shorts/4gOMYCCvqSc). The recording follows **The Guardian**, **Frozen Wrath** and **Eternal Winter**, with third-person sword combat, fire and frost effects, attack telegraphs, changing health and resource bars, and visible ability and cooldown feedback. The encounter ends in victory with **20 HP** remaining. The Short is an edit of the same encounter, not a second run.

The published edit uses original FORSAKEN compositions re-rendered with newly synthesized instruments; combat effects were reconstructed from the project’s original sound assets. [Combat implementation and verification limits](gameplay-systems.md#frost-warden). The footage doesn’t identify an exact build or independently validate hit detection, balance or performance.

### FORSAKEN — The First Waygate

[Watch the Waygate Short](https://www.youtube.com/shorts/7pCk1lMOiac). This vertical gameplay excerpt shows Ashenhold's Waygate, dialogue with its custodian and the destination choices. It does not show a completed teleport.

### FORSAKEN — Building a Medieval City for My Own RPG

[Watch the Medieval Town Short](https://www.youtube.com/shorts/X8GY75XgRTc). Authentic in-engine Ashenhold footage moves from a furnished room past the Council and the glowing Waygate, then looks back over the town from the ramparts. It shows a local development environment, not a finished city or a completed teleport.

### FORSAKEN — Inventory & Equipment

[<img src="../../assets/evidence/forsaken/equipment-v4-loadout.webp" alt="Equipment V4: character preview with gear slots, item icons, and visible stats" width="300">](https://www.youtube.com/shorts/wIWVmmwS5jA)

[Equipment V4 Short](https://www.youtube.com/shorts/wIWVmmwS5jA). This Short shows local inventory and equipment interactions. It does not establish a completed purchase, equipment retention, or an exact installed build. [Item systems notes](rpg-item-systems.md) · [Later equipment and world work](equipment-and-world-evolution.md)

### FORSAKEN — Exploring Ashenhold | Godot 3D RPG

[<img src="../../assets/evidence/forsaken/ashenhold-market-approach.webp" alt="Ashenhold at player scale: the market street with stalls, nearby buildings, and the Waygate" width="720">](https://youtu.be/E1isOMbNfB4)

[Watch Exploring Ashenhold on YouTube](https://youtu.be/E1isOMbNfB4). A third-person walkthrough shows the modular city environment at player scale: streets, structures, and the Waygate area. See the [world architecture notes](world-architecture.md) for what has separately been documented and tested.

### FORSAKEN — NPC Dialogue & Weapon Shop | Godot RPG

[<img src="../../assets/evidence/forsaken/weapon-shop-steel-claymore.webp" alt="Weapon Shop development capture: Steel Claymore preview and weapon statistics" width="300">](https://www.youtube.com/shorts/CXrHChE6EGE)

[Watch NPC Dialogue & Weapon Shop on YouTube](https://youtu.be/6Cz6QfX5p_A). A weapons merchant opens the shop interface; the player browses swords and their displayed stats, then opens a separate NPC dialogue near the Waygate. See the [NPC systems](npc-systems.md) and [item engineering notes](rpg-item-systems.md). The recording does not show a completed purchase or validate equipment persistence, progression, or multiplayer.

**YouTube Short:** [Building an RPG Weapon Shop in Godot](https://www.youtube.com/shorts/CXrHChE6EGE) is a vertical excerpt of the merchant interface. Use the full recording above for context; neither demonstrates a completed purchase.

### Ashenhold after dark

<img src="../../assets/evidence/forsaken/ashenhold-night-street.webp" alt="Ashenhold at night: lanterns light the street, and the HUD reads Night / Clear" width="720">

*Local capture dated December 17. I cropped the desktop border; the lighting and HUD are unchanged. This frame shows nighttime architecture and one clear-weather state. It doesn't show a day-to-night transition, weather changing, or acceptance of BLACK WORLD HF2.* [Day/night and weather implementation](dynamic-world-systems.md)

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

A luminous gateway stands out from the surrounding timber buildings. The interaction hint shows how to start choosing a destination. This frame does not show the menu opening or the player reaching another area.

### Blackmere castle

![The Blackmere Waygate glowing beside the player in front of a fortified castle gate and braziers](../../assets/evidence/forsaken/forsaken-blackmere-castle.png)

The same visual language anchors the gate against a darker courtyard and a fortified stone entrance. Earlier, version-scoped travel evidence is recorded in the [verification ledger](verification-and-roadmap.md) and [world architecture](world-architecture.md).

## C. Character modeling & technical art

### Knight and fireblade

![Close view of the knight’s layered dark armor and two-handed sword with orange flames along the blade](../../assets/evidence/forsaken/forsaken-knight-fireblade.png)

The close-up shows the armored silhouette, metal surfaces, how the sword sits in the hands, and orange fire against cool stone. The static frame does not establish topology, deformation or animation quality. [Character integration, rigs and animation](technical-art.md#character-modeling-rigging--glb-animation) documents the separate implementation evidence and distinguishes my direction and integration work from the asset production workflow.

## D. Gameplay & boss encounters

### Frost Warden — Phase 1 / The Guardian

![The player approaches the Frost Warden in a torch-lit arena; both health displays and the Phase 1 label are visible](../../assets/evidence/forsaken/forsaken-frost-warden-phase-1.png)

The third-person approach shows player vitality and endurance, the boss’s health bar and phase label, four ability icons and the contextual target-lock instruction.

### Frost Warden — Phase 2 / Frozen Wrath

![The Phase 2 Frost Warden and player with a flaming sword inside a blue circular attack warning, with ability cooldown timers visible](../../assets/evidence/forsaken/forsaken-frost-warden-phase-2.png)

The preparation label and blue ground ring telegraph an attack. Player and boss bars, ability cooldown numbers and contextual combat controls stay visible during the exchange.

[Combat architecture and encounter phases](gameplay-systems.md#frost-warden) explains the underlying systems. The stills remain limited to the first two phases; [the complete recording](#frost-warden--complete-three-phase-fight) separately shows Phase 3. Neither the stills nor the video are a test of hit detection, response times, animation responsiveness, balance or performance. The source project and unapproved assets and recordings remain private.

### Join the conversation

I share FORSAKEN gameplay and development notes in the [official WIZZARD Interactive Discord](https://discord.gg/K6xVHGqWfK); you’re welcome to ask questions or give feedback.
