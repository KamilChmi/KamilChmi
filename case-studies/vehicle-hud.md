# Imperial Vehicle HUD — telemetry and NUI

**FiveM / Lua / HTML, CSS and JavaScript · Game interface programming**

The HUD turns changing vehicle data into instruments the driver can read at a glance: speed, RPM, gear and fuel. Game data and instrument rendering are separate, so the interface can handle ignition, warnings and a non-driving state without pretending the instruments own the vehicle simulation.

[Open the interactive browser exhibit](https://chm-interactive-showcase-kamil-cde9.vercel.app/lab/vehicle-hud) · [Published integration record](https://chm-interactive-showcase-kamil-cde9.vercel.app/work/imperial-hud)

## Engineering challenge

Continuous telemetry and discrete state changes need different presentation: a moving speed or RPM gauge should not behave like a warning toggle, while the instruments must stay readable during those updates. The interface also needs a useful state when not all telemetry is available.

## What I worked on

- **Telemetry ingestion:** organize speed, RPM, gear, fuel, ignition and warning signals from game state.
- **Game-to-interface messaging:** use the NUI message lifecycle to map those signals to UI state without coupling vehicle logic to instrument components.
- **Instrument presentation:** group the driver's essentials and keep changing values and state indicators readable. My work covered technical UI implementation, telemetry presentation and integration troubleshooting.

~~~text
Game vehicle data → NUI messages → UI state → instruments and warning feedback
~~~

[![Independent telemetry exhibit showing speed, RPM, gear and fuel](https://chm-interactive-showcase-kamil-cde9.vercel.app/interactive/projects/stage066/hud-example-945.webp)](https://chm-interactive-showcase-kamil-cde9.vercel.app/lab/vehicle-hud)

**Evidence:** the interactive exhibit and image are public standalone work, not footage of the private Imperial integration or proof that the latest digital-cluster concept is deployed. The published record describes the integration scope; no cleared production-client runtime capture is included.

[Game UI/UX services](../services/game-ui-ux.md) · [Back to portfolio](../README.md)

**Working on something similar?** [HUD or NUI integration help](../services/game-development.md#game-ui-hud-and-nui) · [Contact](https://chm-interactive-showcase-kamil-cde9.vercel.app/contact)
