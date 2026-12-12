# Game UI/UX

I design and implement HUDs, menus and contextual interfaces that make game state readable. I can take an existing design into the game, connect it to gameplay and trace UI defects back to their data or interaction path. Available for paid international remote work with written, asynchronous communication.

**[Email Kamil](mailto:chmielowskikamil7@gmail.com)** · Discord: `unclewizzard_` · [All GameDev services](game-development.md)

## Imperial Vehicle HUD: telemetry and readable states

Drivers need speed, RPM, gear and fuel at a glance. The interface maps telemetry and ignition or warning signals into distinct instrument states, keeping rendering separate from vehicle logic. The public browser exhibit demonstrates the presentation independently of the private FiveM integration.

**[Try the interactive Vehicle HUD](https://chm-interactive-showcase-kamil-cde9.vercel.app/lab/vehicle-hud)** · [Read the telemetry and NUI case study](../case-studies/vehicle-hud.md)

## Imperial Fire Department: feedback for a physical sequence

Dispatch, tools, objectives and intervention summaries guide the player through a rescue. The interface reflects observed changes to the situation; it does not declare a transfer complete just because an animation played. The approved showcase records a local solo scenario, not multiplayer acceptance.

[Watch the 3:28 showcase](https://www.youtube.com/watch?v=sCjpi1mm2Hg) · [See the rescue and NUI integration](../case-studies/emergency-response.md)

## WIZZARD Drive: live browser instrumentation

Simulation and instrument presentation run as separate concerns. The interface gives the player feedback while traffic and rendering keep updating. [Play on the WIZZARD home page](https://chm-interactive-showcase-kamil-cde9.vercel.app/) · [Rendering comparison](https://chm-interactive-showcase-kamil-cde9.vercel.app/work/chm-drive) · [Read the TypeScript/React case study](../case-studies/wizzard-drive.md)

## SOSNOWIEC RPG: browser interfaces inside a game

The private audit traced browser creation, readiness and retries, and Lua bridges for in-game interfaces. This is embedded Chromium, not a separate web game. [CEF integration and verification limits](../projects/sosnowiec-rpg/ui-and-cef-integration.md).

## FORSAKEN: combat feedback inside the game

![Frost Warden Phase 2 with player and boss health bars, ability cooldowns and a blue ground telegraph](../assets/evidence/forsaken/forsaken-frost-warden-phase-2.png)

Player vitality and endurance, boss health and phase, ability icons with cooldowns, and contextual controls stay in view. The preparation label and ground ring connect the HUD with a threat in the scene. This is the in-development interface inside FORSAKEN, not final production UI or a new responsiveness test. [See both encounter captures](../projects/forsaken/visual-showcase.md#d-gameplay--boss-encounters).

## Start with one paid UI flow

A useful pilot is one HUD feed, contextual panel or menu with clearly defined input and game states. I scope how it behaves with normal, unavailable or stale data and verify the agreed states with your target layout and input method.

[Email chmielowskikamil7@gmail.com](mailto:chmielowskikamil7@gmail.com) · [Web Game Development](web-game-development.md) · [Portfolio](../README.md)

The [FORSAKEN C.1.1 item architecture](../projects/forsaken/rpg-item-systems.md) provides another source-level example: inventory, equipment and merchant flows validate revision, ownership and capacity before changing local state. Those interfaces are not yet runtime-accepted; the existing combat HUD captures are separate evidence.
