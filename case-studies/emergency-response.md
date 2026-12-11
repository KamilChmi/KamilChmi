# IMPERIAL FIRE DEPARTMENT — Emergency Response Systems

**FiveM / CfxLua / NUI · Local evaluation prototype**

[Watch the 3:28 local gameplay showcase](https://www.youtube.com/watch?v=sCjpi1mm2Hg)

## Engineering challenge

A rescue has multiple phases and several interacting entities. Losing the patient or tool between phases makes the scenario impossible to finish; skipping directly to an ending hides that failure. I wanted the response to work through the normal controls, from removing equipment to returning it.

## What I built

The responder retrieves physical tools, stabilizes and opens the vehicle, moves the patient via a stretcher, loads the ambulance, transports the patient, hands them over at the hospital and resets equipment. Client interactions and presentation are separated from the incident and equipment state; continuous actions such as carrying and loading need a stable entity throughout.

~~~text
Retrieve tool → stabilize and extract → stretcher → ambulance → hospital handover
                    ↘ recover equipment → station reset → next incident
~~~

## Recovery and verification

An early run exposed a handover failure: the receiving medic remained in the ambulance, while a later cleanup path could leave the responder's civilian appearance unrestored. The standalone v1.0.3 update added handover retry when the medic becomes available, guarded brief entity loss and recovered appearance after a model mismatch. Subsequent owner-reported solo runs completed handover and returned to civilian duty.

- **Local play:** the incident flow and station reset were demonstrated with local actors and NPCs.
- **Offline checks:** package integrity and regression checks were separate from play.
- **Unverified:** production deployment, paid acceptance and synchronization across independent clients.

This case study links to evaluation footage only. No game source or third-party map files are distributed here. The station asset used in development is credited to [Ottoerich](https://github.com/Ottoerich/Fivem-sandy-Shores-Firestation-MLO).

[Back to the engineering portfolio](../README.md)
