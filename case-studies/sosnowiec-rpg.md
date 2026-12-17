# SOSNOWIEC RPG: tools and persistence for a shared game world

**MTA:SA · Lua · MariaDB · Embedded Chromium · Private source audit of 05.5.6.18**

The challenge was to give both players and world builders reliable ways to change shared state. Players need vehicles and progression to outlast the session. Builders need to edit a scene without replacing a published version accidentally. A browser interface should not need to own either decision.

| Technical problem | What the inspected implementation does |
| --- | --- |
| Allow editing without overwriting someone else’s work | [DevStudio](../projects/sosnowiec-rpg/devstudio-world-editor.md) separates editable scenes, permission checks, revisions, reservations and publication snapshots. |
| Keep money, ownership and world entities consistent | [Game backend](../projects/sosnowiec-rpg/database-architecture.md) uses transaction boundaries and persisted operation records in selected flows. [Vehicle systems](../projects/sosnowiec-rpg/vehicle-systems.md) reconcile durable records with game entities. |
| Put rich tools and social interfaces inside a game | [CEF integration](../projects/sosnowiec-rpg/ui-and-cef-integration.md) bridges game state to Lua and HTML/CSS/JavaScript interfaces. [Content packages](../projects/sosnowiec-rpg/technical-art.md) bring model, texture and collision resources into scenes. |

The audit reproduced archive and manifest checks and inspected active resource declarations and call paths. It did not rerun MTA, execute the database migrations or test two simultaneous editors. Earlier owner reports are labeled separately. I directed development, integrated the systems, and tested the project. Implementation used AI assistance. The host platform, base game and third-party assets are not claimed as original work.

[Engineering notes](../projects/sosnowiec-rpg/README.md) · [Verification](../projects/sosnowiec-rpg/verification.md) · [Game tools services](../services/game-tools-development.md) · [Game backend services](../services/game-backend-development.md)
