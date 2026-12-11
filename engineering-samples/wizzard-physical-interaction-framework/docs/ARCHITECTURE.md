# Interaction architecture

## Responsibilities

~~~text
Client keys -> Intent controller -> Server network edge
                                        |
                 coherent server observations / quotas
                                        |
                                  portable Lua core
                 revisioned rows <- reservation + leases
                                     /             \
                             owner/anchor       recovery/trace
                 snapshot/delta -> Client replica
                                        |
                            animation and GTA attachment
~~~

There are three independent concepts: **logical ownership** is the server's gameplay decision, **network ownership** is the engine peer currently controlling replication, and **physical attachment** is GTA's scene relationship. Ownership migration alone must not grant gameplay permissions. Client graphics never allocate authority.

## Lifetime and identity

The resource spawns one stock tool case and a drivable stock cargo cart. Only after both pins can be observed does it publish the logical case. The logical ID survives temporary absence; the server tracks the runtime handle and net ID separately. For a live pin it verifies handle, model, forward and reverse network resolution, routing bucket, and its own epoch/identity tags. Client code also checks the streamed model and replicated tags before touching a handle. Those client checks keep the demo from touching a wrong object; they do not prove authority or prevent third-party modifications.

~~~text
Startup -> observed pin -> same case across all ordinary interactions
                             |
                  unavailable or unsafe drift
                             |
                       Recovering
                /                           \
same authenticated pin returns       budget exhausted
  -> available or safe stored anchor      -> Removed tombstone
~~~

A recycled ID or new handle cannot substitute for a pinned case. Recovery never creates a twin. If the original anchor is invalid or the prior holder is no longer reliable, the case returns to world availability only when the original case is observable. After bounded failure the core retains tombstone identifiers for this epoch. Authorized reset or controlled resource restart creates a **new** epoch and explicitly provisions a new demo instance. State is not persisted across hard crashes or resource restarts.

## State machine

| State | Ordinary legal next states |
|---|---|
| Available | Reserved |
| Stored | Reserved |
| Reserved | PickingUp; Available or Stored on abort |
| PickingUp | Carried; Available or Stored on abort |
| Carried | Transferring, Placing; Available on authoritatively observed participant loss |
| Transferring | Carried on acceptance or abort; Available if the holder is lost |
| Placing | Stored (storage zone), Available (ground/cart), Carried on abort |
| Recovering | Available, Stored, or Removed |
| Removed | None |

All ordinary active states can enter recovery or be tombstoned during controlled teardown. Loading the cart is logically **Available + platform anchor**, allowing retrieval by either nearby player. Storage is **Stored + storage anchor**. The cart itself is an engine-driven vehicle; the sample does not simulate substitute movement. Abort while picking up restores the prior storage/world status. Abort while placing or transferring retains the surviving original owner unless that owner was lost.

## Concurrency, leases and stale events

The server serializes the reservation decision without a yielding call in the mutation path. The current row is compared against the request revision; at most one racing request can transition one available case. The reservation holder alone may start/complete/cancel the corresponding operation, with an explicit recipient exception for transfer accept/cancel. The holder and recipient are never simultaneously logical owners. A new operation creates a generation and operation token. Completion uses the live token plus revision and observation checks; cancel, expiry, loss and reset invalidate the old token.

Default reserve window is 2.5 seconds; the demo config sets an animation operation timeout of 7 seconds and a minimum 550 ms commit interval. Expiration is checked both when a request arrives and in the background. Death/routing-bucket loss interrupts the operation without resetting that connection's replay budget; actual disconnect releases reservations/ownership and drops per-player state. Boundaries use monotonic elapsed milliseconds. The demo does not need a database or wall-clock deadlines.

## Recovery, performance and diagnostics

A 400 ms server sweep observes the small set of pins and participants. For persisted attachment drift the service uses a distance grace period, not a bone/transform assertion. Core has bounded recovery windows (defaults: four checks of 500 ms), capped objects/participant histories, and a 64-event default diagnostic ring. The server laboratory service keeps its own 32 recent lifecycle summaries. Requests emit on semantic state change, not every frame. Rate limits bound validation and replies; reconnect and manual sync are deliberate operations. The client uses slower idle polls and updates visuals more frequently near an interaction. No measured native CPU or network throughput is claimed.

Use wpi_inspect and wpi_recovery at the test server console to distinguish identity loss from a rejected request. Client aliases wpi_client and wpi_sync are for local presentation/replica debugging. Compare epoch, logical ID, net ID, operation token and revision before interpreting any report. A current logical carry with a missing hand attachment means the presentation contract has not converged; it is not proof of correct GTA physics.
