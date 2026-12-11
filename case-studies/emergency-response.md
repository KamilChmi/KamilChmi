# Advanced Emergency Response Systems

**FiveM / CfxLua / NUI · Local evaluation prototype**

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

No third-party map, footage, branding or source files are distributed in this case study.

[Back to the engineering portfolio](../README.md)
