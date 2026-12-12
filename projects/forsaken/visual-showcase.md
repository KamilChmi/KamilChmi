# FORSAKEN — Gameplay & Development Showcase

**Original third-person dark fantasy action RPG · Godot .NET / C# · In development**

Eight in-engine screenshots supplied by Kamil Chmielowski, dated December 12, 2026 by their original filenames. The exact build is not confirmed. These are development captures, not release media or a fresh gameplay test.

[Technical case study](../../case-studies/forsaken.md) · [Engineering notes](README.md) · [Recruitment portfolio](../../recruitment/game-development.md)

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

[Combat architecture and encounter phases](gameplay-systems.md#frost-warden) explains the underlying systems. These captures show two phases, not Phase 3, and do not test hit detection, response times, animation responsiveness, balance or performance. The source project and unapproved assets and recordings remain private.
