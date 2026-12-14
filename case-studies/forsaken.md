# FORSAKEN

**Original standalone action RPG for Windows PC, in pre-alpha.** The Godot .NET/C# project expanded beyond the boss encounter into city navigation, citizens, dialogue and an initial item economy. C.1 HF1 and C.1.1 remain historical milestones. **Later development reports:** Equipment and merchant workflows, BLACK FORGE armor, HUMAN MOTION, Forward+/Vulkan rendering, and the Ashenhold, Ashenwild, and Blackmere passes are documented through reported package 0.5.0C.1.5.1.1. Installation and full runtime acceptance are not implied. [Later equipment and world case study](../projects/forsaken/equipment-and-world-evolution.md).

[Citizens and navigation](../projects/forsaken/npc-systems.md) · [RPG item architecture](../projects/forsaken/rpg-item-systems.md) · [Performance engineering](../projects/forsaken/performance-engineering.md)

**Original third-person dark fantasy action RPG · Godot .NET / C# · Windows PC**  
**WIZZARD Interactive · In development · Documented baseline: v0.5.0B.2 ASTRA**

Leave the sanctuary of Ashenhold, cross the Ashenwild Outskirts, and face the Frost Warden in Blackmere’s frozen citadel. In FORSAKEN, a committed attack carries through its swing, a well-timed defense can change the exchange, and the animated blade determines what the swing can actually touch. The encounter’s camera, sound and effects respond to events in the scene, from entering the arena to defeating the boss and returning to the hub.

## Engineering highlights

**Make the next input count without cutting an attack short.** The combat state machine controls windup, active hit windows and recovery. A bounded input queue and one pending action keep the next move available; stamina, cooldowns and timing are checked again before it fires. Within the hit window, physics queries sweep between consecutive positions of the blade after skeletal and grip corrections. Per-attack tracking prevents duplicate damage from overlapping samples. [See the combat pipeline](../projects/forsaken/gameplay-systems.md#final-pose-weapon-contact).

**Build an encounter that earns its cinematic payoff.** Four player abilities let the player close distance, sweep nearby targets, break a frontal guard or send a projectile. The Frost Warden escalates through three health-driven phases and five special abilities; its tactical controller considers distance, defense, recovery and stamina. Arena entry hands off to an in-engine introduction, then returns control. Victory records the result and offers an encounter restart or a return to Ashenhold. [Meet the Frost Warden](../projects/forsaken/gameplay-systems.md#frost-warden).

**Make the hub expandable and the build recoverable.** Ashenhold is the future capital hub, Ashenwild is an exploration region, and Blackmere houses the encounter. The location registry supports asynchronous Waygate travel and validated arrivals. The city kit combines 56 reusable modules and 13 building archetypes with PBR materials, hinged doors and accessible ground-floor geometry. The original knight and Warden use documented 26-bone rigs with 40 embedded clips per character GLB. A separate PowerShell pipeline validates patch manifests and rolls back a failed update. [World architecture](../projects/forsaken/world-architecture.md) · [Character modeling, rigging and GLB](../projects/forsaken/technical-art.md#character-modeling-rigging--glb-animation) · [Materials and modular geometry](../projects/forsaken/technical-art.md#environment-materials-and-reusable-geometry) · [Patch pipeline](../projects/forsaken/development-infrastructure.md).

## Selected visual evidence

**Frost Warden in play:** [Full three-phase fight](https://youtu.be/r5luXX3pOuk) · [20 HP highlight from the same run](https://www.youtube.com/shorts/4gOMYCCvqSc). The recording demonstrates the three visible phase states, fire and frost effects, sword combat, attack telegraphs and the combat HUD through a completed victory. The implementation’s hit sampling and decision logic are explained above; the clip is not a test of those internals or evidence of any later build’s acceptance.

**Watch the development footage:** [Exploring Ashenhold](https://youtu.be/E1isOMbNfB4) · [NPC Dialogue & Weapon Shop](https://youtu.be/6Cz6QfX5p_A) · [Video scope and supporting notes](../projects/forsaken/visual-showcase.md#gameplay-videos).

![Timber and stone storefronts, street stalls and lanterns in Ashenhold’s commercial district](../assets/evidence/forsaken/forsaken-ashenhold-market.png)

**World construction.** The commercial street shows how paving, stalls and repeated architectural pieces meet at player scale. [World and environment design](../projects/forsaken/world-architecture.md) · [Environment and character technical art](../projects/forsaken/technical-art.md).

![Frost Warden Phase 2 with player and boss health bars, ability cooldowns and a blue ground telegraph](../assets/evidence/forsaken/forsaken-frost-warden-phase-2.png)

**Combat presentation.** Frozen Wrath shows the boss phase, a visible ground telegraph and ability cooldowns together. [Gameplay systems](../projects/forsaken/gameplay-systems.md) · [All eight development captures](../projects/forsaken/visual-showcase.md). Capture date December 12, 2026; exact build not confirmed. These stills do not independently verify combat mechanics or performance.

## Evidence and contribution

Kamil Chmielowski directs the game, sets gameplay and acceptance criteria, integrates changes and reviews local builds. The project uses AI-assisted engineering and procedural asset production. The development inventory describes the work integrated into the game, not sole manual authorship of every asset or line.

Earlier owner gameplay showed the three-location Waygate loop on v0.5.0A.2 + HF1. A v0.5.0B.2 owner review documents travel between Ashenhold and Blackmere and a preliminary look at the new materials. The [verification ledger and RPG roadmap](../projects/forsaken/verification-and-roadmap.md) separate those runs from the documented inventory, incomplete progression systems and open acceptance checks. No new runtime run was performed for this portfolio update. FORSAKEN is unreleased.

The game source, assets and unapproved recordings remain private. For public C# code and reproducible test evidence, inspect the independently built [WIZZARD Combat Framework](../engineering-samples/wizzard-combat-framework/README.md).

[Explore the FORSAKEN engineering notes](../projects/forsaken/README.md)

**Working on something similar?** [C# gameplay or Godot integration help](../services/game-development.md#gameplay-systems-in-c-and-godot) · [Contact](https://chm-interactive-showcase-kamil-cde9.vercel.app/contact)

## From boss prototype to RPG architecture

Selected city activities and dialogue are owner observations scoped to C.1 HF1. The C.1.1 audit describes an additional weapon merchant, item identity across purchase, equip, drop and pickup, and a revision-checked local ownership ledger. The candidate encountered a failed update and rollback on the owner machine, so these are source-level results, not gameplay acceptance. B.6 performance measurements predate these NPC and item stages.

The supplied technical audit reports reconstructing the B.1 HF3 baseline and ten successive packages through C.1.1, with no detected manifest hash mismatches. This portfolio review did not rerun that reconstruction. The [evidence ledger](../projects/forsaken/verification-and-roadmap.md) records the version-scoped inventory and what has not been validated.
