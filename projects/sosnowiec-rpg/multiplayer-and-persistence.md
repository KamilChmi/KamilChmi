# Multiplayer boundaries and persistence

[Engineering notes](README.md) · [Database architecture](database-architecture.md)

Clients request actions; server handlers check authenticated session and game state before allowing the inspected operations. A transient game entity is not the persistent record. Vehicles, scene revisions, job status and balances each have durable identities; callbacks must still belong to the relevant session before updating its presentation.

- **Competing edits:** compare project and object revisions, use reservations while editing and reject conflicting mutations.
- **Competing ownership or financial actions:** selected transactions lock records, verify ownership and terms, and record a durable outcome alongside the state change.
- **Interrupted callback:** query the operation’s stored outcome before acknowledging or clearing an active intent rather than treating an unanswered write as a failed write.

These safeguards are specific to the traced paths. They are not a claim of comprehensive anti-cheat, tested concurrent throughput or multiplayer acceptance.
