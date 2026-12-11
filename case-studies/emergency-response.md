# IMPERIAL FIRE DEPARTMENT — Emergency Response Systems

**FiveM / CfxLua / OneSync / NUI · Standalone v1.0.3 · Recorded local play · Private source audited**

Prepare the fire engine, take a dispatch, stabilize the crashed vehicle and remove its door. Move the original patient onto a stretcher, load the ambulance, hand the patient over at the hospital and return the equipment to the station. The player performs each step through normal controls.

[Watch the 3:28 local gameplay showcase](https://www.youtube.com/watch?v=sCjpi1mm2Hg) · [Explore the engineering](../projects/imperial-fire-department/README.md)

## Engineering challenge

The responder, tools, stretcher, vehicles and patient all change relationships mid-incident. The design keeps the same registered patient and equipment through those transfers so the end of the animation can never stand in for the end of the rescue.

## What I built

| System | What it does |
| --- | --- |
| **Incident orchestration** | The server coordinates dispatch, ordered rescue phases, exclusive action reservations, equipment state and incident closeout. A client's completion receipt does not commit a phase without the corresponding server observation. |
| **Physical interactions** | The client aligns tool contact to vehicle-local geometry, blends attachment offsets and coordinates hand targets and animation. The loading path moves the original patient through the ambulance opening and separates the actual transfer from cosmetic clips and IK. |
| **Patient and equipment lifecycle** | The registered patient moves from vehicle to responder, stretcher, ambulance, responder and finally medic. The engine's original tools and stretcher are either recovered or surfaced for replenishment rather than silently replaced mid-incident. |
| **Game interface and delivery** | Polish NUI covers dispatch, equipment, objectives and intervention summaries. Versioned packages use an integrity manifest, and the installer supports a staged update with backup and rollback. |

## Recovery and verification

An earlier run exposed two separate blockers: the medic stayed seated in the ambulance, and a model mismatch prevented the firefighter's civilian appearance from restoring. In v1.0.3, the original medic gets bounded exit and walking retries. The server requires the medic outside the vehicle and the original patient's observed receiving attachment. Appearance recovery uses a separate, bounded path for the current live player entity.

| Evidence | Result |
| --- | --- |
| **Implementation inventory** | 33 Lua files and 12,217 physical Lua text lines, including comments, blanks, localization and configuration. This is package scope, not an authorship count. |
| **Static checks reproduced** | 57/57 SHA-256 manifest entries and 33/33 Lua syntax checks. The release report separately records 37/37 historical Lua scripts and 37/37 Chromium checks; their harness was not rerun in the portfolio audit. |
| **Runtime boundary** | The showcase demonstrates the local rescue loop. Later solo completion and return to civilian duty were owner-reported, not an independent replay of the exact archive. One shift and one incident are global; independent multi-client, multi-crew and production acceptance are unverified. |

[Gameplay architecture](../projects/imperial-fire-department/gameplay-architecture.md) · [Verification details](../projects/imperial-fire-department/verification.md) · [Independent public Lua sample](../engineering-samples/wizzard-physical-interaction-framework/README.md)

**Contribution and assets.** Kamil Chmielowski directed, integrated and locally playtested the project with AI-assisted implementation. The case study shares approved gameplay and original documentation, not private source, calibration or map files. [Ottoerich](https://github.com/Ottoerich/Fivem-sandy-Shores-Firestation-MLO) created the separate Sandy Shores station MLO used in development.

[Game UI/UX services](../services/game-ui-ux.md) · [Back to the engineering portfolio](../README.md)

**Working on something similar?** [FiveM gameplay or integration help](../services/game-development.md#primary-services) · [Contact](https://chm-interactive-showcase-kamil-cde9.vercel.app/contact)
