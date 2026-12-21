# Multiplayer vehicle lifecycle and persistence

An owned garage record, the avatar in the driver’s seat and the assembly’s simulation owner are three different things. Keeping them separate lets the game spawn, swap and store vehicles without treating the client’s view as the source of truth.

[WARSAW RACING engineering notes](README.md) · [Case study](../../case-studies/warsaw-racing.md)

## From owned record to simulated car

The active Luau bootstrap initializes the player profile and economy before starting the fleet and race services. The garage presents the profile’s owned models; the server decides whether the requester is entitled to retrieve one and whether the current vehicle can be stored. The resulting vehicle is staged off-world, tested against the intended spawn volume and other reservations, and only then put in the active fleet. The old instance can be restored if the swap fails before the new vehicle is published. If writing the selected vehicle to the profile fails after publication, physical retrieval and saved selection are reported separately.

```mermaid
flowchart LR
    Client["Client requests and driver input"] --> Fleet["Server fleet and interaction checks"]
    Profile["Server-owned profile"] --> Fleet
    Fleet --> Physics["Managed vehicle and driver state"]
    Physics --> ClientView["Replicated state and presentation"]
    Profile -. "Eligible hosted environment only" .-> Store["Roblox DataStore"]
```

The persistent owner, the currently seated player, and the network owner of an assembly are distinct concepts. The fleet checks the active owned record before processing vehicle requests. Seat entry also considers avatar and vehicle state, where the player is standing, and whether an interaction is underway. The server configures managed assemblies for server simulation where supported. Client input is accepted only for the current driver; the session and input freshness checks prevent the controller from treating old input as ongoing intent. Disconnect hooks clear reservations and transient state and remove the departing player’s live vehicle.

These are scoped trust boundaries, not a complete anti-cheat assessment. Two-client contention, transfer behavior under latency, and reconnect lifecycle have not been independently exercised. The inspected event coordinator manages one human participant with configured computer-controlled opponents; it does not establish human matchmaking.

See the [local workshop UI and development-credit feedback](https://youtu.be/z03YUEdWXWU?t=131) in the [December 12 showcase](gameplay-showcase.md). It does not exercise hosted validation, DataStore writes, rejoin or multiple concurrent drivers.

## Wallet, records, and save behavior

The server profile is the source of truth for currency, the garage, vehicle selection and configuration, and supported race records. The displayed wallet mirrors profile state. The wired service handles catalog-priced purchases, eligible driving rewards, and career-event results, with server-side validation and transaction receipts for relevant writes. The presence of older courier, neighborhood, and career UI modules is not evidence that those loops boot in CP10.

Local Studio and developer test profiles are in memory. In an eligible hosted environment the source implements protected DataStore calls, profile validation and migration, lease checks, revisioned writes, receipt-based retry handling, and bounded autosave and shutdown handling. Uncertain writes block further mutations rather than replacing unknown state with defaults. The shutdown lease-release path, successful saves through rejoin, and concurrent operation across servers still need runtime verification. These are wired CP10 code paths, not successful hosted-session or backend-write evidence. No private records, credentials or account configuration are included. [Verification](verification.md) records the audit boundary.

### Join the conversation

See new WARSAW RACING gameplay and discuss driving, tuning or MERIDIAN in the [official WIZZARD Interactive Discord](https://discord.gg/K6xVHGqWfK).
