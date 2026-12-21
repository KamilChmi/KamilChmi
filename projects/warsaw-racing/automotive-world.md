# WARSAW RACING — Building an automotive city

[Project notes](README.md) · [Vehicle physics](vehicle-physics.md) · [Gameplay evidence](gameplay-showcase.md)

WARSAW RACING is an automotive open-world lifestyle game in development for Roblox. The 04.2.1 development reports extend the earlier CP10 racing and handling audit with a physical workshop, a dealership, and urban jobs. The audit, later implementation reports, and edited footage cover different scopes.


![Interior of the two-level Motor Gallery with windows and ground-floor displays](../../assets/evidence/warsaw-racing/warsaw-motor-gallery-development.webp)

*Cropped frame from the owner’s local showroom recording, showing architecture rather than a purchase.*

## WIZZARD Performance

Two individually reservable workshop bays combine original 3D interiors, vehicle-specific cameras, and a tuning interface. The setup path checks purchases and part compatibility and feeds accepted settings into the vehicle model. The reported catalog has 172 primary choices: 40 performance packages, 24 wheel options, 57 bodywork changes, and 51 paint, finish, and window-tint options. Separately, the reports list 526 retained advanced options and 46 setup parameters. These are counts of options, not unique models.

[Driving and workshop showcase](https://youtu.be/z03YUEdWXWU) · [Car Physics](https://www.youtube.com/shorts/alv5yXP1n0g) · [Car Tuning](https://www.youtube.com/shorts/_uK5S2a5PwM)

## WIZZARD Motor Gallery

The original 128 × 88-stud showroom spans two levels around a glazed atrium, with automated doors, reception, a consultation area, VIP lounge, vehicle and wheel displays, architectural lighting, and landscaped approaches. Four active vehicle platforms and four prepared expansion positions connect the layout to the game economy and garage. Players approach the actual showroom car instead of a detached preview scene. The native Roblox/Luau interface presents specs, collection, price, player balance, missing funds, and confirmation; server logic controls prices and ownership.

| Vehicle | Collection | Development price |
| --- | --- | ---: |
| PIKUŚ 650 | Heritage | 0 CR |
| ŻUBR 1500 | Classic | 6,500 CR |
| SOKÓŁ GTI | Performance | 24,000 CR |
| ARDENT S6 | Signature | 58,000 CR |

The owner report records local demonstrations of all four camera presentations. The ARDENT S6 controller has six inspection views and guards for vector types, with obstruction checks, zoom reset, handoff back to player movement, and recovery. The reviewed footage shows retrieval of a previously owned vehicle, not a completed new purchase. The dedicated Motor Gallery release is not used as public evidence before publication.

## MERIDIAN

The reported development build has seven levels above ground plus two underground; the project measures 124,172 stud² of floor area, a 172 × 127-stud footprint, and a 98-stud roof height. The environment includes office and conference floors, a restaurant and Sky Lounge, a roof garden, a glazed atrium, and a landscaped arrival area. The signage pass audited 227 placements, rebuilt 78 signs, and removed 16 redundancies.

B1 and B2 each have 64 parking positions; 16 of the 128 are reserved for valet. A 22-stud ramp system uses separate portals; pedestrian routes, stairs, and two reported 10-stop elevators connect the floors. Geometry and logic checks are not a substitute for driving or elevator acceptance in the native client.

The valet prototype assigns a customer vehicle and temporary permission, reserves a space, checks parking and handover on the server, and issues one payout. It includes interrupted-job recovery, employment UI, VIP and retrieval assignments. Standard pays 280 CR, VIP 400 CR, retrieval 320 CR with a possible +25 CR accuracy bonus in the development build; values are not final. Full native and multiplayer acceptance remain pending.

## WR-DIFF-1

Incremental PowerShell updates check baseline and target SHA-256, reject mismatched patches, back up the editable baseline, and support transactional installation and rollback. The owner reported about 1–2 seconds for patch application in the tested setup, excluding Roblox Studio import and a full build. Serialized instance counts rose from 80,498 at the earlier CP10 checkpoint to 93,789 at 04.2; scripts rose from 153 to 169. These figures describe project scale, not unique assets or quality.

### Join the conversation

Share feedback on WARSAW RACING and follow its next development update in the [official WIZZARD Interactive Discord](https://discord.gg/K6xVHGqWfK).
