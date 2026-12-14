# WARSAW RACING: Gameplay & Workshop Showcase

**Roblox / Luau · Edited local development gameplay · December 12, 2026 · 3:05**

[<img src="../../assets/evidence/warsaw-racing/warsaw-racing-showcase-cover.webp" alt="AI-generated WARSAW RACING promotional artwork: blue sedan drifting, with workshop UI and vehicle telemetry" width="720">](https://youtu.be/z03YUEdWXWU)

*Promotional artwork inspired by the project. Watch the actual recorded gameplay below.* AI-generated cover, not an in-engine screenshot.

[Watch the Gameplay & Tuning Showcase on YouTube](https://youtu.be/z03YUEdWXWU). The recorded showcase is available on YouTube. Its exact playable place revision has not been established; the separate CP10 audit documents implementation, not the identity of this build.

**YouTube Short:** [I Built Car Physics in Roblox](https://www.youtube.com/shorts/alv5yXP1n0g) shows drift, acceleration and a close-up of the recorded HUD. It is a promotional cut of real gameplay, not additional physics or benchmark verification.

## Chapter guide

Approximate chapter ranges checked against the edited local export.

| Jump to | Approximate range | What to look for |
| --- | --- | --- |
| [Motor Gallery](https://youtu.be/z03YUEdWXWU?t=0) | 00:00–00:29 | Vehicle selection and first drive |
| [City driving](https://youtu.be/z03YUEdWXWU?t=30) | 00:30–01:08 | Switching cars and driving through intersections |
| [Driving and telemetry](https://youtu.be/z03YUEdWXWU?t=70) | 01:10–01:46 | Acceleration, changing gears and the vehicle HUD |
| [Workshop entry](https://youtu.be/z03YUEdWXWU?t=110) | 01:50–02:10 | Selecting the Ardent S6 and driving it into the workshop |
| [Vehicle customization](https://youtu.be/z03YUEdWXWU?t=131) | 02:11–02:37 | Comparing options, installing parts and the displayed credit balance |
| [Post-workshop drive](https://youtu.be/z03YUEdWXWU?t=158) | 02:38–03:05 | Returning to the street, accelerating and drifting |

## Motor Gallery and the driving HUD

The showcase covers the WIZZARD Motor Gallery, with entries for Pikuś 650, Żubr 1500, Sokół GTI and Ardent S6. The interface pairs 3D previews with configured model specifications and groups garage, dealership and Fleet Lab development controls. The car selection is followed by contextual driver-door interaction and third-person driving. On the road, the speed, gear and RPM display follows the drive, including changes of gear, braking and reverse movement. Slides are presented with tire smoke and marks before the car straightens out.

The figures in the gallery are configured targets. An edited drive does not measure acceleration, braking distance, grip or top speed, and a visible control does not validate dealership, repair, damage, export or QA functions. The separate [CP10 vehicle physics notes](vehicle-physics.md#from-input-to-wheel-forces) document Ackermann steering, torque curves, drivetrain, wheel contact, suspension, surface grip and combined tire-force limits.

## Urban environment

The driving sequence moves through multi-lane streets and marked intersections with pedestrian crossings, pavements, trees, street lighting, residential and commercial buildings, and high-rises. The Motor Gallery and the WIZZARD Performance workshop sit in that driveable environment. The footage is not an exhaustive city tour or a verification of indoor access. The [world and navigation notes](world-and-navigation.md) distinguish driveable geometry from preview road topology and the inactive legacy GPS path.

## WIZZARD Performance workshop

The showcase follows the Ardent S6 into a physical service bay. A contextual interaction opens the workshop, where the 3D vehicle preview, parts categories, descriptions, comparison values and camera controls share one view. Examples shown include the 2.5 I5 Turbo, High Flow Air Filter, Reinforced Cooling, Race / Adjustable transmission, Limited Slip differential, Drift suspension, Mesh / Cross wheels, Track Splitter and Stage 2 Lightweight Package. The suspension comparison presents setup values such as ride height and spring parameters; they are not physical measurements.

The sequence shows local installation feedback and the on-screen Studio balance changing from 1,000,000 to 961,630 credits before the player closes the interface and returns to driving. This connects vehicle configuration, preview and contextual UI to the same local play session. It does not isolate a handling change caused by an individual part. The [CP10 workshop implementation](vehicle-physics.md#workshop-and-tuning) separately documents compatibility, ownership and revision checks, the parked-state installation gate and recovery attempts. The [fleet and profile notes](multiplayer-and-persistence.md) describe what would require separate hosted verification.

## What this evidence supports

- **December 12 showcase:** local, edited vehicle selection, urban driving and a workshop interaction sequence; not uninterrupted acceptance.
- **Historical owner footage:** earlier AI race and drift practice observations; separate from this showcase and CP10.
- **CP10 source inspection:** vehicle simulation, racing and drift scoring, fleet and workshop architecture. The original place, scripts, assets and other recordings remain private.

No new evidence is claimed for completed AI races, competitive results or drift scoring, matchmaking, multi-human sessions, save/rejoin, production spend or payout, purchase atomicity or rollback, damage and repair acceptance, every tuning modifier, metropolitan GPS, exhaustive traversal, frame rate, real-world dynamics correlation or release readiness. See the [verification ledger](verification.md).

[Project case study](../../case-studies/warsaw-racing.md) · [Engineering notes](README.md) · [Game development recruitment](../../recruitment/game-development.md)

## Further public gameplay

[Car Physics Short](https://www.youtube.com/shorts/alv5yXP1n0g) · [Car Tuning Short](https://www.youtube.com/shorts/_uK5S2a5PwM) · [Motor Gallery and MERIDIAN development notes](automotive-world.md). The clips show separate local sessions, not full native acceptance of the later urban systems.
