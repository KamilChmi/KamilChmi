# Wire, authority and observation

| Event | Direction | Payload and handling |
|---|---|---|
| wpi:sync | Client -> server | No state fields; rate-limited request for current authoritative snapshot. |
| wpi:request | Client -> server | epoch, objectId, action, requestId, revision; action-specific operationId, targetId or destination. The server binds actor to runtime source and never accepts a caller-provided identity, coordinates, distance or owner. |
| wpi:snapshot | Server -> one client or broadcast | epoch, rows, caseMarker, optional platform net ID and marker. Used for join, manual recovery, provision/reset, and platform changes. |
| wpi:update | Server -> clients | epoch, one revisioned row, display metadata. Emitted when authoritative state changes. |
| wpi:result | Server -> requester | epoch, requestId, accepted flag and reason; acceptance is not evidence that a rendered attachment succeeded. Results do not replace replica state. |
| wpi:diag | Server -> authorized requester | Inspect-only diagnostics restricted to console or the inspect ACE; never a general administration RPC. |

## Sequence: pick up, then load

~~~text
Client A -> server   reserve(case, epoch, revision, request ID)
Server -> clients    Reserved(new revision, one owner-to-be, operation token)
Client A -> server   start(token, current revision)
Server -> clients    PickingUp; visual animation starts on responsible client
Client A -> server   complete(token, current revision) after visual timing
Server -> clients    Carried if authority, proximity and timing still valid
Network controller   reconciles the actual tagged case to the carrier

Client A -> server   place(destination=platform, current revision)
Server -> clients    Placing(new operation token)
Client A -> server   complete(token, latest revision) after animation
Server -> clients    Available + platform anchor
Network controller   reconciles the same tagged case to the cart
~~~

A simultaneous conflicting request loses. Transfers start with an authorized offer while the original owner retains the case. The designated recipient explicitly accepts using the live token and permitted distance. If the recipient disconnects before commit, the original owner retains the item. On a forbidden or stale command clients display a reason rather than granting local ownership.

## Sync and recovery

A new-epoch snapshot supersedes older state and cancels pending local presentation, even while the new instance is still provisioning. A same-epoch stale snapshot cannot roll back newer rows. Revision checks reject duplicates and old updates; unknown-epoch updates ask for a snapshot instead of switching authority. Duplicate delivery causes no additional transition. Local non-streaming is not logical deletion; the replica defers presentation until the correct tagged entities stream in. Network controller migration is independent of the server owner. The low-frequency reconciliation can report an unconfirmed attach; it cannot force universal GTA replication.

The transport uses OneSync player/entity observations, configured routing bucket, liveness, proximity, row ownership, request schema and per-peer budgets. The local client can control some GTA simulation and the server cannot prove animation playback, ground placement or a hand-bone transform. The timing gate and anchor drift observation reduce inconsistent states but are not an anti-cheat. The resource is a small trusted-session sample; higher scale requires interest filtering and a separate abuse/observability design.

See [OneSync](https://docs.fivem.net/docs/scripting-reference/onesync/), [FiveM network IDs](https://docs.fivem.net/docs/scripting-manual/networking/ids/) and [Cfx server event guidance](https://docs.fivem.net/docs/developers/server-security/).
