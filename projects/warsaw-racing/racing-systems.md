# WARSAW RACING: racing, opponents and drift

A car near the finish line has not necessarily finished the race. It may have arrived from the wrong direction or skipped a gate. The event layer scores what happens on the route, whether the vehicle is driven by the player or by a computer-controlled opponent.

## Server-sampled race progression

The CP10 event data defines six regular events across circuits, sprints and a time trial, plus four drift entries. Route, lap count, allowed classes and computer-controlled participation are event parameters. Before reserving a grid slot the server checks the active owned car, current driver, availability and class, which comes from power-to-mass and a bounded grip factor.

The lifecycle reserves the grid, checks transfer and wheel support, counts down, samples the race, reports results and handles the return. The finish is based on server time and ordered progress:

1. Sweep the segment between consecutive vehicle-root samples against the next checkpoint plane. A valid crossing respects direction, width and height.
2. Advance only through accepted gates. A wrong-way, missed or premature finish does not substitute for the expected gate. Reject discontinuous movement and invalid finish timing.
3. Project the vehicle on the route interval between accepted checkpoints rather than the nearest road anywhere in the map. Rank finishers by time and running entrants by gates and progress.

Event completion, rewards and personal bests follow server-generated results. Practice or invalid results do not award currency. The profile path rechecks ownership, includes transaction receipts and keeps an unconfirmed outcome separate from success. Return and cleanup handle cancelled or lost vehicles and remove the computer-controlled entrants. There is one active event per server and one human participant per event; no multi-human race queue was established.

## Heuristic opponents using the same vehicle model

An opponent looks farther ahead as its speed climbs. It estimates upcoming curvature and braking distance, then reads nearby participants and raycasts to hold position, brake or make a bounded lane adjustment. It requests steering and pedals instead of setting the car’s transform. The shared solver generates motion, so a computer-controlled car must pass the same gates as the player to make progress.

Recovery can target the former side of a missed gate, brake, reverse and realign after a stall. Unrecoverable conditions produce a retirement rather than guaranteed completion. The opponents use rule-based driving logic. The presence of route data and recovery logic does not establish finish rates.

## Drift is judged separately from whether the car can slide

The handling layer permits a controlled slide; the event scorer uses planar slip angle, forward motion, yaw, ground contact and position on the marked course. A brief candidate period must become a sustained valid slide. New route distance has a high-water mark to prevent repeatedly earning points on the same segment.

Points depend on angle, speed, line and control. Controlled transitions and one-time inside/outside clipping bonuses can build a multiplier. A clean straightening can bank a combo, while spinouts, collisions, lost contact or serious route violations trigger grace, partial banking, penalties or a lost chain as appropriate. Competitive drift entries apply class, performance-index and drivetrain restrictions.

Earlier Stage 02.1.1 recording reviews describe a partial race with three computer-controlled cars and one drift practice finish. [Verification](verification.md) separates those observations from the CP10 code paths and the untested modes, recovery paths, live payouts and persistence.

The [December 12 post-workshop segment](https://youtu.be/z03YUEdWXWU?t=158) shows local slides, a separate visual example from the [showcase](gameplay-showcase.md). It does not verify competitive scoring or a completed race against computer-controlled opponents.

[Project overview](README.md) · [Vehicle physics](vehicle-physics.md) · [Verification](verification.md)

### Join the conversation

Share feedback on WARSAW RACING and follow its next development update in the [official WIZZARD Interactive Discord](https://discord.gg/K6xVHGqWfK).
