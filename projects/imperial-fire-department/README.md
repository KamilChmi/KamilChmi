# Imperial Fire Department — engineering notes

The rescue carries one original patient through extraction, stretcher, ambulance and hospital handover. The server tracks the sequence; the clients carry out the local geometry, animation and physical transfers. Completion depends on observable world state, not just a client acknowledgment.

**FiveM / CfxLua / OneSync / NUI · Standalone v1.0.3 · Private implementation inspected**

[Watch the local gameplay showcase](https://www.youtube.com/watch?v=sCjpi1mm2Hg) · [Read the primary case study](../../case-studies/emergency-response.md)

| Start with | Engineering decision |
| --- | --- |
| [Gameplay architecture](gameplay-architecture.md) | Keep shift, incident and individual operation lifecycles separate. |
| [Physical interactions](physical-interactions.md) | Keep the same patient while converting vehicle-local paths and changing attachment parents. |
| [Networking, UI and recovery](networking-and-recovery.md) | Use observed state to verify a handover and apply bounded recovery when an actor or attachment is unavailable. |
| [Verification](verification.md) | Compare static audit results, historical regression evidence and what the local showcase actually demonstrates. |

**Evidence boundary:** the audited implementation manages one active shift and incident globally. The recording is local gameplay, not multi-client acceptance of the exact archive. Private Imperial source is not published. For inspectable Lua source and hosted automated evidence of related concepts, see the [independently built Physical Interaction Framework](../../engineering-samples/wizzard-physical-interaction-framework/README.md).
