# WARSAW RACING: racing, AI and drift

## Server-sampled race progression

The CP10 event data defines six circuit, sprint or time-trial events and four drift entries. A server coordinator checks the active owned vehicle, current driver, availability and eligible performance class. A class is derived from the vehicle’s power-to-mass relationship and a bounded grip factor. Event configuration determines the route, laps, allowable classes and whether an event runs with AI.

The lifecycle reserves the grid, checks transfer and wheel support, counts down, samples the race, reports results and handles the return. The finish is based on server time and ordered progress:

1. Sweep the segment between consecutive vehicle-root samples against the next checkpoint plane. A valid crossing respects direction, width and height.
2. Advance only through accepted gates. A wrong-way, missed or premature finish does not substitute for the expected gate. Reject discontinuous movement and invalid finish timing.
3. Project the vehicle on the route interval between accepted checkpoints rather than the nearest road anywhere in the map. Rank finishers by time and running entrants by gates and progress.

Event completion, rewards and personal bests follow server-generated results. Practice or invalid results do not award currency. The profile path rechecks ownership, includes transaction receipts and keeps an unconfirmed outcome separate from success. Return and cleanup handle cancelled or lost vehicles and remove the event AI. There is one active event per server and one human participant per event; no multi-human race queue was established.

## Heuristic opponents using the same vehicle model

The AI follows a sampled route using a speed-dependent look-ahead point. It estimates upcoming curvature and braking distance, adjusts speed for turns and uses nearby participants and raycasts to decide whether to hold, brake or make a bounded lane adjustment. The controller returns driver requests instead of setting the car’s motion. The shared solver generates motion and the same checkpoint rules track AI and human entries.

Recovery can target the former side of a missed gate, brake, reverse and realign after a stall. Unrecoverable conditions produce a retirement rather than guaranteed completion. The logic is authored game AI, not machine learning or real autonomous driving. The presence of route data and recovery logic does not establish finish rates.

## Drift is judged separately from whether the car can slide

The handling layer permits a controlled slide; the event scorer uses planar slip angle, forward motion, yaw, ground contact and position on the marked course. A brief candidate period must become a sustained valid slide. New route distance has a high-water mark to prevent repeatedly earning points on the same segment.

Points depend on angle, speed, line and control. Controlled transitions and one-time inside/outside clipping bonuses can build a multiplier. A clean straightening can bank a combo, while respins, collisions, lost contact or serious route violations trigger grace, partial banking, penalties or a lost chain as appropriate. Competitive drift entries apply class, performance-index and drivetrain restrictions.

Earlier footage reviews describe a partial conventional race with three AI cars and one drift practice finish in Stage 02.1.1. The audit did not execute CP10 or verify every mode, AI recovery, live payouts or persistence.

[Project overview](README.md) · [Vehicle physics](vehicle-physics.md) · [Verification](verification.md)
