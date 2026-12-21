# WARSAW RACING: Gameplay & Workshop Showcase

**Roblox / Luau · Edited local development gameplay · December 12, 2026 · 3:05**

[<img src="../../assets/evidence/warsaw-racing/motor-gallery-price-gate.webp" alt="WARSAW RACING: Ardent S6 in Motor Gallery with specifications, price, balance, and the insufficient funds state" width="720">](https://youtu.be/tvYAvAOxSMk)

[Watch the standalone Motor Gallery showcase](https://youtu.be/tvYAvAOxSMk). The 58,000 CR Ardent S6 is shown against 50,000 CR available; the UI blocks the purchase and displays the shortfall. That's one local example of price eligibility, not proof of purchase persistence.

[Watch the full Gameplay & Tuning Showcase](https://youtu.be/z03YUEdWXWU). It's a separate local recording. Its exact playable place revision has not been established; the CP10 audit documents implementation, not the identity of this build.

**YouTube Short:** [I Built Car Physics in Roblox](https://www.youtube.com/shorts/alv5yXP1n0g) shows drift and acceleration with a close-up of the recorded HUD. It is not a controlled physics test.

## Chapter guide

| Sequence | What to look for |
| --- | --- |
| Motor Gallery | Vehicle selection and first drive |
| City driving and telemetry | Changing gears, acceleration, and the live vehicle HUD |
| Workshop entry | Selecting the Ardent S6 and driving it into the service bay |
| Vehicle customization | Comparing options, installing parts, and the displayed credit balance |
| Post-workshop drive | Returning to the street, accelerating, and drifting |

## Motor Gallery and the driving HUD

The showcase covers the WIZZARD Motor Gallery, with entries for Pikuś 650, Żubr 1500, Sokół GTI and Ardent S6. The interface pairs 3D previews with configured model specifications and groups garage, dealership and Fleet Lab development controls. The car selection is followed by contextual driver-door interaction and third-person driving. On the road, the speed, gear and RPM display follows the drive, including changes of gear, braking and reverse movement. Slides are presented with tire smoke and marks before the car straightens out.

The figures in the gallery are configured targets. An edited drive does not measure acceleration, braking distance, grip or top speed, and a visible control does not validate dealership, repair, damage, export or QA functions. The separate [CP10 vehicle physics notes](vehicle-physics.md#from-input-to-wheel-forces) document Ackermann steering, torque curves, drivetrain, wheel contact, suspension, surface grip and combined tire-force limits.

## Urban environment

The driving sequence moves through multi-lane streets and marked intersections with pedestrian crossings, pavements, trees, street lighting, residential and commercial buildings, and high-rises. The Motor Gallery and the WIZZARD Performance workshop sit in that driveable environment. The footage is not an exhaustive city tour or a verification of indoor access. The [world and navigation notes](world-and-navigation.md) distinguish driveable geometry from preview road topology and the inactive legacy GPS path.

## WIZZARD Performance workshop

[<img src="../../assets/evidence/warsaw-racing/workshop-parts-and-stats.webp" alt="Workshop gameplay: parts, vehicle preview and comparison values" width="720">](https://youtu.be/z03YUEdWXWU)

The showcase follows the Ardent S6 into a physical service bay. A contextual interaction opens the workshop, where the 3D vehicle preview, parts categories, descriptions, comparison values and camera controls share one view. Examples shown include the 2.5 I5 Turbo, High Flow Air Filter, Reinforced Cooling, Race / Adjustable transmission, Limited Slip differential, Drift suspension, Mesh / Cross wheels, Track Splitter and Stage 2 Lightweight Package. The suspension comparison presents setup values such as ride height and spring parameters; they are not physical measurements.

The sequence shows local installation feedback and the on-screen Studio balance changing from 1,000,000 to 961,630 credits before the player closes the interface and returns to driving. This connects vehicle configuration, preview and contextual UI to the same local play session. It does not isolate a handling change caused by an individual part. The [CP10 workshop implementation](vehicle-physics.md#workshop-and-tuning) separately documents compatibility, ownership and revision checks, the parked-state installation gate and recovery attempts. The [fleet and profile notes](multiplayer-and-persistence.md) describe what would require separate hosted verification.

## Driving and telemetry

[<img src="../../assets/evidence/warsaw-racing/local-drift-and-telemetry.webp" alt="Local driving sequence: car sliding with the speed and gear HUD visible" width="720">](https://youtu.be/z03YUEdWXWU)

The HUD displays the speed and gear while the car slides. This comes from the same tuning showcase. There is no matched before/after drive to isolate a tuning effect.

## MERIDIAN elevator and commercial interiors

<img src="../../assets/evidence/warsaw-racing/meridian-elevator-a.webp" alt="MERIDIAN Elevator A with current floor 2 Fashion Avenue and the destination controls" width="720">

<img src="../../assets/evidence/warsaw-racing/meridian-sport-technology-atrium.webp" alt="Player emerges into the Sport and Technology atrium in the same elevator recording" width="720">

In one local run, I opened Elevator A on **Floor 2 / Fashion Avenue**, selected **Floor 3 / Sport & Technology**, and walked into the destination atrium. The two images are from the same sequence, not independent tests. I cropped out the Roblox Studio chrome and player list. This does not verify all destinations, edge cases, or multiplayer.

<img src="../../assets/evidence/warsaw-racing/meridian-commercial-interiors.webp" alt="MERIDIAN commercial storefronts and concourse from a separate local walkthrough" width="720">

*Separate local architecture capture showing the storefronts and concourse. It does not show active store transactions. The raw development recordings remain private.*

## What this evidence supports

- **December 12 showcase:** local, edited vehicle selection, urban driving and a workshop interaction sequence; not uninterrupted acceptance.
- **Historical owner footage:** earlier race against computer-controlled opponents and drift practice observations; separate from this showcase and CP10.
- **CP10 source inspection:** vehicle simulation, racing and drift scoring, fleet and workshop architecture. The original place, scripts, assets and other recordings remain private.

No new evidence is claimed for completed races against computer-controlled opponents, competitive results or drift scoring, matchmaking, multi-human sessions, save/rejoin, production spend or payout, purchase atomicity or rollback, damage and repair acceptance, every tuning modifier, metropolitan GPS, exhaustive traversal, frame rate, real-world dynamics correlation or release readiness. See the [verification ledger](verification.md).

[Project case study](../../case-studies/warsaw-racing.md) · [Engineering notes](README.md) · [Game development recruitment](../../recruitment/game-development.md)

## Further public gameplay

[Car Physics Short](https://www.youtube.com/shorts/alv5yXP1n0g) · [Car Tuning Short](https://www.youtube.com/shorts/_uK5S2a5PwM) · [Motor Gallery and MERIDIAN development notes](automotive-world.md). The clips show separate local sessions, not full native acceptance of the later urban systems.

### Join the conversation

Follow WARSAW RACING’s vehicles, workshop and MERIDIAN updates on the [official WIZZARD Interactive Discord](https://discord.gg/K6xVHGqWfK).
