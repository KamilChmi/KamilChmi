# FORSAKEN: gameplay systems

## Final-pose weapon contact

C# gameplay states govern attack windup, active windows and recovery. Animation presents those phases, but a swing event alone does not grant damage. During an active window, physics queries sample the moving blade between consecutive poses. The endpoints come from the evaluated skeleton after procedural rig adjustments, so the visual blade and collision sampling refer to the same pose. Each attack tracks registered targets to prevent unintended repeat damage when collision queries overlap. Directional defense rules then determine outcomes such as blocking, parrying or staggering.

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

Ability input arrives as events rather than as an unrestricted stream of actions. A bounded queue and one pending action allow a legitimate follow-up during a committed move. Duplicate protection and controlled replacement keep input bursts from multiplying actions. Stamina, cooldown and timing are revalidated when execution becomes possible. Pause, death and scene transition clear pending actions. Tracing makes it possible to distinguish received input from an action waiting, replaced or rejected.

Editable configurations describe damage, stamina, cooldown, timing, movement, targeting and collision behavior. Execution connects those rules to the ability animation, visual effects, audio and HUD.

| Ability | Documented role |
| --- | --- |
| Shadow Lunge | Committed forward thrust that closes distance |
| Reaping Arc | Wide sweep covering nearby targets |
| Ironbreaker | Descending strike that can break a frontal guard |
| Forsaken Wrath | Ranged spectral crescent with projectile collision |

## Frost Warden

The boss uses configurable tactical heuristics: reaction timing, distance-based choices, guard, parry, evasion, attack recovery and stamina. Guardian is the opening phase, Frozen Wrath increases pressure, and Eternal Winter is the final escalation. The report documents Training, Standard and Veteran profiles and five special abilities: Executioner's Advance, Blacksteel Rupture, Warden's Judgment, Glacial Pursuit and Eternal Winter. These are authored decisions, not machine learning.

Arena entry triggers an approximately 23.5-second real-time introduction; victory triggers an approximately 24-second conclusion. These timings come from the implementation report, not a new benchmark. Both sequences use in-engine cameras and character poses. Victory follows gameplay resolution and captures encounter statistics, with a choice to restart or return to Ashenhold.

## Presentation

The HUD reports health, stamina, phases, ability cooldowns and availability, target lock and contextual interactions. Persistent settings cover graphics, audio, input sensitivity, window modes and difficulty. Combat feedback uses weapon trails, blade ribbons, telegraphs, spectral projectiles, impacts and scalable particles. Fire and frost are presentation effects, not a completed elemental damage system. Owned audio follows encounter and phase changes and has explicit cleanup on transitions.

[Technical overview](README.md) · [Verification and limits](verification-and-roadmap.md)
