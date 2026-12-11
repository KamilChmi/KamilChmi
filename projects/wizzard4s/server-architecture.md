# Local server architecture and SQL recovery

[Engineering notes](README.md) · [Case study](../../case-studies/wizzard4s.md)

The project report describes a seven-service Windows test environment backed by Microsoft SQL Server. The services had separate readiness conditions: a running process did not prove that downstream dependencies were reachable or that a session could enter a world.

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

This is a conceptual view of responsibilities and the user journey, not an actual topology, a transport map, or a connection specification.

## Service readiness and session progression

The work covered initialization order, process dependencies, local TCP/IP and UDP communication, and Windows-to-container connectivity. The earlier client was reported to connect and authenticate, select a server and channel, list and select a character, and complete the map-service handoff. Troubleshooting involved correlating the stage of failure with Winsock diagnostics, session state, and client/server compatibility.

The modernized client’s launch is a separate milestone. Compatibility with the server’s existing authorization requirements remains in development. This documentation does not describe any method for weakening or bypassing the controls.

## SQL Server recovery and logging

The local database work covered SQL Server in Docker with WSL2, backup verification and restoration, legacy 32-bit ODBC compatibility, collation, stored procedures, and targeted service permissions. The report also records environment-level memory and parallelism configuration; no performance gain is attributed to those settings.

A useful example was the missing daily logging destination: the project report describes validating the expected structure, restoring the missing object, and allowing the logging identity to insert records without broad database privileges. This illustrates both dependency diagnosis and least privilege. The example is conceptual; no actual schemas, database backups, accounts, or commands are published.
