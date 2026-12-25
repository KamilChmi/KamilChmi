# WIZZARD4S | Engineering diagrams

[Project landing](README.md) · [Engineering report](engineering-report.md) · [Standalone examples](../../engineering-samples/wizzard4s/README.md)

These diagrams summarize the engineering gates I used. They omit private topology, credentials and connection details. The current view distinguishes reported local deployment from candidate integration and future gameplay acceptance.

## December 25 current integration

```mermaid
flowchart TD
  subgraph S["HF35 · private Windows · 7/7 services RUNNING"]
    direction LR
    Log["Log"]
    Control["Control"]
    Login["Login"]
    Patch["Patch"]
    World["World"]
    Map["Map · server-only"]
    Relay["Relay"]
  end
  SQL["SQL integration · 167/181 requirements covered"]
  C["HF36 native DX12 client candidate · 3 C++ files compiled"]
  T["17/17 scoped entry checks · no complete client EXE"]
  G["23 reported SafeSEH errors · authorized test access"]
  A["Approved MapServer gameplay activation"]
  I["Future: actual online Iberia and persistence validation"]
  S --- SQL
  C --> T --> G --> A --> I
  S -. "Service baseline is not gameplay" .-> A
  style S fill:#1b382b,stroke:#4aa477,color:#eee
  style SQL fill:#213448,stroke:#79a5cc,color:#eee
  style C fill:#302b24,stroke:#c0a76a,color:#eee
  style G fill:#422d30,stroke:#c07171,color:#eee
```

This is a conceptual capability view, not a network route or live topology. HF35 service startup is reported from the December 25 deployment records; HF36 is not linked or deployed. [Current evidence](engineering-report.md#december-25-milestones-and-evidence) · [Runtime acceptance gates](runtime-verification.md#december-25-runtime-and-candidate-evidence).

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

**Historical snapshot: December 19–20, through HF11.**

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

The December 20 receipts establish staging and preparation, not a configured or started seven-service environment at that checkpoint. The December 25 HF35 local deployment supersedes this historical state.

### Join the conversation

Discuss WIZZARD4S’s native DirectX 12 and development milestones in the [official WIZZARD Interactive Discord](https://discord.gg/K6xVHGqWfK).
