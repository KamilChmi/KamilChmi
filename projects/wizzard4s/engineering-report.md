# WIZZARD4S | Legacy MMORPG Engineering Portfolio

**Kamil Chmielowski · WIZZARD Interactive · Independent R&D**

**Current evidence: December 25, 2026 · HF35 local deployment / HF36 client candidate. Historical foundation: December 20, 2026 (HF11).**

[Project landing](README.md) · [30 chapters and 270 technical areas](engineering-history.md) · [Engineering diagrams](engineering-diagrams.md) · [Public samples](../../engineering-samples/wizzard4s/README.md)

I modernized parts of an inherited Windows MMORPG codebase and brought its Iberia world up on a native Direct3D 12 path in an isolated offline development build. I also recovered the build pipeline for seven legacy server components, restored two databases in a private diagnostic environment, and built verification into the handoff between those layers. My focus was making each result reproducible and keeping a failed check from silently becoming a deployment.

**Historical foundation, December 20:** I entered and navigated Iberia offline; a later Windows run passed the 210-second window scenario and 600-second stability scenario. All seven server components passed their strict **build-only** gate. The updated Control Server linked and passed binary and symbol checks; its artifacts were staged with the other server outputs, not activated. Online login, in-game character persistence and multiplayer were not verified for that historical baseline.

## December 25 milestones and evidence

| **7/7** | **167/181** | **25** | **17/17** |
| :---: | :---: | :---: | :---: |
| Local services running | SQL requirements covered (92.3%) | Gameplay handlers restored in prepared code | Scoped HF36 world-entry checks passed |

| Stage | Engineering achievement | Evidence and scope |
| --- | --- | --- |
| HF30 · Persistence Revolution | Transactional inventory and character saves; rollback on interrupted or incomplete SQL operations; corrected false success acknowledgments. | Reported implementation and MapServer compilation; not a production end-to-end persistence test. |
| HF31 · Database & Server Activation | SQL contracts, scoped permissions and cross-database integration; 76 → 167 of 181 SQL requirements (+91; 92.3%). Tested login, character creation, entry and save/logout contracts in isolated transactions. | Local development matrix and isolated tests; 14 requirements remain, not a game-completion percentage. |
| HF31 HF1–HF2 · Seven Servers Reborn | Seven Windows services running: Log, Control, Login, Patch, World, Map and Relay. | Reported controlled local deployment, exit 0. Service startup is not player authentication or gameplay. |
| HF32 · Online Infrastructure Verification | Six TCP endpoints available; real PatchServer negotiation and LoginServer address handoff. | Reported local infrastructure checks, not a successful player login. Remaining client authorization and interface gates identified. |
| HF33 · Gameplay Reborn | 25 original gameplay protocol handlers restored in prepared MapServer source; 873/873 protocol-compliance checks. | Source implementation and scoped checks, not live handler integration or multiplayer. |
| HF34 · Network & Gameplay Security | Defensive packet parsing, ownership and server-side movement/combat validation. | Reported 6/6 server builds, 46/46 gameplay checks, 16/16 malformed-packet checks; not a complete security audit. |
| HF35 · Gameplay Security & DX12 Foundations | Server-side position reconciliation, gameplay validation and transactional deployment; world-state module and diagnostic HUD prepared. | Reported 6/6 builds, 83/83 integration checks, 15/15 malformed-packet checks, 7/7 HUD checks, 5/5 rollback simulations; HF35 locally deployed with 7/7 services RUNNING. |
| HF36 · Native DX12 Client Integration | Connected world-state module to the real client packet path; corrected session initiation, entry ordering, relay handling and own-character position correction in candidate source. | 17/17 scoped entry checks; previously 9/15 (different suites). Three changed C++ files compiled; three of four fixes are compile-only evidence. Full link failed with 23 reported SafeSEH errors; no new client EXE or online session. |

**Current boundary:** HF35 is the locally deployed server baseline, with MapServer still in server-only mode. HF36 changes are a separate client candidate. Authorized client dependencies and test access, strict full-client linking, approved gameplay activation, authenticated entry into Iberia and real gameplay/persistence tests remain open. Private multiplayer requires a separate multi-client test. The existing offline executable was preserved but not rerun after HF36. Public standalone CI tests do not exercise the private game.

Evidence basis: December 25 development reports and owner Windows deployment receipts as summarized in project records. No independent rerun of the private game or full source audit was performed for this portfolio; raw logs, source, credentials and private configuration remain private.

[Architecture diagram](engineering-diagrams.md#december-25-current-integration) · [Runtime evidence](runtime-verification.md#december-25-runtime-and-candidate-evidence) · [Development chronology](../../development-log/2026/december.md#december-25-2026)

[Offline gameplay: Return to Iberia](https://youtu.be/N5HgFOyUruA) · [Existing case study](https://github.com/KamilChmi/KamilChmi/blob/main/case-studies/wizzard4s.md) · [SQL metadata article](https://github.com/KamilChmi/KamilChmi/blob/main/projects/wizzard4s/sql-server-consistency-guard.md)

## 1. Modernizing a legacy C++ Windows codebase

**Problem and cause.** The inherited Win32 client and service projects were tied to older compiler, SDK, library and project assumptions. Recorded failures included Winsock declarations, D3DX dependencies, variable scope, project inputs and mismatched native-library assumptions.

**What I changed.** I migrated the build to Visual Studio 2022 and MSVC v143. I worked through individual compile and link failures, fixed source and project inputs where needed, and split build, validation, deployment and launch so each could produce its own result. I used matching executable and debugger symbols as part of the build record.

**Result and limits.** The 00.8.5-era record documents native Windows compilation and local client entry. The later offline DX12 and strict server receipts establish separate, current milestones. Compiling a target does not validate every solution, configuration or inherited dependency. **Skills:** C++, Win32, MSVC, MSBuild, native dependencies, build graph diagnosis. **Evidence:** E1, E4, E5.

## 2. Direct3D 9 to native Direct3D 12

**Problem and cause.** Rebuilding the legacy client did not move its world onto a new graphics backend. A renderer preview also did not prove the real client could initialize the world, keep up with its lifecycle and accept player input. The migration required reconnecting rendering to actual game state.

**What I changed.** I developed the native DX12 path across local login and character preview, map activation, offline world entry and the frame loop. I instrumented startup and presentation, checked world loading and cancellation separately, and validated the Windows DXGI dependency before drawing conclusions about the graphics code.

**Result and limits.** The native offline build rendered Iberia and accepted movement. Windows HF3.4 passed its isolated world scenarios. The local compatibility client is not a strict production client. The footage is not evidence of full rendering parity, all-map coverage, online authentication or a measured DX12 speedup over D3D9. **Skills:** renderer integration, DXGI, Direct3D 12, client lifecycle and diagnostic instrumentation. **Evidence:** E1–E4.

## 3. Rendering architecture and GPU resource lifetime

**Problem and cause.** Under RAM pressure an adaptive geometry-cache ceiling fell from **384 to 112 MiB** while **1,406 resources** were pinned by the active frame. The old policy treated an eviction target as an allocation prohibition. Refusing to evict in-use buffers was correct, but **422 allocations** were rejected; all 48 retained detailed records pointed to terrain vertex buffers.

**What I changed.** I separated the soft trim target from the hard allocation gate. On a discrete GPU the reported design still checks GPU budget and available commit. On UMA it also considers host-memory availability. I kept resource retirement fence-aware and packed terrain-layer indices into one buffer per chunk without changing draw order.

**Result and limits.** The failure counters explain the original regression, and the later offline build passed stability scenarios. I do not have a matched post-fix capture proving how many rejections disappeared in the same scene, or comparative proof for every GPU architecture. The included C++ sample illustrates lifetime management with synthetic fence values; it does not operate a D3D12 device. **Skills:** synchronization, resource ownership, budget policy, geometry batching, UMA tradeoffs. **Evidence:** E2, E4.

## 4. Terrain, sky, fog, water and world rendering

**Problem and cause.** Early native runs showed black sky, missing distant geometry and sharp terrain-texture seams. Missing world passes and data bindings were identified in the development history. Not every visual difference has a separately isolated root cause.

**What I changed.** I restored sky and distant-world submission, connected fog color to map data, added a terrain transition layer, reintroduced a native water path, and instrumented sector transitions and frame completeness. I addressed equipment mesh rendering and added a skeletal-pose change check to distinguish a character that draws but never animates.

**Result and limits.** Owner footage demonstrates offline traversal and visible world geometry; it does not exercise every pass and asset combination. Sky, fog, water, terrain layering and animation changes are documented implementation milestones; visual parity and broad owner acceptance remain open. **Skills:** world streaming, material transitions, environment passes, mesh and animation integration, visual debugging. **Evidence:** E1, E2, E4.

## 5. Gameplay systems and client architecture

**Problem and cause.** A visible map is not playable by itself. The migrated path also needed to route input, camera state, character data, HUD updates and world readiness through the proper client lifecycle. A test rule requiring a pointer action could also reject ordinary manual play.

**What I changed.** I wired movement, camera and the native HUD into the world path, separated ordinary play from automated scenarios, and added probes for character resources and map activation. The development history reports 22 HUD bindings, local NPC data and name rendering, target UI, and initial selection work. I treat visible NPCs, selectability and functional dialogue as different checks.

**Result and limits.** Movement and camera control are supported by the owner-run offline capture; the automated client reported local HUD/world checkpoints. Independent confirmation for every binding, NPC selection and dialogue is incomplete. Combat, skills, quests, commerce, persistence and multiplayer are not established by this milestone. **Skills:** gameplay integration, input and state machines, UI/data binding, testable client architecture. **Evidence:** E1, E2, E4.

## 6. Server Reborn: seven strict builds

**Problem and cause.** The server code arrived as several interdependent x86 projects rather than one build target. Compatibility issues spanned project metadata, generated inputs, legacy library dependencies and incompatible source variants. The late Relay build required source compatibility work, not simply repackaging the other outputs.

**What I changed.** I recovered Login and Map first, then extended the same build and evidence gates to the remaining targets. I retained previously accepted artifacts while resolving the remaining build errors and kept later Control Server work isolated from the accepted set.

| Server component | Last supported result |
|---|---|
| Login | Strict x86 build and binary validation. Initial result: 72 SafeSEH handlers. |
| Map | Strict x86 build and binary validation. Initial result: 510 SafeSEH handlers. |
| Control | Strict baseline build; updated HF8 EXE/PDB/MAP validated, included in HF9 staging. |
| World | Included in the seven-component strict build-only pass. |
| Patch | Included in the seven-component strict build-only pass. |
| Relay | Included in the final seven-component pass after the compatibility recovery. |
| Logging | Included in the seven-component strict build-only pass. |

**Result and limits.** Final Rebirth HF6 reports seven strict **build-only** passes. The associated **21 artifact identities** cover seven sets of EXE, PDB and MAP; that number is not a test count or service count. The later HF9 checks of **24/24 input identities** and **9/9 HF8 evidence files** are different denominators. No service startup or multiplayer readiness followed from these December 19–20 build and staging results alone. **Skills:** multi-target build orchestration, native compatibility, dependency integration, release traceability. **Evidence:** E5, E7, E8.

## 7. SQL Server backup recovery, metadata and runtime configuration

**Problem and cause.** A valid backup does not prove that the recovered databases are suitable for game runtime. The Windows diagnostics surfaced inconsistent read-only observations, mismatches between the available schema and some C++ SQL declarations, and missing approved configuration. The underlying trigger of recurring read-only drift was not established.

**What I changed.** I separated backup verification, isolated restoration, structural checks, database-catalog observations, x86 ODBC connectivity and runtime configuration into distinct gates. I compared state from independent connection contexts and distinguished names found in source from the paths reached by a compiled build. My public SQL article shows a parameterized lookup and a fail-closed read-only check as an **illustrative reconstruction**, not tested on my Windows environment or deployed.

**Result and limits.** Windows evidence records two verified backup candidates, then a completed private restore that still required structural review. Restore diagnostics recorded two successful CHECKDB checks. The HF4.8 administrative run recorded an x86 ODBC pass against two databases and reviewed **338 references**: **194 available matches, 3 signature mismatches, 16 not found, 34 ambiguous, 91 lexical-only**. The HF4.9 HF1 archive records successful **sampled** metadata continuity after administrative correction; it did not rerun ODBC, prove the path reached by the executable, authorize runtime or start services. These were isolated diagnostics, not configuration of a writable live environment. **Skills:** SQL Server recovery, ODBC integration, metadata validation, reproducible diagnostics, least-privilege separation. **Evidence:** E6, E8, E9.

## 8. Compilation, linking and binary security checks

**Problem and cause.** A legacy verifier produced a false negative on a real SafeSEH image by rejecting a valid short-form load-configuration directory before checking the structure it pointed to. A custom parser can be internally consistent and still misread a native image.

**What I changed.** I compared native tool output with bounds-checked PE32 inspection, validated x86 architecture and required security properties, and checked that CodeView/PDB identity matched. For the later Control Server candidate I linked the already compiled inputs and retained the EXE, PDB and MAP together. The strict gate required both parser and native tool agreement before staging.

**Result and limits.** The HF8 Windows archive records native link exit **0**, **101** validated SafeSEH handler entries, ASLR and DEP flags present, native load-configuration agreement, matching symbol identity and **zero** unmet strict predicates. It records **21** unchanged accepted baseline identities. This is a server binary result, not a penetration test or a claim that the offline client satisfies the strict release policy. **Skills:** COFF/PE concepts, native linking, PDB correlation, debugging binary validators, fail-closed artifact promotion. **Evidence:** E5, E7.

## 9. Debugging and regression recovery

**Problem and cause.** An early native access violation was traced with matching EXE/PDB evidence to a dialog close path that could pop an empty stack. A different failure class appeared in offline stability: process responsiveness and successful Present calls could coexist with stuck termination or long gaps in eligible world frames. The suite also had an independent batch-catalog failure.

**What I changed.** I added the dialog guard to the affected paths and used build identity plus symbols to make the diagnosis reproducible. For runtime, I treated process health, accepted world frames, window state, termination signals and exit as separate observations. I tracked monotonic timing, frame gaps and window restoration, and kept ordinary launch free of automated acceptance prerequisites.

**Result and limits.** A diagnostic run recorded **899.67 seconds** of monitoring, **12,439** successful presentation returns and **0 unsafe** samples; that run did not establish test termination. In a separate later HF3.4 run, WorldWindow and WorldStability passed, with **238.702 s** and **628.357 s** of total harness time respectively. The same receipt retained **Batch FAIL** and **visual review required**. The original dialog guard has a documented diagnosis and change, not an independently rerun targeted regression in the available evidence. **Skills:** native crash triage, debugger symbols, state-based test design, failure isolation and regression recovery. **Evidence:** E1–E4.

## 10. PowerShell automation and transactional patching

**Problem and cause.** Rebuilding or rewriting accepted files on every launch slowed iteration and blurred which binary was being tested. An interrupted update also exposed a Windows PowerShell 5.1 file replacement issue: the original replacement call lacked a usable backup path.

**What I changed.** I split Fast Start from rebuild, indexed outputs, and used incremental receipts instead of treating every change as a clean build. I introduced preflight identity checks, staging, backup-and-restore behavior and resume gates. I corrected the file-replacement contract and used explicit candidate states so successful preparation could not be mistaken for activation. HF9 reused the accepted HF8 executable rather than recompiling it.

**Result and limits.** The HF9 console confirms package integrity, transaction fixtures, **24/24** source-artifact identities and **9/9** HF8 report matches. It ends **STAGED_NOT_ACTIVATED**: no service start, no SQL changes, no runtime authorization. Fixtures validate the tested paths, not every power-loss or concurrent-install scenario. **Skills:** PowerShell 5.1, MSBuild orchestration, integrity manifests, staged deployment, rollback and safe failure modes. **Evidence:** E2, E5, E8.

## 11. Performance and what I measured

| Observation | Measurement and scope | What I can conclude |
|---|---|---|
| Historical D3D9 billboard CPU phase | 89.301 to 18.764 ms, two owner captures, about 79% lower | A promising profiling signal. Scene and workload were uncontrolled; not attributable to DX12. |
| Historical D3D9 measured Present rate | 3.35 to 4.70 per second, same historical comparison | Better in those captures; neither suggests a production frame rate. |
| Build duration across milestones | 45m 36s; 9m 10s; 52.35s; 15.41s | Different scopes and cache conditions. These show iteration cases, not a controlled speedup factor. |
| Earlier launcher overhead | 285.35 ms recorded once | Launcher work only; not time to an interactive world. |
| Later HF3.4 stability launch | 652.67 ms launcher overhead; 290 stability monitor samples | A different run; no launcher regression claim from the two readings alone. |
| Stability acceptance | 600-second world-stability scenario passed; 628.357s harness elapsed | Bounded local scenario. No sustained-FPS, long-session, visual or online claim. |

I targeted billboard scheduling, render-state churn, shadow batching and working-set pressure. I used CPU spans, memory and resource counters, and frame data to decide what to investigate rather than relying on a single FPS reading. I would compare future builds on the same machine, fixed scene/camera path and settings, with cold/warm runs reported separately and median/p95 frame times. **Skills:** instrumentation, bottleneck attribution, measurement boundaries and test design. **Evidence:** E1–E4.

## 12. Current state and what blocks online gameplay

**Current as of December 25:** 7/7 local services RUNNING after HF35; 167/181 SQL requirements; HF36 compiled candidate only. No fully linked HF36 client, online gameplay or private multiplayer. See the [current evidence table](#december-25-milestones-and-evidence) above for remaining gates.

**Historical baseline as of December 20 (HF11):**

| Layer | State at December 20 cutoff |
|---|---|
| Native DX12 client | Implemented and tested offline. Production client and full visual acceptance remain open. |
| Seven server components | Strict compiled/linked baseline. |
| Updated Control Server | Strictly validated EXE/PDB/MAP; staged, not deployed. |
| Database diagnostics | Backups checked; private restore and administrative diagnostics completed in their documented scopes. No current online runtime configuration. |
| Runtime | Not authorized or activated. No verified current end-to-end session. |

At the December 20 checkpoint, compatible authorized client dependencies, login and persistence contracts, service/database configuration, and runtime authorization were listed as prerequisites. The HF10 review identified unresolved prerequisites. The HF11 Windows execution confirmed **INACTIVE_TOOLING_PREPARED**, **21/21 HF9 artifacts matched**, and its transaction fixtures passed; runtime authorization was not granted, no services started, SQL was unchanged, and gameplay did not run. I did not perform a full private source audit or re-execute the game for this documentation.

The HF11 package records **28/28 portable development fixtures**: configuration 11/11, COFF 10/10 and SQL contracts 7/7. This is separate from the Windows preparation receipt and from the public sample tests. The HF5 evidence records **206 SQL dependency assessment records** alongside **338 references and 60 procedure shapes**; those are counts of analyzed evidence, not 206 verified runtime dependencies.

## The three case studies I would lead with

1. **Why an adaptive cache starved a frame** for rendering and engine roles. Start with the 384→112 MiB incident, show the competing invariants, then pair the public C++ sample with the offline gameplay and the stated evidence limit.
2. **How I proved a world test had really passed** for gameplay, systems and tools roles. Contrast Present and heartbeat with accepted world frames and termination; show the later PASS alongside the batch and visual gates that remained open.
3. **How I recovered seven builds and moved from staging to controlled local deployment** for native tools and infrastructure roles. Trace the HF8 binary/symbol receipt, HF9 staging and HF11 preparation, then the December 25 SQL recovery and HF35 deployment while preserving the distinction between service readiness and gameplay.

### Evidence notes

| ID | Evidence used | Boundary |
|---|---|---|
| E1 | Public case-study history and owner gameplay captures | Historical D3D9 footage and current DX12 footage are different runs. |
| E2 | December 9–17 engineering history and incident notes | Implementation claims and reported counters, not a full source audit or a rerun of every subsystem. |
| E3 | December 17 Windows monitor diagnostic | Responsiveness and presentation; separate from formal acceptance. |
| E4 | December 18 Windows HF3.4 console | Isolated offline receipt. Batch catalog failed; visual review remained required. |
| E5 | December 19 Server Reborn and Final Rebirth HF6 Windows receipts | Strict build-only result. |
| E6 | December 19 Windows backup/restore console and HF4.8 diagnostics | Backup, private restore, catalog and connectivity checks; not live service credentials or successful game queries. |
| E7 | December 20 HF8 Windows evidence archive | Archive integrity, native PE reports, linked candidate and symbol verification; no deployment. |
| E8 | December 20 HF9 Windows staging console and HF10 blocker review | Staging executed; HF10 review is not an execution receipt. |
| E9 | Windows HF4.9 HF1 administrative evidence archive | Sampled continuity and schema review; ODBC explicitly not rerun, no service starts. |
| E10 | HF5 HF1 evidence result and HF11 package verification receipt and Windows preparation console | 206 dependency records and 60 procedure shape records in HF5; 28 portable fixtures and a separate inactive Windows preparation in HF11. No authorization or activation. |
| E11 | December 25 owner and engineering reports: HF30–HF32 | Transactional-save implementation, SQL matrix, reported 7/7 local startup, six TCP endpoints and patch negotiation; no end-to-end gameplay. |
| E12 | December 25 reports: HF33–HF35 | Prepared handlers, scoped protocol and gameplay checks, build receipts, reported local HF35 deployment; not independent production security or persistence validation. |
| E13 | December 25 HF36 candidate report | Scoped entry suite, three compile receipts and failed strict full link; no new executable or online session. |

**Publication boundary.** I document my modernization and integration work, not authorship of the original game, engine, third-party code or game assets. The accompanying samples are standalone demonstrations inspired by the engineering problems. They are not extracted game code and should not be cited as tests of the game. This public report contains no private archives, configuration values, database contents, proprietary source or binaries.

### Join the conversation

Follow WIZZARD4S’s offline Iberia progress and engineering notes in the [official WIZZARD Interactive Discord](https://discord.gg/K6xVHGqWfK).
