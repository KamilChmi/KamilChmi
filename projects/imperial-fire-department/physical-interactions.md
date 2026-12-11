# Physical interactions and animation

[Back to Imperial engineering notes](README.md)

## Local anchors instead of fixed world points

A truck compartment, the driver's side of a damaged car and the ambulance opening are meaningful in the vehicle's own frame. Shared geometry turns a local point into a world point using the entity position and heading. Eligibility projects the responder's position back into that frame and checks the relevant side, range and height. The client can additionally use the engine's full transforms, collision probes and model bounds when aligning an interaction. Approximations and calibrated fallbacks remain model dependent.

The tool and player use different reference points. Carried equipment follows a skeletal attachment; during a cutting action the client aligns the model-specific blade landmark with the car's work point. Hand contact targets and the blade presentation use the same authored tool geometry. An invalid contact observation can suppress cosmetic effects without inventing a successful operation. The door's physical release uses GTA/FiveM natives, and observed release is tracked separately from work timing.

## Moving one patient across different parents

- **From car to responder:** the original casualty changes from the vehicle or its scene attachment to a supported carry by the responder. The system observes the new attachment rather than creating a separate carrying prop.
- **From responder to stretcher:** the handle and bed frame provide local alignment targets. Placement tests check room to approach, ground and the final carried/stretcher relationship. The mounted pose is relative to the measured bed geometry.
- **From stretcher to ambulance:** the loading path is expressed in ambulance-local coordinates. It converts each waypoint through world space into the current parent frame, blends the offset and heading on the same entity, and switches the parent when the physical phase calls for it. Current-operation checks guard against stale interactions, control loss, door interruption and attachment loss.
- **At hospital:** unloading returns the original patient to the responder's carry. Handover advances only after the receiving medic is out of the vehicle and the same patient is observed in the receiving relationship.

## Which part belongs to the engine?

FiveM and GTA V provide the networked entities, native attachments, model bounds, animation playback, IK targets, collision probes and NPC movement. The project implements the gameplay rules that choose when and how to use them, the reference-frame conversions, bounded alignment, phase timing, recovery and presentation. It is not a custom physics solver. Optional animation or IK can improve an observed pose without substituting for a physical transfer. The transferable skills are local-space reasoning, sampled spatial eligibility, preservation of identity during reparenting, and keeping presentation distinct from completion criteria.

The supplied material does not prove that offsets work across different vehicle models or maps. Collision at the hospital and NPC pathing remain engine- and location-dependent.
