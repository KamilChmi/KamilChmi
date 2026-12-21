# FORSAKEN: citizens, navigation and dialogue

[Project index](README.md) · [World architecture](world-architecture.md) · [Evidence and roadmap](verification-and-roadmap.md)

## Two distinct population milestones

| Documented inventory | C.1 HF1 (owner-launched) | C.1.1 (delivered source) |
| --- | ---: | ---: |
| Production NPC definitions | 13 | 14 |
| Definitions with dialogue | 6 | 7 |
| Definitions with movement routes | 8 | 8 |
| Distinct NPC models | 13 | 14 |
| Bones / animation clips per NPC rig | 26 / 24 | 26 / 24 |

The owner observed selected NPC presence and dialogue in C.1 HF1. That is not acceptance of every service, route or visual asset. C.1.1 redesigns the population library and adds a weapon merchant; installation and runtime acceptance are pending. The counts come from the supplied project audit, not a reconstruction or new run during this portfolio update.

## Tasks, locomotion and interaction

Data-driven citizen definitions use stable identifiers. The population lifecycle connects task selection to workstations, patrols, work animation, door interactions and carrying or placing work objects. Workstation reservations avoid concurrent assignments. The movement layer handles physical locomotion, local steering and recovery when blocked. A dialogue session can suspend a task and return the NPC to it afterward. Diagnostics make the current task and path recovery inspectable. These are rule-based NPC behaviours; they do not establish crowd or day/night simulation acceptance.

The custom geometry-derived navigation grid uses 0.25 m cells on a 561 × 745 grid; 302,283 cells are documented as available. Bounded A* provides a route, while physical movement and interaction handle stairs, doors and local obstructions. The audit records 175 markers, 55 prepared routes (eight multilevel) and 19,551 static passage probes. Those are data and static coverage, not exhaustive reachability or proof at production crowd scale. This is not a baked Godot NavigationMesh or native RVO.

## Dialogue and services

A shared dialogue architecture handles branches, validated sessions and contextual service actions. Representative roles include blacksmith, merchant, innkeeper, guard, Waygate keeper and transport worker. The general catalog is for inspection; the C.1.1 weapon merchant adds a distinct purchase path in [the item architecture](rpg-item-systems.md), pending runtime verification.

### Join the conversation

I share FORSAKEN gameplay and development notes in the [official WIZZARD Interactive Discord](https://discord.gg/K6xVHGqWfK); you’re welcome to ask questions or give feedback.
