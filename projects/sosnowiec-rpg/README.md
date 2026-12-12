# SOSNOWIEC RPG engineering notes

[Case study](../../case-studies/sosnowiec-rpg.md) · [Recruitment portfolio](../../recruitment/game-development.md)

The audited gamemode sits on MTA:SA. Server Lua handles persistent game state and decisions; client Lua handles input, streaming, rendering and browser integration. Shared Lua declares configuration and data contracts. The separate database and model archives were inspected independently of the resource manifest.

```mermaid
flowchart LR
    Player["Player or editor"] --> Client["Client Lua / CEF"]
    Client --> Server["Server validation and gameplay"]
    Server --> Store["Persistent state / SQL"]
    Server --> World["World entities and scene snapshots"]
    Packs["Versioned content packs"] --> Client
    World --> Client
```

| Read about | Evidence |
| --- | --- |
| [DevStudio world editor](devstudio-world-editor.md) | Editing, revision checks, preview, publication and recovery. |
| [Gameplay systems](gameplay-systems.md) | Character progression, interactions and world activities. |
| [Multiplayer and persistence](multiplayer-and-persistence.md) | Request boundaries, durable records and recovery. |
| [Database architecture](database-architecture.md) | Ordered migrations, transactional write paths and operation recovery. |
| [Vehicle systems](vehicle-systems.md) | Persistent ownership, vehicle state and the sweeper activity. |
| [Mobile and social systems](mobile-and-social-systems.md) | In-game communication, photos, social state and economy integration. |
| [UI and CEF integration](ui-and-cef-integration.md) | Browser lifecycle, Lua bridge and known runtime limits. |
| [Technical art](technical-art.md) | Catalogs, authored scene layouts and asset integration without ownership assumptions. |
| [Verification](verification.md) | Reproduced checks, older observations and missing runtime evidence. |

These notes are original descriptions of a private audit, not a distribution of code, game assets, database contents or configurations.
