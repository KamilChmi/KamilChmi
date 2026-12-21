# Open world, navigation, and building access

City geometry, a navigable road graph and a working door are separate deliverables. CP10 keeps district and road data apart from the geometry the player sees; individual spaces still have their own collision and interaction rules.

[WARSAW RACING engineering notes](README.md) · [Case study](../../case-studies/warsaw-racing.md)

## City layout and review tools

CP10 stores the original driveable area alongside a metropolitan expansion. Its city hierarchy separates roads, intersections, public infrastructure, districts, and the river and green belt. The planning data defines 12 districts and records 223 constructed sites. These are development and geometry records, not 223 playable interiors. The place contains 80,498 serialized instances, of which 75,515 are Parts or WedgeParts. Static counts describe the asset inventory, not device performance, streaming cost, or player capacity.

The plan keeps metropolitan road topology separate from presentation geometry. A Studio-only map and on-foot site-review tool let a builder inspect preset locations. Before moving a reviewer to a preset pad, the server checks the supporting surface and standing clearance, then rechecks the character and the pad after requesting streamed geometry. The tool is not public player travel or a live routing service. Metropolitan topology is flagged for preview, not production routing.

The [December 12 urban driving sequence](https://youtu.be/z03YUEdWXWU?t=30) and [workshop approach](https://youtu.be/z03YUEdWXWU?t=110) show streets, intersections and an in-world service bay. They are visual evidence of local driving, not validation of the metropolitan topology, residential access or routing. See the [gameplay showcase](gameplay-showcase.md).

## A* over an earlier baked road grid

A separate navigation module in the place implements A*: it prioritizes accumulated route distance plus a straight-line estimate in a binary min-heap. It searches an eight-neighbor road-cell grid, prevents diagonal shortcuts past blocked corners, reconstructs the route from predecessor links, and removes collinear points from the display polyline. It can decline an off-road or unreachable destination instead of drawing a direct line through non-road terrain.

The older grid contains 32,376 passable cells; an independent static graph check found one connected component under the module’s neighbor rules. This verifies graph connectivity, not that a car can traverse every path. The navigation interface is initialized by a disabled legacy client entry, not by the active CP10 driving client. Do not equate this implementation with operational metropolitan GPS or the opponents’ event-specific driving paths.

## Physical residential doors

The place contains 54 configured residential door models with distinct entrance keys. The enabled server controller binds native interaction prompts to a hinge, door leaf, and entrance offset. For each angular step, it checks a padded volume for obstacles and characters. It can try the opposite opening direction, hold an obstructed door, or defer auto-close. A bounded update loop handles moving, open, and paused doors rather than scanning the whole district every frame.

The residential inventory records 18 buildings and 54 lobbies, with detailed stairs in seven. The audit inspected the CP10 scene and controller; full traversal of entrances, stairs, recovery paths and streamed districts remains open. See [CP10 evidence and runtime gaps](verification.md).

### Join the conversation

Share feedback on WARSAW RACING and follow its next development update in the [official WIZZARD Interactive Discord](https://discord.gg/K6xVHGqWfK).
