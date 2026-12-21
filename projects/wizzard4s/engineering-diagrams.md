# WIZZARD4S | Engineering diagrams

[Project landing](README.md) · [Engineering report](engineering-report.md) · [Standalone examples](../../engineering-samples/wizzard4s/README.md)

These diagrams summarize the engineering gates I used. They omit private topology and do not represent a complete implementation or a live deployment.

## Offline frame and acceptance lifecycle

```mermaid
flowchart TD
    A["Windows client and world activation"] --> B["Record world commands and retain resource ownership"]
    B --> C["Submit GPU work and signal a fence"]
    C --> D["Present and record frame evidence"]
    C --> E["Retire eligible resources after fence completion"]
    D --> F{"Complete and advancing world frame?"}
    F -->|Yes| G["Record an accepted world frame"]
    F -->|No| H["Keep heartbeat separate; track the frame gap"]
    G --> I["Check continuity, window recovery and exit separately"]
    H --> I
```

I use fence completion for resource retirement, not Present or elapsed wall time. I treat process health and frame progress as separate observations. The HF3.4 offline run passed the bounded gameplay scenarios, but its batch catalog did not pass.

## Build, recovery and authorized runtime

```mermaid
flowchart LR
    A["Legacy source and known build inputs"] --> B["Seven strict Windows builds"]
    B --> C["EXE, PDB and MAP acceptance"]
    C --> D["HF8 updated Control Server candidate"]
    D --> E["HF9 isolated artifact staging"]
    F["Private SQL restore and metadata diagnostics"] --> G["HF11 inactive integration preparation"]
    E --> G
    G --> H{"Approved dependency, configuration and authorization?"}
    H -->|Not met| I["Stop before service start"]
    H -.->|Future acceptance only| J["Test startup, login, world entry and persistence"]
```

The Windows receipts establish staging and preparation, not a configured or started seven-service environment.

### Join the conversation

Discuss WIZZARD4S’s native DirectX 12 and development milestones in the [official WIZZARD Interactive Discord](https://discord.gg/K6xVHGqWfK).
