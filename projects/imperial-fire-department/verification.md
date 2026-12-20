# Verification — standalone v1.0.3

[Back to Imperial engineering notes](README.md)

| Evidence | Status | What it supports |
| --- | --- | --- |
| Private source inspection | Reproduced | Resource manifest, client/server/shared/NUI boundaries and code paths described in this portfolio |
| Archive integrity | Reproduced | ZIP CRC passed, 58 regular files and 10 directory entries; all 57 payloads listed exactly once in the SHA-256 manifest, all 57 hashes matched; the manifest does not hash itself |
| Lua grammar | Reproduced | All 33 Lua files parsed with Lua 5.4.9, without running any resource code |
| JavaScript grammar | Reproduced | The NUI JavaScript passed Node syntax checking; this is not browser/CEF execution |
| Offline Lua regression | Historical release report | 37/37 scripts (36 behavioral and one helper) reported against stand-ins for engine natives. The standalone package does not include that complete harness, so the results were not independently rerun. |
| Chromium NUI | Historical release report | 37/37 reported browser checks, separate from Lua results. No test replay in Chromium or FiveM CEF in this audit. |
| Installation and rollback | Historical release report | Linux update and rollback of a controlled fixture and preservation of local station files were reported. No new installation was made, and the report did not test Windows. |
| Local gameplay | [Existing showcase](https://www.youtube.com/watch?v=sCjpi1mm2Hg); later solo completion reported from my local run | Demonstrates the broader rescue flow in local play. The recording is not pinned to the audited archive digest; the later owner report is not independent package-level acceptance. |
| Multiplayer, map and release acceptance | Unverified | No independent two-client replication, multi-crew support, target-host or external appearance adapter acceptance, or production deployment claim. |

## Inventory method

The 33 packaged Lua files contain **12,217 physical text lines**: 13 client files (7,656), 10 server (2,913), seven shared (1,233), and three at the resource root (415), including the resource manifest and Lua configuration/profile. These are counts of the shipped files, not a count of handwritten or uniquely authored lines.

The count includes blank lines, comments, localization and configuration alongside executable logic. There was no exclusion or attempted attribution based on who wrote a line, whether shared logic is reused elsewhere, or whether a block may have been produced with tooling. Shared files are counted once. Non-Lua files, including the JSON seed, NUI, installer, documentation, manifest hashes and PNGs, are not part of the Lua line total. The separate station map and installed GTA V assets are dependencies, not part of this count or redistributed here.

## What still needs runtime evidence

The strongest missing evidence is a reproducible native run tied to the exact release, including medic exit in the actual hospital geometry, repeated uniform recovery and scene cleanup. OneSync presence does not establish synchronization across independent clients. One duty shift and one incident are handled globally; testing more clients alone would not prove multiple simultaneous crews.
