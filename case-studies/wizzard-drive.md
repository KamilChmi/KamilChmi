# WIZZARD Drive — fixing near-field rendering

**Independent browser driving simulation · TypeScript / React / SVG**

I built WIZZARD Drive to test how far I could take a driving simulation in the browser. My SVG renderer handles nearby traffic while the HUD reads live data from the player simulation.

[Play on the WIZZARD home page](https://chm-interactive-showcase-kamil-cde9.vercel.app/) · [Rendering comparison](https://chm-interactive-showcase-kamil-cde9.vercel.app/work/chm-drive) · [Web game development services](../services/web-game-development.md)

## Engineering challenge

The old renderer combined a scaled rear sprite with incomplete side surfaces. At close range the rear could vanish while large flat polygons stayed on screen. Tweaking sprite size did not fix the discontinuous mesh.

## What I built

A single procedural vehicle mesh passes through camera-space transformation and five-plane frustum clipping before perspective division. Back-facing surfaces are rejected and projected surfaces are depth-sorted for SVG output. Independent traffic movement drives relative position and repeat encounters, while the instruments reflect the player simulation.

~~~text
Vehicle geometry → camera space → clip → project → cull/sort → SVG frame
Player simulation → live instruments
Independent traffic → relative movement and recycling
~~~

| Earlier renderer · 02.19 | Reworked renderer · 02.20 |
| --- | --- |
| [![Earlier isolated render at four metres](https://chm-interactive-showcase-kamil-cde9.vercel.app/interactive/projects/stage03/drive-passing-before.webp)](https://chm-interactive-showcase-kamil-cde9.vercel.app/work/chm-drive) | [![Reworked isolated render at four metres](https://chm-interactive-showcase-kamil-cde9.vercel.app/interactive/projects/stage03/drive-passing-after.webp)](https://chm-interactive-showcase-kamil-cde9.vercel.app/work/chm-drive) |

These are matched component captures from the historical browser comparison harness, not images of a native game. The published record reports automated checks and sampled Chromium interaction; it does not establish hardware or cross-device performance.

[Full public comparison and playable entry point](https://chm-interactive-showcase-kamil-cde9.vercel.app/work/chm-drive) · [Back to portfolio](../README.md)
