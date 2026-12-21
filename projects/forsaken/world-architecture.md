# FORSAKEN: world architecture

A Waygate should bring the player into a new place and leave the old encounter behind. A house should open as a physical space, not as a teleport marker. FORSAKEN uses separate scene ownership and reusable world parts so new destinations and interiors can be added without rewriting combat or travel.

| Location | Role in the documented build |
| --- | --- |
| Ashenhold | Capital sanctuary, physical building access and future RPG hub |
| Ashenwild Outskirts | Foundation for an exploration region |
| Blackmere | Frozen citadel and Frost Warden encounter |

## Waygates and scene ownership

The location registry maps stable destination identifiers to scene references, arrival points, respawn markers and location-specific rules. Physical Waygate interactions apply distance, line-of-sight and combat restrictions before travel. The destination interface operates on registry entries rather than hard-coding every route in the portal.

A travel request loads scene resources asynchronously, activates the destination on the main thread and validates the arrival point. Relevant player state, including health, stamina and cooldowns, is transferred on supported transitions. Completion restores player control and applies the destination context; Ashenhold’s safe-zone rules restrict combat and set exploration behavior. The documented travel path includes previous-location recovery when activation cannot complete. Scene and audio ownership matter because an old encounter must not continue driving the new location after travel.

```mermaid
flowchart TD
    A["Physical Waygate interaction"] --> B["Eligibility and destination selection"]
    B --> C["Location registry"]
    C --> D["Asynchronous resource load"]
    D --> E["Main-thread activation and arrival validation"]
    E --> F["Apply location rules and restore control"]
    E --> G["Recover previous location if travel cannot complete"]
```

The earlier v0.5.0A.2 + HF1 owner session exercised **Ashenhold → Ashenwild → Blackmere → Ashenhold**. The v0.5.0B.2 material-stage review documents the Ashenhold–Blackmere leg separately. [The evidence ledger](verification-and-roadmap.md#evidence-ledger) tracks travel, failure-path and graphical-stability coverage by build.

## Physical building access

The modular city kit gives buildings different layouts without a bespoke asset for every street. The v0.5.0B.2 inventory documents 30 integrated buildings, 13 archetypes and 56 reusable modules, with 27 door entrances, 31 moving leaves and three permanently open buildings. Hinges move the physical leaves, and closing checks for obstructions. Once the doorway opens, the player steps into ground-floor geometry.

Full runtime traversal of all 30 buildings remains open. The 210 semantic preparation markers designate future roles and points of interest; they are not populated NPCs or implemented merchant, dialogue, schedule or quest systems.

[Technical overview](README.md) · [Art and materials](technical-art.md) · [Verification and limits](verification-and-roadmap.md)

## City and scenery production by milestone

| Scope | Documented inventory |
| --- | --- |
| B.1 architecture | 56 reusable modules, 13 archetypes, 30 furnished buildings, 27 entrances, 31 moving door leaves |
| B.3 furnishing | 98 furnishing models, 472 placements and seven specialized market stalls in the city inventory |
| B.4 monumental architecture | 53 monumental models, eight defensive towers, seven royal interiors, about 482.6 m of walls and a 33.75 m citadel |
| B.5 / B.5.2 landscape | 36 vegetation models in B.5; 18,324 3D grass blades, 1,527 clusters, 366 distant trees and 59,520 outer-landscape triangles in B.5.2 |
| B.6 distant landscape | 48 sectors; visibility and grouped rendering described in [performance engineering](performance-engineering.md) |

Ashenhold, Ashenwild Outskirts and Blackmere Frozen Citadel remain distinct. Storm at Dusk uses a custom sky panorama, wet materials, dynamic fog and atmosphere, fire, smoke, sparks and interior lighting. Layered mountains and forests are distant scenery, not promised accessible regions. Selected interiors, stairs, wall traversal and Waygate travel appear in earlier owner evidence; the inventory does not imply exhaustive acceptance of every building or route. See [NPC navigation](npc-systems.md) for the separate geometry-derived grid.

## Atmosphere and environment passes

I built the Waygate around validated arrivals so the lighting and geometry of a new region don't decide gameplay state. An earlier local route completed the three-region loop and restored movement; a portal clip by itself doesn't prove successful travel. Separately, BLACK WORLD's prepared geometry pass adds architecture, fortifications and world detail. Its **71 new meshes** are a package inventory, not evidence that the C.1.7.1 world is installed. [World clock, weather and GI](dynamic-world-systems.md) · [Current acceptance](verification-and-roadmap.md#december-17-baseline-and-update-status).

### Join the conversation

Follow FORSAKEN’s combat, equipment and world updates, or share feedback on the [official WIZZARD Interactive Discord](https://discord.gg/K6xVHGqWfK).
