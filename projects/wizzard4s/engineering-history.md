# WIZZARD4S | Development history and engineering catalogue

[Project landing](README.md) · [Engineering report](engineering-report.md) · [Public samples](../../engineering-samples/wizzard4s/README.md)

I consolidated two overlapping audits into **30 chapters and 270 unique technical areas**. Both audits enumerate the same numbered areas. These are topics, symptoms, design changes, diagnostic checks and open questions, not 270 resolved bugs. The note before each section states the highest documented evidence for that group, not the status of each item.

## December 25 — Server Reborn and native DX12 integration

The numbered 30-chapter catalogue below preserves the earlier development history; the new milestone record adds December 25 without renumbering its 270 technical areas.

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

[Full evidence and limits](engineering-report.md#december-25-milestones-and-evidence) · [December development log](../../development-log/2026/december.md#december-25-2026).

## 1. Project Overview

I use this catalogue to track the scope of my work, including open questions and planned checks. The index is not a defect closeout or a claim that I independently verified every line.

## 2. DirectX 9 Performance Engineering

I started with a D3D9 profiling baseline. The measured billboard CPU span fell from 89.301 to 18.764 ms across two historical captures; the scenes were not controlled. I do not attribute any of that difference to DX12.

| ID | Technical area |
|---:|---|
| 1 | Extremely low rendering performance. |
| 2 | Excessive rendering calls. |
| 3 | Inefficient billboard rendering. |
| 4 | Redundant render-state changes. |
| 5 | Inefficient geometry submission. |
| 6 | Vertex buffer management limitations. |
| 7 | Index buffer management limitations. |
| 8 | Texture handling inefficiencies. |
| 9 | Legacy rendering architecture limitations. |
| 10 | Insufficient performance instrumentation. |

## 3. Rendering Architecture Modernization

I brought up a native Direct3D 12 path and exercised it in offline Iberia. A working path is not a complete migration or proof of rendering parity.

| ID | Technical area |
|---:|---|
| 11 | Legacy Direct3D device dependencies. |
| 12 | DirectX 9 fixed-function rendering assumptions. |
| 13 | Hundreds of source files referencing historical graphics interfaces. |
| 14 | Compatibility between legacy rendering structures and DirectX 12. |
| 15 | Native D3D12 device initialization. |
| 16 | Graphics command queue initialization. |
| 17 | Command allocator lifecycle management. |
| 18 | Command list recording and execution. |
| 19 | GPU synchronization through fences. |
| 20 | Swap-chain integration. |
| 21 | Native frame presentation. |
| 22 | Explicit graphics resource state management. |
| 23 | Pipeline state configuration. |
| 24 | Shader-based rendering migration. |
| 25 | HLSL integration. |
| 26 | Native indexed geometry submission. |
| 27 | Instanced rendering integration. |
| 28 | DDS texture compatibility. |
| 29 | GPU skinning integration. |
| 30 | Legacy skeletal animation compatibility. |

## 4. Window, Interface and Application Integration

I had to connect the renderer to the original window, UI, input and frame lifecycle. The offline receipt covers a bounded test, not all UI behavior.

| ID | Technical area |
|---:|---|
| 31 | Integration with the original Win32 application window. |
| 32 | Integration with the legacy Win32 message procedure. |
| 33 | Window-message processing compatibility. |
| 34 | Login scene rendering. |
| 35 | Integration with the legacy UI definition system. |
| 36 | Static interface rendering. |
| 37 | HUD rendering migration. |
| 38 | Input and simulation integration. |
| 39 | Frame lifecycle coordination. |
| 40 | Separation of application responsiveness from rendering progress. |

## 5. Graphics Driver and Rendering Failures

I tracked driver failures, DXGI dependency mismatches and rendering stalls independently. I keep crash observations separate from confirmed root causes.

| ID | Technical area |
|---:|---|
| 41 | Intel graphics driver instability. |
| 42 | GPU timeout detection and recovery events. |
| 43 | Windows LiveKernelEvent 141. |
| 44 | Historical vendor graphics-driver fault. |
| 45 | Blocking Present operations. |
| 46 | Rendering and loading-thread contention. |
| 47 | Expensive world-object rendering. |
| 48 | Native graphics device failure diagnostics. |
| 49 | DXGI runtime compatibility problems. |
| 50 | Incorrect graphics dependency recovery assumptions. |

## 6. GPU Upload and Memory Management

I separated trimming from allocation admission and kept resources alive until the GPU was finished. The 384 to 112 MiB figures were adaptive cache ceilings during a failure, not memory before and after the fix.

| ID | Technical area |
|---:|---|
| 51 | Exhaustion of the original 32 MiB upload buffer. |
| 52 | Large numbers of rejected world-resource submissions. |
| 53 | Geometry upload rejection. |
| 54 | GPU resource allocation pressure. |
| 55 | Excessive retained resource memory. |
| 56 | Resource-cache admission limitations. |
| 57 | Cache eviction behavior. |
| 58 | Resource lifetime management. |
| 59 | Protection of pinned resources. |
| 60 | Unified-memory architecture constraints. |
| 61 | Index-buffer memory efficiency. |
| 62 | Separation of soft cache eviction from hard allocation limits. |

## 7. Iberia World Reconstruction

I brought the world data and rendering passes together toward playable Iberia. Offline captures and the test suite verify parts of that work; deployment and world-server integration do not follow from the footage.

| ID | Technical area |
|---:|---|
| 63 | World-map activation. |
| 64 | Map-resource loading. |
| 65 | Legacy map identity and position integration. |
| 66 | Terrain geometry submission. |
| 67 | Legacy terrain texture-stage compatibility. |
| 68 | Terrain material transitions. |
| 69 | BSP resource integration. |
| 70 | World-object rendering. |
| 71 | Billboard integration. |
| 72 | Missing or black sky rendering. |
| 73 | Distant landscape silhouettes. |
| 74 | Environmental fog. |
| 75 | Map-specific atmospheric colors. |
| 76 | Native water rendering. |
| 77 | NPC rendering. |
| 78 | NPC name-label rendering. |
| 79 | Character animation integration. |
| 80 | Camera positioning and collision behavior. |

## 8. Character and NPC Interaction

I separate rendered NPCs and HUD state from working dialogue, trading, quest, combat and persistence behavior. The latter are not established by this checkpoint.

| ID | Technical area |
|---:|---|
| 81 | Legacy character selection behavior. |
| 82 | Mouse-based world-object selection. |
| 83 | Right-click NPC targeting. |
| 84 | NPC target information. |
| 85 | NPC portrait and health-bar presentation. |
| 86 | NPC dialogue integration. |
| 87 | Server-dependent merchant interaction. |
| 88 | Server-dependent quest interaction. |
| 89 | Skill and learned-ability state integration. |
| 90 | Inventory and character-state dependencies. |

## 9. Native Rendering Lifecycle

I separated valid world frames, window state, process responsiveness and termination. A successful Present can occur without a playable world frame.

| ID | Technical area |
|---:|---|
| 91 | Application responsiveness despite interrupted rendering. |
| 92 | Extended gaps between valid frames. |
| 93 | Rendering lifecycle termination inconsistencies. |
| 94 | Incorrect validation of shutdown timestamps. |
| 95 | Equal-timestamp lifecycle event handling. |
| 96 | Wall-clock duration versus active rendering duration. |
| 97 | Incorrect stability acceptance based only on process lifetime. |
| 98 | Independent health monitoring. |
| 99 | Detection of incomplete world frames. |
| 100 | Camera collision producing invalid visual acceptance conditions. |
| 101 | Character visibility loss in first-person camera positions. |
| 102 | Rendering recovery after incomplete frames. |
| 103 | Window minimization and restoration. |
| 104 | Safe world cancellation. |
| 105 | Clean application shutdown. |

## 10. Automated Offline Stability Acceptance

I recorded WorldSmoke, WorldWindow and WorldStability PASS in the HF3.4 offline run; the batch catalog failed and visual review remained open.

## 11. Compiler and Source Compatibility

I moved native builds onto MSVC v143 and worked through compiler, ABI and ownership regressions. Independent full reruns are not available for every earlier defect.

| ID | Technical area |
|---:|---|
| 106 | Historical Visual C++ project compatibility. |
| 107 | Migration toward the modern MSVC v143 toolset. |
| 108 | Legacy C++ compiler assumptions. |
| 109 | Missing or incompatible declarations. |
| 110 | Source-level integration regressions. |
| 111 | Incorrect object-ownership scope. |
| 112 | BSP resource ownership and release behavior. |
| 113 | Visibility of an offline-world state declaration. |
| 114 | Legacy ATL implementation dependencies. |
| 115 | Obsolete ATL source inclusion. |
| 116 | ATL and MFC compatibility. |
| 117 | Static library compatibility. |
| 118 | x86 architecture preservation. |
| 119 | C++ runtime compatibility. |
| 120 | Linker configuration compatibility. |

## 12. Incremental Build Pipeline

I separated cold build, incremental rebuild, artifact validation, recovery and launch. The logged times span different scopes, so I do not quote a single speedup.

| ID | Technical area |
|---:|---|
| 121 | Excessive full-build duration. |
| 122 | Unnecessary recompilation. |
| 123 | Repeated verification of unchanged files. |
| 124 | Incremental source deployment. |
| 125 | Build dependency tracking. |
| 126 | Source identity verification. |
| 127 | Artifact integrity verification. |
| 128 | Interrupted installation recovery. |
| 129 | Atomic file replacement. |
| 130 | Transactional rollback. |

## 13. Seven-Server Modernization

I reached seven strict build-only PASS results. The associated 21 identities are EXE, PDB and MAP sets, not operational services.

| ID | Technical area |
|---:|---|
| 131 | Legacy server project modernization. |
| 132 | Server-specific compiler compatibility. |
| 133 | Obsolete ATL dependencies in Log Server. |
| 134 | Relay Server protocol compatibility. |
| 135 | Character identity-change message compatibility. |
| 136 | Historical country-state synchronization. |
| 137 | Incompatible meeting-room function signatures. |
| 138 | Missing historical runtime headers. |
| 139 | Recovery of source identities. |
| 140 | Modern executable security requirements. |
| 141 | Strict linker validation. |
| 142 | Executable and debug-symbol consistency. |
| 143 | Preservation of accepted server artifacts. |

## 14. Modern Security Compatibility

I checked required metadata with independent native tools as well as a strict validator. The HF8 Control EXE had 101 validated SafeSEH entries; this is not a claim about the offline client.

| ID | Technical area |
|---:|---|
| 144 | SafeSEH compatibility. |
| 145 | Legacy static libraries without required security metadata. |
| 146 | LNK2026 linker failures. |
| 147 | LNK1281 linker failures. |
| 148 | x86 executable validation. |
| 149 | ASLR verification. |
| 150 | DEP verification. |
| 151 | PDB identity consistency. |
| 152 | MAP file validation. |
| 153 | SafeSEH handler-table inspection. |
| 154 | Incorrect executable metadata parser results. |
| 155 | Independent validation using Microsoft binary inspection tools. |

## 15. Legacy client SDK compatibility

I kept the authorized compatible legacy SDK as a release prerequisite. The older compatibility trial did not satisfy strict client release policy, and I do not present it as a production build.

| ID | Technical area |
|---:|---|
| 156 | Compatibility with the authorized legacy client SDK libraries. |
| 157 | Static versus dynamic C++ runtime requirements. |
| 158 | Legacy single-threaded runtime variants. |
| 159 | COFF library inspection. |
| 160 | External symbol compatibility. |
| 161 | Missing SafeSEH-compatible object metadata. |
| 162 | Historical SDK generation identification. |
| 163 | Authorized SDK availability. |
| 164 | Legitimate licensing and runtime authorization requirements. |

## 16. Historical Database Restoration

I verified backup identities and restored two copies privately for diagnostics. I did not configure game services to use those databases in a live runtime.

| ID | Technical area |
|---:|---|
| 165 | Missing original database backups. |
| 166 | Historical backup discovery. |
| 167 | Backup provenance verification. |
| 168 | Backup identity verification. |
| 169 | SQL Server version compatibility. |
| 170 | Backup metadata inspection. |
| 171 | Database file-list inspection. |
| 172 | Backup integrity verification. |
| 173 | SQL Server installation failure. |
| 174 | SQL installer could not determine the baseline version. |
| 175 | SQL installer diagnostic code. |
| 176 | Shared SQL Server isolation. |
| 177 | Unresolved database principal permissions. |
| 178 | Private SQL instance provisioning. |
| 179 | LocalDB availability. |
| 180 | Database restoration into an isolated environment. |
| 181 | Database file ownership verification. |
| 182 | Database consistency checks. |

## 17. Database State Consistency

I compared catalog and current-database contexts. An administrative correction passed sampled continuity, but this did not prove continuity forever or explain the original drift.

| ID | Technical area |
|---:|---|
| 183 | Unexpected READ_WRITE database state. |
| 184 | Inconsistent master-context metadata. |
| 185 | Inconsistent target-database metadata. |
| 186 | Database identity verification. |
| 187 | Database context switching. |
| 188 | Metadata authority verification. |
| 189 | SqlDataReader and DataTable consistency. |
| 190 | Independent SQL connection management. |
| 191 | Private database state correction. |
| 192 | Database state continuity across diagnostic boundaries. |
| 193 | Database state continuity after restart. |
| 194 | SQL Server diagnostic log investigation. |
| 195 | Automatic database closure investigation. |
| 196 | Parameterized metadata queries. |
| 197 | Structured fail-fast diagnostics. |

## 18. x86 ODBC Integration

I verified x86 ODBC connectivity in the HF4.8 administrative run. The later HF4.9 HF1 used the prior result and did not rerun ODBC.

| ID | Technical area |
|---:|---|
| 198 | Legacy x86 database connectivity. |
| 199 | ODBC driver discovery. |
| 200 | Compatibility with modern Microsoft ODBC drivers. |
| 201 | 32-bit versus 64-bit PowerShell behavior. |
| 202 | Child-process execution-policy restrictions. |
| 203 | PowerShell script execution failures. |
| 204 | Connection-context verification. |
| 205 | ODBC database identity validation. |
| 206 | Service-to-database routing. |
| 207 | Historical DSN configuration recovery. |

## 19. Historical Schema Investigation

I tracked 338 audited references, 206 dependency records and 60 observed procedure shapes as different evidence sets. A reference scan cannot prove compiled reachability.

| ID | Technical area |
|---:|---|
| 208 | Stored procedure discovery. |
| 209 | Table and view reference discovery. |
| 210 | Cross-database dependency analysis. |
| 211 | Missing database objects. |
| 212 | Ambiguous database object references. |
| 213 | Historical external-server dependencies. |
| 214 | SQL parameter-count discrepancies. |
| 215 | SQL parameter-direction discrepancies. |
| 216 | Fixed-width SQL character padding. |
| 217 | Lexical references versus compiled reachability. |
| 218 | Runtime dependency classification. |
| 219 | Dynamic SQL verification limitations. |

## 20. Regional Login Contract

I separated the normal login signature from regional variants. A compatible observed shape is not proof of the route the compiled executable will take.

| ID | Technical area |
|---:|---|
| 220 | Standard Login procedure compatibility. |
| 221 | Regional login procedure compatibility. |
| 222 | Regional build configuration. |
| 223 | Authentication provider dependencies. |
| 224 | Additional parameter in a regional login contract. |
| 225 | Query preparation during server initialization. |

## 21. Version Management Contract

I documented the version-contract discrepancy and a build-side correction. A strict link receipt is not a database write or runtime execution receipt.

| ID | Technical area |
|---:|---|
| 226 | C++ version-update parameter mismatch. |
| 227 | Historical version-channel parameter handling. |
| 228 | SQL-side version-number calculation. |
| 229 | Preservation of administrative permissions. |
| 230 | Preservation of separate version-channel semantics. |

## 22. Recall Persistence Contract

I kept the recall persistence contract open. A matching parameter count by itself does not establish save/load semantics or protect existing data.

| ID | Technical area |
|---:|---|
| 231 | Character persistence parameter mismatch. |
| 232 | Application-side write contract parameter count. |
| 233 | Observed database procedure parameter count. |
| 234 | Recall identifier handling. |
| 235 | Incorrect or ambiguous persistence-table semantics. |
| 236 | Historical commented-out insertion behavior. |
| 237 | Potential character-data loss. |
| 238 | Save and load consistency. |

## 23. Windows Automation and Transactional Installation

I staged, checked and promoted artifacts separately, with negative fixtures and rollback in the deployment workflow. The sample is synthetic and not the original installer.

| ID | Technical area |
|---:|---|
| 239 | PowerShell 5.1 compatibility. |
| 240 | JSON deserialization differences. |
| 241 | Single-element collection handling. |
| 242 | Nested-array preservation. |
| 243 | Incorrect evidence counts. |
| 244 | Empty collection handling. |
| 245 | Invalid collection handling. |
| 246 | Unexpected source baseline hashes. |
| 247 | Incorrect installation assumptions. |
| 248 | Temporary-directory management. |
| 249 | Interrupted deployment recovery. |
| 250 | Source-overlay deployment. |
| 251 | SHA-256 package verification. |
| 252 | Atomic installation. |
| 253 | Idempotent preparation. |
| 254 | Accepted artifact preservation. |
| 255 | Transactional rollback. |

## 24. Service Configuration and Authorization

I prepared offline configuration and readiness checks without opening service access or weakening the release gate. Approved, complete runtime configuration remains a prerequisite.

| ID | Technical area |
|---:|---|
| 256 | Missing historical service configuration. |
| 257 | Seven-server dependency mapping. |
| 258 | Service-specific configuration readers. |
| 259 | Database routing configuration. |
| 260 | Regional configuration consistency. |
| 261 | Startup sequencing. |
| 262 | Dedicated service identities. |
| 263 | Filesystem permission boundaries. |
| 264 | Automatic startup prevention. |
| 265 | Health monitoring. |
| 266 | Orderly service shutdown and verifiable terminal states. |
| 267 | Runtime authorization. |
| 268 | Signed executable authorization. |
| 269 | Separation of local development safeguards from vendor licensing. |
| 270 | Preservation of accepted runtime artifacts. |

## 25. Integrated HF11 Preparation

I reviewed the package receipt for 11 configuration, 10 COFF and 7 SQL portable fixtures. Windows verified inactive preparation and 21/21 HF9 artifact matches; it did not activate anything.

## 26. Verified and Reported Milestones

I keep offline gameplay, binary validation, database diagnostics and runtime authorization on separate lines so a pass at one stage cannot imply a later pass. As of December 25, HF35 local deployment and seven running services are reported; HF36 remains an unlinked client candidate. [Evidence register](engineering-report.md#december-25-milestones-and-evidence).

## 27. Remaining Engineering Objectives

| Roadmap stage · December 25 | Status |
| --- | --- |
| Native DX12 foundation, offline Iberia and bounded stability | Achieved in earlier offline versions; not retested after HF36. |
| Server Reborn — local service activation | HF35 deployed; 7/7 RUNNING reported. |
| SQL and persistence | In progress; 167/181 requirements, isolated transaction tests, real gameplay persistence pending. |
| Protocol and gameplay security | In progress; prepared handlers and scoped checks, not a live multiplayer/security acceptance. |
| Native DX12 online integration | HF36 candidate; three files compiled, full link blocked by 23 reported SafeSEH errors. |
| Online Iberia | Planned; authorized access, approved MapServer activation and real world entry required. |
| Private multiplayer and further visual modernization | Planned; separate acceptance, no release date. |

[Runtime acceptance gates](runtime-verification.md#december-25-runtime-and-candidate-evidence).

## 28. Technical Scope

I group the work by engineering problem rather than claiming that each tracked topic was an independent fix.

## 29. Development Philosophy

I report what the evidence can prove, preserve the last accepted artifact, and keep the failure that blocked promotion visible.

## 30. Project Statement

I document my integration work on inherited technology; I do not claim authorship or redistribution rights over the original game, code, assets or licensed dependencies.

For my complete status and source boundaries, see the [engineering report](engineering-report.md). The portfolio contains no private diagnostic archives or source from the original game.

### Join the conversation

I share WIZZARD4S gameplay footage and technical updates in the [official WIZZARD Interactive Discord](https://discord.gg/K6xVHGqWfK); join to discuss the work in progress.
