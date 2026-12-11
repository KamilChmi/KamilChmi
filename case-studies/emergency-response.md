# IMPERIAL FIRE DEPARTMENT — Emergency Response Systems

**FiveM / CfxLua / OneSync / NUI · Standalone local evaluation prototype · v1.0.3**

[Watch the 3:28 local gameplay showcase](https://www.youtube.com/watch?v=sCjpi1mm2Hg)

## Engineering challenge

An emergency response spans several systems. If the patient or a critical tool loses its identity during a transfer, the incident may not be finishable. This prototype makes the player do the work through normal controls: prepare the assigned engine, retrieve its equipment, perform the rescue and return to the station.

## What I built

The response begins at the station with duty, protective clothing, equipment loading and dispatch. On scene, the firefighter inspects and stabilizes the vehicle, removes its door, and moves the original patient to the stretcher and then into the ambulance. At the hospital, the incident does not close until the server observes the original patient attached to the receiving medic, outside the ambulance. The firefighter returns the equipment and can prepare for another call.

~~~text
Duty and truck prep → dispatch → stabilize and extract → stretcher → ambulance → hospital handover
                                          ↘ recover tools and stretcher → station closeout
~~~

- **Gameplay architecture:** the server owns incident progress, action reservations, equipment state and completion. The client handles local geometry, animation and physical operations requiring engine control. A client acknowledgment is not sufficient proof that a transfer occurred.
- **Physical interactions:** vehicle-local anchors, hand targets and attachment offsets keep the same objects moving through the scene. The ambulance path interpolates the original patient through the rear opening without depending on optional cosmetic clips or IK.
- **Player interface:** a Polish HTML/CSS/JavaScript NUI presents station menus, dispatch, equipment, objectives and intervention summaries. Menu actions still pass through Lua context checks and server validation.

## Recovery and verification

An earlier run exposed two distinct problems: the medic did not leave the ambulance, and the responder's civilian appearance did not restore after a model mismatch. The source in v1.0.3 adds bounded exit and walking retries for the original medic, a grace period for brief player-entity unavailability, and controlled appearance recovery. Later owner-reported solo runs completed handover and returned to civilian duty; that is not an independent replay of the exact archived package.

The private standalone archive was inspected directly. **57/57 manifest hashes and 33/33 Lua syntax checks were independently reproduced.** Its historical report records **37/37 Lua test scripts** and **37/37 Chromium NUI checks**; the harness is not distributed in the standalone archive. The showcase is evidence of local gameplay, not synchronized play across independent clients. The implementation uses one active shift and one incident globally. No production deployment or multi-crew acceptance is claimed.

[Engineering deep dive](../projects/imperial-fire-department/README.md) · [Verification details](../projects/imperial-fire-department/verification.md) · [Independent public Lua sample](../engineering-samples/wizzard-physical-interaction-framework/README.md)

Development included AI-assisted implementation, with owner direction, integration and local playtesting. This page shares approved gameplay and independently written technical documentation only. No private code, station calibration or map files are distributed. The separate Sandy Shores station MLO used in development is credited to [Ottoerich](https://github.com/Ottoerich/Fivem-sandy-Shores-Firestation-MLO).

[Back to the engineering portfolio](../README.md)
