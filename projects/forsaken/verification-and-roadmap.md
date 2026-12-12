# FORSAKEN: verification and roadmap

## Evidence ledger

| Evidence category | Supported claim | Limit |
| --- | --- | --- |
| Documented implementation | The v0.5.0B.2 ASTRA report describes gameplay, a staged encounter, world lifecycle, asset integration, diagnostics and update tooling. | Documentation is not an independent full test run. No runtime was launched for the portfolio update. |
| Static inventory | Version-scoped counts cover characters, clips, buildings, materials, texture maps and manifest entries. | These are reported development counts, not owner-authorship metrics, graphical acceptance or a new source audit. |
| Available checks | Rule tests, engine probes, patch/inventory checks and a 50-transition lifecycle scenario are documented. | No corresponding 50/50 result is established. |
| Earlier executed automation | Earlier development records show a world lifecycle verifier and limited Windows smoke checks. | A Windows smoke run used a temporary assertion adjustment, reported material errors and restored its previous install. This is diagnostic evidence, not a clean release certification or current-version pass. |
| Earlier owner graphical operation | v0.5.0A.2 + HF1: the owner used the in-game Waygate interface through Ashenhold → Ashenwild → Blackmere → Ashenhold with movement restored. | This was an earlier build and one observed route; it does not prove the latest inventory, traversal or network behavior. |
| Owner material-stage review | The v0.5.0B.2 follow-up records travel between Ashenhold and Blackmere and preliminary visual acceptance of the materials. | This is limited owner review, not certification of every building, Windows focus recovery, frame rate or complete playthrough. |

Public documentation is a summary of supplied private development records. The project is directed and reviewed by the owner and uses AI-assisted engineering and procedural asset workflows. No private source, assets, raw logs or recordings are distributed here. The [independent public C# sample](../../engineering-samples/wizzard-combat-framework/README.md) has its own separate evidence and is not FORSAKEN code.

## Open acceptance and production work

- **Validation:** Traverse all documented interiors, test obstruction and travel failure/return cases with ordinary input, and verify focus recovery and performance on representative Windows hardware. These are open project gates, not a request for the owner to run tests for this portfolio update.
- **Current world work:** Ashenhold market, street detail, interiors, furnishings and environmental storytelling are in development after v0.5.0B.2. Existing geometry and markers prepare for those systems without counting them as finished.
- **RPG roadmap:** C.1 has initial citizens and dialogue; C.1.1 delivers the first item, inventory, equipment and weapon-merchant source. Broader character creation, classes, leveling, loot, crafting, quests and expanded regions remain planned.
- **Release:** Steam is a long-term target. Release preparation and evaluation of cooperative architecture are future work. There is no public build, verified multiplayer or Steam availability claimed here.

[Technical overview](README.md) · [FORSAKEN case study](../../case-studies/forsaken.md)

## Version-scoped inventory and acceptance

| Milestone | Manifest-managed files |
| --- | ---: |
| B.1 HF3 | 1,192 |
| B.1.1 HF1 | 1,237 |
| B.2 | 1,300 |
| B.3 | 2,306 |
| B.4 | 2,613 |
| B.5 HF1 | 2,889 |
| B.5.1 HF1-compatible | 3,029 |
| B.5.2 | 3,090 |
| B.6 | 3,162 |
| C.1 HF1 | 3,209 |
| C.1.1 | 3,269 |

C.1.1 adds one release manifest outside the 3,269 managed entries and is about 394 MiB uncompressed. The report inventories 100 C# files / 11,725 physical lines, 90 Python / 13,670 and 24 PowerShell / 1,840: 214 files and 27,235 lines including comments and blanks. It also lists 28 shaders, 31 CMD scripts, 446 Godot scenes, 147 TRES resources, 35 GLB, 1,795 OBJ, 234 PNG and 104 JSON files. These are counts of files, including generated components and variants, not unique hand-modeled assets or manual authorship.

| Evidence level | Scope |
| --- | --- |
| Supplied static audit | Exact baseline reconstruction plus ten successive updates reported without detected manifest hash mismatch; not independently replayed for the portfolio. |
| Owner runtime | C.1 HF1 launched with selected citizen presence and dialogue observed; earlier recordings show selected exploration, combat and travel, not a full acceptance sweep. |
| Owner-run benchmark | B.6, 720p Compatibility/OpenGL, 131.98 FPS average and 43.85 FPS 1% low; no raw CSV supplied or C.1.1 result. |
| Delivered source | C.1.1 NPC and local RPG item systems; unsuccessful file replacement/rollback on owner installation. Build and runtime remain pending. |
| Planned | Broader progression, complete economy, production acceptance and release. No current multiplayer implementation. |

[Citizens](npc-systems.md) · [Items](rpg-item-systems.md) · [Benchmark](performance-engineering.md) · [Delivery incident](development-infrastructure.md)
