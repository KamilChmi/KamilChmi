# Verification — portfolio sample 1.0.0

| Gate | Actual evidence |
|---|---|
| 1. Static source verification | The FX manifest references 11 present Lua modules; original source and package allowlist reviewed. Lua CMake toolchain built on Linux; actionlint accepted the dedicated workflow. Two PowerShell scripts parsed and 11 installer fixture assertions passed on Linux PowerShell. |
| 2. Lua syntax verification | Official Lua 5.4.9 source SHA-256 verified. All 19 Lua files, including test and spawn helper sources, passed luac parsing. |
| 3. Automated core tests | 70 passed, 0 failed on the real Lua model. This covers competing requests, token/revision handling, bounded expiration/recovery, recipient loss, stale identity and restart/reset policy. |
| 4. Mocked runtime adapters | 15 server and 14 client cases passed, 0 failed. Tests execute the actual integration logic with controlled native shims; they do not prove physical replication. |
| 5. Actual FiveM runtime | Pending. A configured licensed FXServer and native GTA V/FiveM client were not available for verification. The supplied optional launcher was exercised only with synthetic install fixtures, not a FiveM process. |
| 6. Actual two-client multiplayer | Pending. No independent pair of FiveM clients was available. Visuals, timing/offset calibration, attachment physics and network ownership migration are not verified. |
| 7. Hosted GitHub Actions | See the [dedicated Windows/Linux workflow runs](https://github.com/KamilChmi/KamilChmi/actions/workflows/wizzard-physical-interaction.yml) for commit-specific conclusions and reports. Hosted runs cover portable Lua tests and synthetic installer fixtures, not FiveM. |
| 8. Owner LIVE | No accepted FiveM run, screenshots, clips or measured native performance are supplied. |

The local Linux recheck used official Lua 5.4.9 and PowerShell 7.5.13. The mocked platform test also checks that the operation refuses to approve loading if the adapter cannot read valid velocity. OneSync observations are not authoritative proof of a streamed entity’s native motion or attachment transform. Private verification logs are not included; reproduce Lua tests locally or read the hosted run logs and JUnit report.

## Recruitment relevance

The strongest evidence is explainable concurrency and recovery: one winner for a contested case, old callbacks cannot finish a replaced operation, and an unavailable entity cannot be quietly replaced by an unrelated handle. That is a credible Lua/FiveM systems sample. The missing evidence is a real two-client reel showing the same case through the cart and through a receiver disconnect. Until it exists, label this an implementation with automated model and adapter evidence, not a multiplayer-verified release.
