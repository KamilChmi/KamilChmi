# Networking, UI and recovery

[Back to Imperial engineering notes](README.md)

## Authority and identity

OneSync makes a streamed entity visible to the server and relevant clients. The server associates each gameplay role with a registered entity, including its network reference, expected model and routing context. The client only attempts the permitted physical operation while it can resolve the expected entity, retain appropriate engine control and confirm that the operation is still current. Sharing a logical game state is not the same as owning the engine entity that animates or attaches it.

The resource checks ACE access, request rate and active context, then confirms operation-specific conditions such as expected actor, reservation, location and attachment state. The server distributes snapshots to the supported duty/incident view and observes meaningful world results. Client geometry is not proof of collision on the server. These controls are application defenses for a bounded prototype; they are not a production anti-cheat or evidence of concurrent crews.

## Polish NUI and diagnostics

The HTML/CSS/JavaScript interface renders station actions, equipment, dispatch, objectives and outcome summaries. Lua sends localized NUI fields and validates the menu session, action and current local context before forwarding a gameplay intent. The lifecycle also has explicit ready, shown, heartbeat and close paths, keeping browser visibility and input focus separate from server state. Native, UI and incident diagnostics are available for maintenance; no private traces are included here.

## v1.0.3 failures and responses

| Failure | Implemented response | Remaining limit |
| --- | --- | --- |
| Receiving medic remained in the ambulance | Recheck control and the physical exit, retire the old driving task, request an ordinary exit and observe it before walking to the receiving point. Retries are bounded and use the original medic. The final server gate checks the patient relationship, position and a medic out of the vehicle. | Obstruction, missing navmesh, control changes or a dead medic can still block delivery. No teleport or fictitious success. |
| Briefly unavailable responder entity | Apply a bounded two-second grace period to unavailable observations. A confirmed death, disconnect, permission loss or routing change takes a distinct termination path rather than looking like a transient. | A prolonged absence or lost patient attachment can still force cleanup. Network migration and two-client behavior were not independently exercised. |
| Civilian appearance changed during duty recovery | Retain a session snapshot of model, clothing components and props; prefer a configured appearance adapter. Standalone recovery uses the current live entity and preserves current vitals after a respawn rather than reviving the earlier character state. Recovery is bounded and verified by reading back the result. | The snapshot is in client memory. A crash, abrupt disconnect or resource restart can lose it. External appearance resources and all model combinations are not verified. |
| Interrupted operation or disappearing scene entity | Release or reconcile the affected lease where possible. Cleanup compares the registered identity, retries unresolved deletions and can block a new scenario if prior cleanup is unverified. | A clean engine/resource stop and an abrupt process failure are different; there is no durable scene transaction across restarts. |

## Release workflow

The standalone package uses a versioned resource manifest and a complete SHA-256 inventory. The Python installer validates package contents, stages changes alongside the target, records a backup and supports a named rollback. The shipped workflow does not modify the station map or main server configuration. The release report records a Linux update/rollback fixture; Windows installation and the separate map were not exercised in that report. No install or runtime launch was performed as part of this portfolio audit.
