# Game Backend Development

Integrate or repair one persistent gameplay flow: ownership, inventory, economy settlement or recovery after an interrupted action. I focus on how the game and database agree on the result, rather than promising production scale without measurements.

- **Persistent state and database integration:** schema changes, save/load, ownership rules and initialization checks. [Sosnowiec RPG database architecture](../projects/sosnowiec-rpg/database-architecture.md).
- **Transactional gameplay:** server validation, recorded operation outcomes and recovery when the result of a write is uncertain. [Multiplayer and persistence](../projects/sosnowiec-rpg/multiplayer-and-persistence.md).
- **Client/server integration and diagnosis:** follow readiness and session progression rather than assuming a running process is ready. [WIZZARD4S server engineering](../projects/wizzard4s/server-architecture.md).

A paid pilot starts with one operation, one data boundary and agreed success and failure cases. Remote collaboration is written and asynchronous. Useme invoicing may be an option for an agreed milestone, subject to agreed terms.

[Email Kamil](mailto:chmielowskikamil7@gmail.com) · [GameDev portfolio](../recruitment/game-development.md)
