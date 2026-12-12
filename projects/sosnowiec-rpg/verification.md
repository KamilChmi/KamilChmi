# SOSNOWIEC RPG: verification and boundaries

[Engineering notes](README.md) · [Case study](../../case-studies/sosnowiec-rpg.md)

| Evidence | Reproduced result |
| --- | --- |
| Main resource 05.5.6.18 | ZIP CRC passed; 277 files. All 276 declared paths present: 76 server, 51 client and 17 shared Lua scripts, plus 132 file declarations. |
| Scripting and UI | 144 Lua files, 30,915 physical lines including comments and blanks; compile-only Lua 5.4 syntax 144/144. Six HTML documents, nine JavaScript files (Node syntax 9/9) and eight CSS files. This is not a native Lua 5.1/MTA test. |
| Database package | ZIP CRC, ordered manifest and 30/30 raw migration SHA-256 digests passed; Python installer parse and compile-only check passed. Across migration history: 112 distinct table identifiers and 42 distinct procedure identifiers, not deployed counts. |
| Companion content archive | All 69 files read; 68/68 declared paths, 16/16 JSON files, 65/65 manifest size and SHA-256 checks, 86/86 referenced model/scene dependencies and thumbnails. |
| Earlier owner observations | Login, spawn, starter car and owner authorization reported working in 05.5.6.18. Normal F2 phone, F5 Player Center and F6 DevStudio reportedly failed in that same revision. |

No migrations or installers were executed. No new MTA server/client, multi-client concurrency, economy load, job settlement, CEF runtime, collision or deployment tests were performed. The inventory describes the supplied package, not independent authorship. Kamil directed and integrated the work with AI assistance; host platform and third-party work remain attributed separately.
