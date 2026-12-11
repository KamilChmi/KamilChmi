# Restoring the local MMORPG services

[Engineering notes](README.md) · [Case study](../../case-studies/wizzard4s.md)

The local restoration covered seven Windows service roles backed by Microsoft SQL Server. A process could be running while a downstream dependency was unavailable, so the investigation followed readiness and session progression rather than relying on process counts.

```mermaid
flowchart LR
    Client["Local game client"] --> Auth["Authentication"]
    Auth --> World["World and session management"]
    World --> Map["Map and gameplay"]
    Client -. "Update path" .-> Patch["Patch service"]
    subgraph Services["Local service responsibilities"]
        Auth
        World
        Map
        Patch
        Coordination["Infrastructure coordination"]
        Relay["Inter-service relay"]
        Events["Event logging"]
    end
    Services -. "Database dependencies" .-> DB["SQL Server"]
```

This is a conceptual view of responsibilities and player progression, not an operational topology.

## Database recovery without broad grants

A service could not write events because its daily logging destination was missing. The project verified the expected structure, restored the missing destination, and let the existing writer insert records without broad database privileges. Related work covered backup verification and restoration, legacy 32-bit ODBC, stored procedures, collation, and connectivity between Windows and a SQL Server container under Docker/WSL2. Settings for memory and parallelism were reviewed without a measured performance claim.

## From login to the map service

The earlier client was reported to connect and authenticate, select a server and channel, list and select a character, and complete the map-service handoff. Troubleshooting correlated session stages, Winsock diagnostics, process dependencies, and local TCP/IP or UDP behavior. The modernized client’s Windows launch is a separate milestone. Compatibility with the server’s existing authorization and the current client’s world entry are still in development.
