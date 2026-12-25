# WIZZARD Interactive — Development Log

I keep this log to show what changed in my game projects, what I tested, and what is still open. Dates use Europe/Warsaw; a publication date is not necessarily the date the underlying work ran.

[Portfolio](../README.md) · [Game development recruitment](../recruitment/game-development.md) · [Technical evidence matrix](../recruitment/technical-skills.md)

## Recent milestones

- **[December 25: WIZZARD4S Server Reborn & Native DX12 Integration](2026/december.md#december-25-2026).** HF35 locally deployed, 7/7 reported running services and 167/181 SQL requirements; HF36 client candidate passes 17/17 scoped entry checks, with full link and real online gameplay pending. [Engineering evidence](../projects/wizzard4s/engineering-report.md#december-25-milestones-and-evidence).

- **[The official WIZZARD Interactive Discord is open](2026/discord-community.md).** Follow my three games, share feedback and find support on the [official WIZZARD Interactive Discord](https://discord.gg/K6xVHGqWfK).

- **[December 18: FORSAKEN recovery and WIZZARD4S retest](2026/december.md#december-18-2026).** I verified the restored BLACK WORLD baseline in my Windows recovery log and isolated when the later Iberia test stopped presenting frames.
- **[December 17: FORSAKEN BLACK WORLD and PIPELINE 4.0](2026/december.md#december-17-2026).** I documented the last working baseline, the update candidate and where its preflight stopped.
- **[December 17: WIZZARD4S runtime and shutdown diagnosis](2026/december.md#december-17-2026).** I documented why a responsive local client didn't prove that the automated stability run could finish.
- **[December 17: FORSAKEN equipment](2026/december.md#december-17-2026).** I shared a short clip focused on item interactions.
- **[December 16: WARSAW RACING Motor Gallery](2026/december.md#december-16-2026).** I published the dealership showcase, with a look at the purchasing interface.

- **[December 14: WIZZARD4S, WARSAW RACING and FORSAKEN](2026/december.md#december-14-2026).** Offline DX12 gameplay, a growing automotive city, and RPG equipment, environments and rendering.
- **[December 13: FORSAKEN Frost Warden](2026/december.md#december-13-2026).** Published the complete recorded encounter and a highlight from the same run, with a re-rendered original score and reconstructed combat effects.
- **[December 12: FORSAKEN, WIZZARD4S and WARSAW RACING](2026/december.md#december-12-2026).** New in-engine captures and workshop footage, with a separate, recalculated legacy renderer benchmark.
- **[December 11: WIZZARD4S and public engineering samples](2026/december.md#december-11-2026).** Early client gameplay capture and links to the C# and Lua CI evidence.
- **[December 4: Imperial Fire Department](2026/december.md#december-4-2026).** Recovery paths for a stalled medical handover and failed appearance restore, with solo completion observed in my later run.

## Current development

- **FORSAKEN:** I'm iterating on C# gameplay, armor and a dynamic Forward+ world. I restored BLACK WORLD HF2 on Windows and verified managed files, import, and compilation. HUMAN REBORN is still a candidate. [Case study](../case-studies/forsaken.md) · [Pipeline and rollback](../projects/forsaken/pipeline-4.md).
- **WIZZARD4S:** I returned to offline Iberia through native DX12 and brought the private Windows server environment to seven running services (HF35). Current work is SQL/persistence coverage and native client integration (HF36 candidate); full client link and online gameplay remain open. [Case study](../case-studies/wizzard4s.md) · [Current runtime notes](../projects/wizzard4s/runtime-verification.md#december-25-runtime-and-candidate-evidence).
- **WARSAW RACING:** I'm developing the driving loop, workshop, and Motor Gallery purchasing experience in Roblox Studio. [Gameplay and tuning showcase](../projects/warsaw-racing/gameplay-showcase.md) · [Automotive world work](../projects/warsaw-racing/automotive-world.md).

## Archives

- **2026:** [December](2026/december.md)

## How to read the evidence

- **Source implementation / static inspection:** functionality present in reviewed code or an inventory. It may still be uninstalled or untested in-engine.
- **Automated verification:** named checks with their environment and scope, including headless and mocked tests where applicable.
- **Owner-verified local runtime / public gameplay recording:** an observed local run or published excerpt, not necessarily tied to the exact audited build.
- **Measured benchmark:** scoped results with the stated method and limits; video capture rate is not engine FPS.
- **Multiplayer verification / production acceptance:** separate milestones that require explicit evidence of their own.
- **Work in progress:** a pending verification step or unresolved investigation, not a shipped feature.

I direct the work, review source, integrate and debug systems, and test builds hands-on. Entries distinguish my work from inherited engine, game and asset contributions.

## How I write updates

I explain what I worked on, why I changed it, what I actually tested, and what is still in development. I keep build IDs and detailed results in the project notes so the main update stays readable. A gameplay clip shows what happened in that recording, not what works in every build. When several changes tell one story, I link to the original entries instead of copying them.

## Publication policy

Publish only meaningful, owner-approved milestones. Group related work into one readable entry per day and keep older entries under their month. A weekly milestone summary or a major gameplay or technology showcase is useful when it adds evidence, not as a posting quota.

Record successful implementation and significant unresolved investigations alike. Keep earlier failures and verification limits visible. Do not make empty commits for activity, publish unverified gains or imply production readiness without evidence. Private source archives, credentials, raw logs and sensitive infrastructure stay private.
