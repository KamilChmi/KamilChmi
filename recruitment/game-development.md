# Gameplay Programming & Interactive Systems

**Kamil Chmielowski · Independent Software & Game Developer**  
Poland · Programming since 2020 · Available for international remote roles and contracts

I build gameplay systems where the player, the interface and the world stay in sync. My strongest examples are a multi-stage FiveM rescue prototype, a live vehicle telemetry interface and a Godot .NET combat project in development. I’m interested in gameplay programming, game UI programming and technical game development.

**Start here: [Read and run the C# combat framework](../engineering-samples/wizzard-combat-framework/README.md) · [Watch Imperial Fire Department (3:28)](https://www.youtube.com/watch?v=sCjpi1mm2Hg) · [Try the vehicle HUD](https://chm-interactive-showcase-kamil-cde9.vercel.app/lab/vehicle-hud) · [Contact me](https://chm-interactive-showcase-kamil-cde9.vercel.app/contact)**

## Runnable C# gameplay sample

**WIZZARD Combat Framework v1.0.0 · C# / .NET 10 · Godot .NET**

Inspect an engine-independent combat state machine, bounded input buffering and hit registration. The core includes xUnit tests for resource commitment, timing boundaries, interrupted actions and duplicate hits. The Godot adapter uses the same core; its scene was verified headlessly on Linux. No graphical or Windows executable verification is claimed. This is an independent, AI-assisted engineering sample, not part of FORSAKEN.

[Source and setup](../engineering-samples/wizzard-combat-framework/README.md) · [Architecture](../engineering-samples/wizzard-combat-framework/docs/ARCHITECTURE.md) · [Godot demo source](../engineering-samples/wizzard-combat-framework/demo/Wizzard.Combat.Godot) · [CI results](https://github.com/KamilChmi/KamilChmi/actions/workflows/wizzard-combat-framework.yml)

## Selected work

### Imperial Fire Department | Gameplay systems

**FiveM · CfxLua · NUI · Solo local prototype**

I built a rescue sequence that keeps the same patient and equipment entities across vehicle extraction, stretcher transport, ambulance loading and hospital handover. I implemented phase and interaction checks, integrated carry and load animations, and added recovery paths for handover and short-lived entity loss. A local test exposed a medic stuck in the ambulance and a civilian appearance restore failure; the case study describes the fixes and subsequent solo verification.

[Local gameplay showcase](https://www.youtube.com/watch?v=sCjpi1mm2Hg) · [Systems and recovery case study](../case-studies/emergency-response.md)  
**Evidence:** The footage shows a local scenario using normal controls. No production deployment or independent multiclient verification is claimed.

### Vehicle telemetry and NUI | Game UI programming

**FiveM · Lua · HTML/CSS/JavaScript · Integration work and separate public exhibit**

I worked on the instruments, telemetry presentation and NUI integration. The UI handles changing speed, RPM, gears and fuel, as well as ignition and warning states. Separating the NUI message lifecycle from instrument rendering keeps game state and display logic distinct.

[Try the independent HUD](https://chm-interactive-showcase-kamil-cde9.vercel.app/lab/vehicle-hud) · [Telemetry case study](../case-studies/vehicle-hud.md)  
**Evidence:** The interactive exhibit is separate from the Imperial integration. It does not show the current client build.

### FORSAKEN | Original action RPG

**Godot .NET · C# · In development**

I built a single-action input buffer for committed melee attacks, health-driven boss phases and a waygate flow that restores control after a region change. Local Windows evidence covers a completed boss encounter and a round trip through two regions.

[Technical development note](../case-studies/forsaken.md)  
**Evidence:** Local development only. No public gameplay footage, project source or release build is available.

### WIZZARD Drive | Browser simulation

**TypeScript · React · SVG · Independent technical demo**

I replaced a sprite-and-polygon vehicle display with procedural geometry, camera-space transforms, near-field clipping and perspective projection. The matched before/after captures show what changed when the camera approaches a vehicle.

[Rendering comparison and demo](../case-studies/wizzard-drive.md)  
**Evidence:** Browser simulation and sampled Chromium checks; no native-engine performance claim.

## Technical skills

- **Gameplay:** State transitions, physical interactions, entity lifecycles, input buffering, combat rules, boss behaviours and animation integration.
- **Languages and tools used in projects above:** C#, Godot .NET, Lua/CfxLua, FiveM, NUI, JavaScript and TypeScript.
- **Supporting skills:** Git/GitHub, debugging, regression testing, automated checks, game UI/UX and 3D modelling in Blender.
- **Additional prototyping:** Luau and Roblox Studio. C++ and Unreal Engine 5 are currently a prototyping focus.

## Runnable code and contact

[Hotel Booking Core](../engineering-samples/hotel-booking-core/README.md) is a public TypeScript sample with repeatable installation, unit tests and CI. It demonstrates how I handle explicit rules and boundary cases outside games.

[WIZZARD Interactive](https://chm-interactive-showcase-kamil-cde9.vercel.app/) · [Get in touch](https://chm-interactive-showcase-kamil-cde9.vercel.app/contact) · [Full portfolio, including web work](../README.md)
