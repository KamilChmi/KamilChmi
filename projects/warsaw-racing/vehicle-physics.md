# WARSAW RACING: vehicle physics

## From input to wheel forces

The CP10 bootstrap connects a client input controller to a server runtime. The server associates input with the active driver session and vehicle. The runtime steps the contact model before Roblox simulates, while vehicle presentation reads derived state such as gear, RPM and steering. The active race AI feeds pedal and steering requests into the same force model through a separate server path.

```mermaid
flowchart TD
    H["Player input"] --> V["Driver session and vehicle validation"]
    A["Server race AI: steer, throttle, brake"] --> C["Vehicle controls"]
    V --> C
    P["Vehicle profile, tuning and damage modifiers"] --> D["Drivetrain and steering"]
    C --> D
    D --> W["Wheel contacts, load and grip-limited forces"]
    R["Roblox raycasts and assembly motion"] --> W
    W --> E["Roblox force, collision and rigid-body integration"]
    E --> R
    E --> T["Telemetry, visual state and race rules"]
```

The following parts are implemented in custom Luau:

- **Drivetrain:** an interpolated engine torque curve, RPM derived from speed and gearing with low-speed clutch approximation, automatic shifts, ratio and final-drive effects, coasting and braking. Changing direction calls for braking toward a stop; near-zero forward speed in a sideways slide is not enough to engage reverse. Available drive force depends on the axle bias, drive layout and tuning. The limited-slip option shares torque according to estimated contact capacity, not a fully coupled differential simulation.
- **Steering:** a speed curve scales the central steering angle. A rate limiter smooths control and return. Ackermann geometry uses the wheelbase and track width to produce separate front-wheel angles. Countersteering assistance is bounded and input-dependent.
- **Suspension and grip:** wheel rays estimate support, travel and normal velocity. Spring/damping and anti-roll calculations influence corner load. Surface material, contact load and local wheel slip bound the longitudinal and lateral force applied at each contact. Service braking, rear handbrake and drift/stance behavior use game-tuned control logic. Wheel rotation and longitudinal slip are estimated from contact speed and lock; there is no independent angular tire solver.

Roblox supplies assembly mass and motion, raycasts, constraints/forces, collisions and rigid-body integration. The project is a custom gameplay handling layer on that engine. Nominal units and tuning curves do not constitute a measurement against real vehicles.

## Component damage and repair

The damage service combines physical contact evidence with estimated speed change, projects hits into vehicle-local regions and updates component condition. An affected tire, wheel, steering or suspension component can change grip, support or response. Engine, cooling and drivetrain state can reduce available power or enter limp/failure states. Cosmetic dents and breakaway visual components respond to the same condition model. This is condition-driven gameplay and visual deformation, not a soft-body simulation.

The repair path clears transient damage, resets condition and attempts to restore recorded geometry, joint and material properties. It checks the restored reference and reports mismatches. Studio-only damage injection is a fixture, not evidence that real collision detection or repair passed on every car.

## Workshop and tuning

Parts and presets produce an effective handling profile. The inspected paths cover engine/torque curves and gearing, differential behavior, brakes, suspension/ride height, tires and cosmetic options. Compatibility and ownership are checked server-side. The driver, owned vehicle, stationary workshop state and revision must match the request. The server looks for a stable parked installation before committing a spend/configuration change; a failed check or commit attempts to restore the previous setup.

The audit establishes these code paths, not a payment, live DataStore write or a successful installation in every configuration. See [fleet and profile boundaries](multiplayer-and-persistence.md).

[Project overview](README.md) · [Racing and drift](racing-systems.md) · [Verification](verification.md)
