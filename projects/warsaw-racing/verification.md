# WARSAW RACING: verification boundaries

## Reproduced CP10 static inventory

| Record | Count |
| --- | ---: |
| Serialized Roblox instances | 80,498 |
| Part / WedgePart instances | 70,039 / 5,476 |
| Models | 880 |
| Script / LocalScript / ModuleScript instances | 12 / 3 / 138 |
| Script-bearing instances with nonempty source | 153 |
| Embedded source lines | 37,868 |
| Driving runtime / contact model source lines | 907 / 892 |

The parser counted XML instance records and decoded script source before counting physical lines. The line count includes blank lines, comments, configuration, generated tables, imported and legacy code. It is not independently authored code volume. Geometry counts include scene objects and retained imports; one instance is not one hand-made asset. The supplied export’s 156 manifest entries passed digest verification, and all 153 exported script payloads matched the decoded place source byte for byte.

## Runtime-connected is not runtime-verified

| Evidence level | Supported conclusion |
| --- | --- |
| Static CP10 audit | The primary enabled server/client entries connect the vehicle, fleet, workshop, race and presentation paths. The current vehicle solver and event rules were inspected directly. |
| Present but not active | Six serialized executable scripts were disabled, including the legacy pair. Nine were serialized enabled; neither that count nor the presence of a ModuleScript proves every branch executes. The imported A* implementation is not reached through the active CP10 client bootstrap. |
| Conditional tooling | The active branch includes Studio-only QA and injection controls. Their existence is not a test result. Tuning and racing can be unavailable if their initialization or prerequisites fail. |
| Historical native observations | Earlier Stage 02.1.1 owner recording reviews describe a race start with three computer-controlled opponents and a missed-checkpoint warning, and a separate drift-school run that reached the result screen. They do not establish an event return, a production payout, a complete race against computer-controlled opponents or CP10 parity. |
| December 12 showcase | [Edited 3:05 local gameplay](https://youtu.be/z03YUEdWXWU): vehicle selection, urban driving, telemetry and local workshop feedback. The exact place revision and correspondence to CP10 are unverified. [Chapter guide](gameplay-showcase.md). |
| Open runtime checks | No new Studio session, multi-human acceptance, client/rejoin persistence, full city traversal, device/frame-rate benchmark or correlation against real vehicle dynamics was performed for this audit. |

The supplied private source and historical footage are summarized, not distributed. The owner-shared December 12 video is the only recording linked from this project’s pages. This repository’s [public C#](../../engineering-samples/wizzard-combat-framework/README.md) and [public Lua](../../engineering-samples/wizzard-physical-interaction-framework/README.md) samples have separate CI results; those results do not exercise WARSAW RACING.

[Project overview](README.md) · [Project case study](../../case-studies/warsaw-racing.md)

### Join the conversation

See new WARSAW RACING gameplay and discuss driving, tuning or MERIDIAN in the [official WIZZARD Interactive Discord](https://discord.gg/K6xVHGqWfK).
