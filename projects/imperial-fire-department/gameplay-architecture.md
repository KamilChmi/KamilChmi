# Gameplay architecture

[Back to Imperial engineering notes](README.md)

## A shift, an incident and an operation are different lifecycles

| Layer | Responsibility |
| --- | --- |
| Duty | Permissioned start, uniform, supply readiness, assigned engine, physical loading, dispatch, return, replenishment and off-duty restoration |
| Incident | Creates and verifies the crash scene, registers the original entities, tracks progress, coordinates rescue and EMS, reports the outcome and cleans up |
| Interaction | Reserves a single operation for its actor, uses timed preparation and work phases, delegates physical effects to the relevant client and reconciles the result before advancing |
| Presentation | In-world prompts, contact animation, route guidance, status, objective and closeout summary |

After dispatch, the firefighter reaches the assigned location and establishes an eligible on-foot staging position. The server requires the preceding conditions to be met: the scene is not considered active just because a client completed an animation. Network entities must resolve to the expected scene, and setup observations must match. A blocker can stop setup or an interaction rather than carrying an invalid state forward.

## The rescue loop

1. **Prepare the assigned engine.** At the station, supply assurance and physical loading are separate. The responder carries each relevant equipment item to its compartment. The dispatch path checks that the original registered stabilizer, cutting tool and stretcher are physically associated with the assigned engine.
2. **Inspect, stabilize and gain access.** The state rules require the right action in order. Collecting and deploying the stabilizer, retrieving the tool, removing the door and returning the equipment are distinct actions. Physical changes requested on the client are confirmed against server observations before the associated state changes.
3. **Move the original patient.** Assessment, supported extraction, stretcher positioning, placement and securing use the same casualty entity. Placement checks consider the relevant parent, location and operation; a logically valid step can still wait for the physical result to synchronize.
4. **Transfer into EMS.** The medics' route and the logical phase are tracked separately. The original patient is loaded into the stopped ambulance, the same stretcher is stored on the engine, and departure requires the equipment to be recovered. At the hospital the player unloads, carries and physically hands the patient to the original receiving medic.
5. **Close and return.** The incident report records the result and confirmed patient delivery. Incidents and duty stop are separate: cleanup can preserve the assigned engine and retained equipment for station replenishment or another dispatch.

## What a completion signal means

A client's signal is a receipt, not authority to mark a rescue complete. For example, the server can wait for the expected attachment parent after a transport action, and it checks the actual receiving relationship before closing a hospital handover. On a timeout it can release a reservation, try to reconcile the original physical relationship, request another attempt or terminate safely. The exact branch depends on whether the operation already changed the world.

Compile- and simulation-time evidence is separate from networked behavior. A single shared coordinator and one active duty shift are deliberate constraints in this package, not a basis for a distributed multi-incident system.
