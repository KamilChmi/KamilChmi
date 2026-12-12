# Gameplay systems

[Engineering notes](README.md) · [Multiplayer and persistence](multiplayer-and-persistence.md)

The server owns a job’s lifecycle. For the cleanup activity, it starts or restores the run, checks proximity and target state, records progress, and settles the reward through persistent job state. The reward is credited only after the operation is accepted. Activity-specific reputation is separate from the wallet.

Story modules load and save progression and drive NPC dialogue, timed objectives and choices. Other inspected modules connect residential, service and work locations to player identity. Coal work has distinct shifts, cargo and destinations; the sweeper is a separate [vehicle activity](vehicle-systems.md).

Scope: implemented and traced in the declared resource, not a fresh run of the jobs, complete narrative, inventory, employment, organizations or progression features. Prior owner evidence covered login, spawn and starter vehicle, not every system listed here.
