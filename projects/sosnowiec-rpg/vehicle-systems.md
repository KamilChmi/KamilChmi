# Vehicle systems: persistent identity and work fleets

[Engineering notes](README.md) · [Database architecture](database-architecture.md)

The server loads a durable vehicle record and reconciles it with a spawned MTA entity. Access and service flows connect ownership, stored state and the current entity. The inspected paths capture damage, mileage and fuel, support quote and service settlement, and handle towing and persistent appearance. Registry trading is feature-gated. Engine handling remains MTA/GTA, not a custom drivetrain or tire model.

**Sweeper activity.** The server owns the shift and work fleet assignment. The dynamic target logic uses vehicle location, heading and suitable bounds; state tracks which targets can count, and settlement is tied to eligible work. Restoration and cleanup are explicit, not inferred from the disappearance of a marker. This audit did not execute a full shift or prove payout behavior in a live multiplayer session.
