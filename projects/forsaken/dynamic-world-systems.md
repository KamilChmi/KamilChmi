# FORSAKEN: making the world change over time

[FORSAKEN case study](../../case-studies/forsaken.md) · [World architecture](world-architecture.md) · [Performance engineering](performance-engineering.md)

I wanted Ashenhold, Ashenwild, and Blackmere to look distinct in play without treating time of day as a different level. The development work separates shared world time, regional weather, and the rendering budgets that make the combination usable.

| System | Reported design | What remains to verify |
| --- | --- | --- |
| World clock | A full in-game day takes **48 real minutes** at the normal rate (2 real minutes per in-game hour). The clock interpolates **12 lighting configurations**, drives independent sun and moon positions and city lighting, persists time, and can be accelerated for development. | Longer playthroughs, time restoration, and smooth transitions across regions under representative settings. |
| Regional weather | Clear, overcast, rain, fog, and storm, with regional snow. Blended transitions drive cloud cover, wind, fog, lightning and wet surfaces that dry over time. | Cloud quality, lighting consistency, and the actual visual match to the selected weather state in each region. |
| Graphics integration | Vulkan Forward+ is the main path, with Compatibility kept as an alternative. The development reports cover PBR materials, AgX, TAA, SSAO, SSIL profiles, reflection probes, and atmosphere shaders. | Compatibility is not feature parity. Renderer and profile combinations need runtime checks; shader material validation is not visual acceptance. |
| Local GI | **4 VoxelGI regions:** Ashenhold City, Ashenhold Citadel, Ashenwild, and Blackmere. Bake selectively and reuse valid results instead of processing every region on every change. | Validate invalidation, region transitions, resulting illumination, and CPU/GPU cost independently. |

## Three regions, one travel system

Ashenhold is the built-up hub, Ashenwild the forest route, and Blackmere the cold stronghold and encounter region. Waygates separate travel requests, scene loading, and destination checks. An earlier local session documented Ashenhold → Ashenwild → Blackmere → Ashenhold with movement restored; that doesn't verify every arrival, current build, or networked travel. The separate level-banded farming route is planned.

![The development capture of Ashenhold's Waygate, player character and HUD](../../assets/evidence/forsaken/forsaken-ashenhold-waygate.png)

*Actual earlier development capture. It doesn't establish the new weather system, four completed GI bakes, or the BLACK WORLD update's appearance.*

The prepared BLACK WORLD work reports **71 new architectural/environment meshes** and a **4,421-file** managed target. Those are reported package and manifest counts. A later recovery verified the restored 4,421-file baseline, not how the meshes look in play, performance, or a finished capital.

### Join the conversation

I share FORSAKEN gameplay and development notes in the [official WIZZARD Interactive Discord](https://discord.gg/K6xVHGqWfK); you’re welcome to ask questions or give feedback.
