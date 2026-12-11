# Vehicle telemetry and NUI

**FiveM / Lua / HTML, CSS and JavaScript · Integration work and separate public exhibit**

## Engineering challenge

The driver needs the essentials at a glance while values change continuously. The interface also needs to survive ignition changes, partial telemetry and a non-driving state. Rendering the instruments and updating game state are different responsibilities.

## What I worked on

The integration work separates the vehicle state and NUI message lifecycle from the visual components. Documented development includes speed, RPM, gear, fuel, ignition and warning states. My contribution covered the interface, telemetry presentation and integration troubleshooting.

~~~text
Game vehicle data → NUI message lifecycle and UI state → instruments and warning feedback
~~~

[![Independent telemetry exhibit showing speed, RPM, gear and fuel](https://chm-interactive-showcase-kamil-cde9.vercel.app/interactive/projects/stage066/hud-example-945.webp)](https://chm-interactive-showcase-kamil-cde9.vercel.app/lab/vehicle-hud)

**Evidence:** this image shows the already-public, independent telemetry exhibit. It is not a screenshot of the Imperial interface or a claim that the latest digital-cluster concept is deployed.

**Verification:** the original portfolio records the standalone interface work and telemetry scope. A cleared production-client runtime capture is not available here.

[Open the interactive exhibit](https://chm-interactive-showcase-kamil-cde9.vercel.app/lab/vehicle-hud) · [Published integration record](https://chm-interactive-showcase-kamil-cde9.vercel.app/work/imperial-hud) · [Back to portfolio](../README.md)
