# FORSAKEN: gameplay systems

A delayed input should still feel responsive, a swing should hit what its animation reaches, and a cinematic should never leave the player fighting the camera. FORSAKEN solves those three problems with one rule: different systems can inform gameplay, but only the current encounter and combat states determine when they act.

## Final-pose weapon contact

Decide **when a hit is allowed** in C# and **where that hit can land** in physics. Gameplay states govern windup, active hit windows and recovery. During an active window, a sweep samples consecutive blade positions from the final skeletal pose, after grip and rig corrections. A sweep can touch the same target more than once, so each attack records which targets have already registered. Directional defense then resolves whether that contact lands, is blocked, is parried or staggers the defender.

```mermaid
flowchart TD
    A["Player input"] --> B["Local combat state"]
    B --> C["Final evaluated animation pose"]
    B --> D["Physics collision sampling during active windows"]
    C --> D
    D --> E["Per-attack hit registration"]
    E --> F["Damage and defense resolution"]
    F --> G["Visual, audio and HUD feedback"]
```

The example shows the blade path. Spectral projectiles have their own obstacle-aware collision behavior, and ground-based attacks resolve area hits separately. The player and enemy controllers are driven by gameplay physics; the animation follows movement and does not have unchecked authority over displacement.

The documented rules include a three-hit light chain, committed heavy attacks, weapon draw and sheath, directional dodge and invulnerability, directional guarding, timed parry, guard break, stagger and hit reactions. Health, stamina, cooldowns and target lock tie these states together. Interruption, death and encounter restart have explicit cleanup paths. These are local gameplay rules, not a claim about network authority.

## Input and ability data

Press the next ability during a committed move and it can wait without cutting the move short. Events enter a bounded queue with one pending action. Duplicate protection and controlled replacement prevent a burst of input from multiplying actions. When the current move releases control, the pending action must still pass stamina, cooldown and timing checks. Pause, death and scene transition clear pending actions. The trace distinguishes input received, waiting, replaced and rejected, giving a concrete way to debug a missed follow-up.

Editable configurations describe damage, stamina, cooldown, timing, movement, targeting and collision behavior. Execution connects those rules to the ability animation, visual effects, audio and HUD.

| Ability | Documented role |
| --- | --- |
| Shadow Lunge | Committed forward thrust that closes distance |
| Reaping Arc | Wide sweep covering nearby targets |
| Ironbreaker | Descending strike that can break a frontal guard |
| Forsaken Wrath | Ranged spectral crescent with projectile collision |

## Frost Warden

The Frost Warden changes how it fights as health falls: **Guardian** opens the duel, **Frozen Wrath** increases pressure, and **Eternal Winter** escalates the finale. The controller reads distance, stamina, defense and recovery before making authored choices such as attacking, guarding, parrying or evading. The documented encounter has Training, Standard and Veteran profiles and five specials: Executioner's Advance, Blacksteel Rupture, Warden's Judgment, Glacial Pursuit and Eternal Winter.

Arena entry triggers an approximately 23.5-second introduction that coordinates in-engine cameras, character poses and sound. At the end, control returns to the player for the fight. A resolved victory triggers an approximately 24-second conclusion, captures encounter statistics, and presents restart or return to Ashenhold. The sequences run in the same scene that hosts the fight; the timings are from the development report, not a new benchmark.

## Presentation

The HUD reports health, stamina, phases, ability cooldowns and availability, target lock and contextual interactions. Persistent settings cover graphics, audio, input sensitivity, window modes and difficulty. Combat feedback uses weapon trails, blade ribbons, telegraphs, spectral projectiles, impacts and scalable particles. Fire and frost are presentation effects, not a completed elemental damage system. Owned audio follows encounter and phase changes and has explicit cleanup on transitions.

[Technical overview](README.md) · [Verification and limits](verification-and-roadmap.md)

## Local game architecture

GameRoot coordinates world lifecycle, actors and core rules. Combat and interaction make decisions, physics applies movement and contact, animation supplies pose and presentation exposes camera, HUD and cinematic state. Environment, cinematics, NPCs and items are separate responsibilities; tests and production tools are kept outside the player-facing flow. The configured 60 Hz physics step does not make every subsystem deterministic. Rules are local to the single-player game, not a multiplayer server.

Light attacks chain in three stages. Heavy attacks retain windup, active and recovery commitment; pending input is validated against state, stamina and cooldown. Directional block, timed parry, guard break, stagger, hit reaction, hit-stop and dodge invulnerability use distinct rules. Weapon contact samples a blade volume between consecutive physics poses, with obstacle-aware queries and per-attack hit deduplication, not exact full-mesh collision.

The design includes Guardian, Frozen Wrath and Eternal Winter, five special boss abilities and four player abilities, with in-engine introduction and victory sequences. The public stills document phases 1 and 2 only. The C.1.1 equipment path feeds basic attack parameters and contact geometry from the selected item while leaving specials separately configured; see [item systems](rpg-item-systems.md) for runtime limits.

## Movement, camera, and gear integration

I added third-person zoom and obstacle handling to keep the character readable in narrow spaces. The reported fixes use a spherecast and authored camera-collision proxies, revised walk/run/sprint transitions and foot locking. Equipment attachment and adjusted weights keep armor and cloak meshes following the rig. These are implementation decisions, not a claim that every scene is free of occlusion, foot sliding, or clipping. [Rig and asset fitting](black-forge.md) · [Earlier local footage](visual-showcase.md).

### Join the conversation

See where I take FORSAKEN next, and discuss what you’d like to see in the [official WIZZARD Interactive Discord](https://discord.gg/K6xVHGqWfK).
