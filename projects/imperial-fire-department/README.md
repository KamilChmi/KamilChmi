# Imperial Fire Department — engineering notes

A standalone FiveM rescue scenario by WIZZARD Interactive. These notes describe the privately inspected **v1.0.3** package. The [case study and approved local showcase](../../case-studies/emergency-response.md) are the entry point; the sample's underlying source is not published.

| Start with | What it covers |
| --- | --- |
| [Gameplay architecture](gameplay-architecture.md) | Duty through handover, operation reservations, client/server responsibilities and rescue closeout |
| [Physical interactions](physical-interactions.md) | Local/world transforms, equipment handling, stretcher and ambulance transfers, engine integration |
| [Networking, UI and recovery](networking-and-recovery.md) | OneSync identity and attachment observations, Polish NUI and the v1.0.3 recovery changes |
| [Verification](verification.md) | The exact archive inventory, independently reproduced checks, historical reports and limits |

**Scope:** one globally managed duty shift and one active incident. The showcase is a local end-to-end example; it is not a multi-client certification. For freely inspectable source and hosted portable tests of analogous concepts, see the [independently built Physical Interaction Framework](../../engineering-samples/wizzard-physical-interaction-framework/README.md). That sample is not extracted Imperial code.
