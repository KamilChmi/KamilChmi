# Web Game Development

I build and integrate browser gameplay, simulation, rendering and interactive game interfaces. I work in TypeScript and JavaScript with React, HTML, CSS and SVG; I use Node.js for tooling and automated tests. Based in Poland, available for paid international remote work with written, asynchronous communication.

**[Email me](mailto:chmielowskikamil7@gmail.com)** · Discord: `unclewizzard_` · [All GameDev services](game-development.md)

## WIZZARD Drive: simulation and SVG rendering

Nearby traffic used to lose its rear silhouette. A single procedural mesh replaced the incomplete sprite-and-polygon composition. Vehicles are transformed into camera space, clipped against the frustum before perspective projection, filtered by facing direction, and depth-sorted for SVG output. Independent traffic movement drives encounters; player simulation drives the live instruments.

[Play on the WIZZARD home page](https://chm-interactive-showcase-kamil-cde9.vercel.app/) · [Before/after rendering comparison](https://chm-interactive-showcase-kamil-cde9.vercel.app/work/chm-drive) · [Read the rendering case study](../case-studies/wizzard-drive.md)

The historical comparison captures a specific near-field fix. It does not establish performance across browsers, devices or GPUs.

## Public code and reproducible checks

- **TypeScript design:** [Hotel Booking Core source](../engineering-samples/hotel-booking-core/src/booking-core.ts) · [10-test CI](https://github.com/KamilChmi/KamilChmi/actions/runs/48791154956). This business-rules sample shows deterministic calculations, input validation and isolated Node.js testing. It is not a game.
- **Gameplay logic in C#:** [Combatant state and input](../engineering-samples/wizzard-combat-framework/src/Wizzard.Combat.Core/Combatant.cs) · [33-test CI on Windows and Linux](https://github.com/KamilChmi/KamilChmi/actions/runs/48817522485). Input buffering, state transitions and fixed-step rules are transferable design examples; the playable demo runs in Godot, not a browser.

## Embedded game UI is a separate integration skill

[Sosnowiec RPG’s CEF integration](../projects/sosnowiec-rpg/ui-and-cef-integration.md) shows HTML, CSS and JavaScript operating inside a game through Lua. It is not a standalone browser game; WIZZARD Drive is the browser-native example.

## Start with one paid browser milestone

A good pilot is one mechanic, one rendering issue, one HUD flow or one reproducible bug. Share the project stack, target browsers or devices and what should work on delivery. I can propose a small milestone with editable changes and verification before taking on a broader scope.

[Email chmielowskikamil7@gmail.com](mailto:chmielowskikamil7@gmail.com) · [Game UI/UX](game-ui-ux.md) · [Portfolio](../README.md)
