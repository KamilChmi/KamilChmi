# FORSAKEN: verification and roadmap

## Evidence ledger

| Evidence category | Supported claim | Limit |
| --- | --- | --- |
| Documented implementation | The v0.5.0B.2 development record describes gameplay, a staged encounter, world lifecycle, asset integration, diagnostics and update tooling. | Documentation is not an independent full test run. No runtime was launched for the portfolio update. |
| Static inventory | Version-scoped counts cover characters, clips, buildings, materials, texture maps and manifest entries. | These are reported development counts, not owner-authorship metrics, graphical acceptance or a new source audit. |
| Available checks | Rule tests, engine probes, patch/inventory checks and a 50-transition lifecycle scenario are documented. | No corresponding 50/50 result is established. |
| Earlier executed automation | Earlier development records show a world lifecycle verifier and limited Windows smoke checks. | A Windows smoke run used a temporary assertion adjustment, reported material errors and restored its previous install. This is diagnostic evidence, not a clean release certification or current-version pass. |
| Earlier owner graphical operation | v0.5.0A.2 + HF1: the owner used the in-game Waygate interface through Ashenhold → Ashenwild → Blackmere → Ashenhold with movement restored. | This was an earlier build and one observed route; it does not prove the latest inventory, traversal or network behavior. |
| Owner material-stage review | The v0.5.0B.2 follow-up records travel between Ashenhold and Blackmere and preliminary visual acceptance of the materials. | This is limited owner review, not certification of every building, Windows focus recovery, frame rate or complete playthrough. |

I document the development decisions, implementation and tests available for each build. I direct the project and review the engineering and procedural asset work. No private source, assets, raw logs or recordings are distributed here. The [independent public C# sample](../../engineering-samples/wizzard-combat-framework/README.md) has its own separate evidence and is not FORSAKEN code.

## Open acceptance and production work

- **Validation:** Traverse all documented interiors, test obstruction and travel failure/return cases with ordinary input, and verify focus recovery and performance on representative Windows hardware. These are open validation checks, not completed tests.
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

## December 19 installed baseline

I recorded C180 (0.5.0C.1.8.0) as my installed baseline, with 4,450 project entries checked. My C181 Warrior Rebirth notes record passing asset import, C# compilation, skeleton compatibility and installer regression checks. I have not established successful HF2 installation or visual acceptance in gameplay. [December checkpoint](../../development-log/2026/december.md#december-19-2026)

## December 17 baseline and update status

| Item | Evidence | What it does not establish |
| --- | --- | --- |
| C.1.7 ETERNAL DARKNESS | Earlier confirmed local baseline. The owner reviewed a short local night-city recording. A later C.1.7 preflight verified **4,346** static managed entries and native file hashes. | Not complete gameplay, performance, or release acceptance. |
| Original BLACK WORLD candidate | Package inspection reports **71** new OBJ meshes and a **4,421-file** managed target. | Not the verified target on the owner's installed copy, or a count of original source files. |
| Prior C171 installer runs | The initial no-op rejection was addressed; the next attempt stopped at preflight on an invalid relative ZIP path. | The failure did not show a C# compiler, Godot import, or gameplay regression in that attempt. |
| BLACK WORLD HF2 | The owner's Windows recovery log records `RolledBack` to 0.5.0C.1.7.1, **4,421/4,421** managed files verified, and successful asset import and C# compilation. | Confirms the restored local source and build preparation, not a gameplay or release pass. |
| HUMAN REBORN C.1.7.2 | Owner's Windows run imported assets and compiled C#, but Godot rewrote managed import metadata and final validation failed. A focused installer correction was prepared. | No successful Windows installation or gameplay acceptance of the corrected candidate is documented. |
| Earlier C.1.4 recovery | Local report records restoration to the **4,164-file** baseline after a failed C.1.5 update. | Not the same run as C171, and not a universal recovery guarantee. |

## Selected debugging cases

| Symptom | Cause or working diagnosis | Change and verification limit |
| --- | --- | --- |
| Camera passes through scenery or hides the character | Camera distance and scene collision did not agree in some geometries. | Spherecast and camera proxy revisions reported. Retest tight interiors, stairs, and fast turns. |
| Waygate breaks the return path | Scene loading and arrival/movement restoration needed a version-scoped fix. | The earlier three-region return trip was observed locally. Full destination and current-build coverage is open. |
| Shoulder armor or cloak looks wrong while moving | Fit, silhouettes and weights weren't consistent through motion. | Geometry, skin weights and attachment fitting revised. This is not proof of clipping-free animation. |
| Godot shader or material parse failures | Constructor types and material serialization did not match what the renderer/resource loader expected. | Static checks for scalar/type and `Color` constructors and adjusted shader/material data. Clean import and all render profiles remain separate checks. |
| PowerShell 5.1 rejects the plan or a required installer state is missing | JSON arrays and initialization didn't match the expected plan/state contract. | Adjusted plan parsing and initialization. Later package status is tracked separately. |
| Versions, resource stamps or texture names disagree | CP311/CP312 were distinct baselines; timestamps aren't content, and imported resources can map to renamed inputs. | Recovered the correct base, used three-way merge, explicit asset mapping, and hash checks. Retest cache invalidation when source or engine identity changes. |
| Repeated lighting generation and costly updates | Previously valid outputs weren't always reused or scoped to the changed regions. | Persistent fingerprints, selective GI baking, and distinct import/build steps. No controlled performance improvement or blanket cache correctness claimed. |
| BLACK WORLD preflight stops before writes | Identical replacement, then noncanonical ZIP path handling on Windows. | Remove the no-op and prepare HF2 path normalization. BLACK WORLD HF2 is now verified as the restored Windows baseline; see the recovery above. |

[Pipeline and rollback details](pipeline-4.md) · [Current world and graphics implementation](dynamic-world-systems.md)

### Join the conversation

See where I take FORSAKEN next, and discuss what you’d like to see in the [official WIZZARD Interactive Discord](https://discord.gg/K6xVHGqWfK).
