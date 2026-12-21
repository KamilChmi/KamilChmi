# WARSAW RACING: vehicle physics

At speed, the same steering input should not command the same road-wheel angle it does in a car park. On a low-grip surface, demanding more power or brake cannot make additional grip appear. The contact model turns those two constraints into Luau calculations that Roblox can simulate.

## From input to wheel forces

The server ties a player’s input to the active driver session and vehicle. Opponent controllers supply equivalent steering and pedal requests through a separate server path. Before each Roblox simulation step, the contact model calculates the handling forces; the HUD and other presentation read derived gear, RPM and steering state rather than treating raw key presses as vehicle telemetry.

```mermaid
flowchart TD
    H["Player input"] --> V["Driver session and vehicle validation"]
    A["Server opponent controller: steer, throttle, brake"] --> C["Vehicle controls"]
    V --> C
    P["Vehicle profile, tuning and damage modifiers"] --> D["Drivetrain and steering"]
    C --> D
    D --> W["Wheel contacts, load and grip-limited forces"]
    R["Roblox raycasts and assembly motion"] --> W
    W --> E["Roblox force, collision and rigid-body integration"]
    E --> R
    E --> T["Telemetry, visual state and race rules"]
```

Three decisions shape the custom Luau model:

- **Drivetrain:** an interpolated engine torque curve, RPM derived from speed and gearing with low-speed clutch approximation, automatic shifts, ratio and final-drive effects, coasting and braking. Changing direction calls for braking toward a stop; near-zero forward speed in a sideways slide is not enough to engage reverse. Available drive force depends on the axle bias, drive layout and tuning. The limited-slip option shares torque according to estimated contact capacity, not a fully coupled differential simulation.
- **Steering:** a speed curve scales the central steering angle. A rate limiter smooths control and return. Ackermann geometry uses the wheelbase and track width to produce separate front-wheel angles. Countersteering assistance is bounded and input-dependent.
- **Suspension and grip:** wheel rays estimate support, travel and normal velocity. Spring/damping and anti-roll calculations influence corner load. Surface material, contact load and local wheel slip bound the longitudinal and lateral force applied at each contact. Service braking, rear handbrake and drift/stance behavior use game-tuned control logic. Wheel rotation and longitudinal slip are estimated from contact speed and lock; there is no independent angular tire solver.

Roblox supplies assembly mass and motion, raycasts, constraints/forces, collisions and rigid-body integration. The project is a custom gameplay handling layer on that engine. Nominal units and tuning curves do not constitute a measurement against real vehicles.

## Component damage and repair

The damage service combines physical contact evidence with estimated speed change, projects hits into vehicle-local regions and updates component condition. An affected tire, wheel, steering or suspension component can change grip, support or response. Engine, cooling and drivetrain state can reduce available power or enter limp/failure states. Cosmetic dents and breakaway visual components respond to the same condition model. This is condition-driven gameplay and visual deformation, not a soft-body simulation.

Repair clears transient damage and resets condition, then checks the restored geometry, joints and materials against a recorded reference. A mismatch is reported rather than silently marked repaired. Studio-only injection lets developers isolate the damage path; it is not evidence that a real collision and repair passed on every car.

## Workshop and tuning

Parts and presets produce an effective handling profile. The inspected paths cover engine/torque curves and gearing, differential behavior, brakes, suspension/ride height, tires and cosmetic options. Compatibility and ownership are checked server-side. The driver, owned vehicle, stationary workshop state and revision must match the request. The server looks for a stable parked installation before committing a spend/configuration change; a failed check or commit attempts to restore the previous setup.

The December 12 showcase provides separate visual references for [urban driving and telemetry](https://youtu.be/z03YUEdWXWU?t=70), [physical workshop entry](https://youtu.be/z03YUEdWXWU?t=110), [part selection and development-credit feedback](https://youtu.be/z03YUEdWXWU?t=131), and [post-workshop driving](https://youtu.be/z03YUEdWXWU?t=158). The edited footage does not establish exact CP10 parity, tuning effect size, durable purchases or recovery behavior. [Gameplay showcase](gameplay-showcase.md).

The [fleet and profile notes](multiplayer-and-persistence.md) describe the persistent record and transaction boundaries. The [verification ledger](verification.md) separates the inspected installation path from live purchases, DataStore writes and hardware-dependent behavior.

[Project overview](README.md) · [Racing and drift](racing-systems.md) · [Verification](verification.md)

### Join the conversation

Follow WARSAW RACING’s vehicles, workshop and MERIDIAN updates on the [official WIZZARD Interactive Discord](https://discord.gg/K6xVHGqWfK).
