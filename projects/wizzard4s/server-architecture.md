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

The earlier client was reported to connect and authenticate, select a server and channel, list and select a character, and complete the map-service handoff. Troubleshooting correlated session stages, Winsock diagnostics, process dependencies, and local TCP/IP or UDP behavior. The modernized client’s Windows launch is a separate milestone. The 00.8.5.1 deployment log records seven of seven services, five Login SQL connections, two Login workers and an established Map-to-World link. Those checks do not prove player login; a separate owner recording establishes local entry to Iberia on the rebuilt client. In 00.8.6 the two updated server candidates compiled, but the reviewed deployment stopped at a logging-service health check. No later successful promotion was established for this audit.

## 00.8.8 readiness and world entry

The supplied owner records show a successful controlled authorization deployment, **7/7 local service health checks**, **5/5 login SQL connections**, and established world linkage. Health and version-specific authorization are service/deployment evidence; the owner's Iberia session is separate runtime evidence, not an automated result of the deployment check. The release workflow checks build identity and compatibility, uses scoped backup and recovery, and verifies readiness. No production service readiness or external exposure is claimed.

## Authentication and the offline world are separate evidence

I treat successful local service startup, login, map activation, and offline character control as different acceptance gates. Earlier reports document a functioning seven-service local setup and login procedure compatibility. Later local DX12 entry demonstrates the offline path, not internet-facing authentication, production database readiness or a multiplayer session. [Local world evidence](dx12-local-world.md) · [Runtime checks](runtime-verification.md).

### Join the conversation

Follow WIZZARD4S’s offline Iberia progress and engineering notes in the [official WIZZARD Interactive Discord](https://discord.gg/K6xVHGqWfK).
