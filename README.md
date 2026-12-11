<img src="assets/branding/wizzard-interactive.jpg" alt="WIZZARD Interactive — Independent Game Development" width="100%">

# Kamil Chmielowski

**Game Developer | FiveM Lead Developer at Imperial Roleplay | Gameplay Systems & Native C++**  
Poland · Programming since 2020 · Available for paid international remote work

I work on C# and Lua gameplay systems, multiplayer interactions, game UI and developer tooling. The public samples let you review the code and tests; the case studies cover larger projects whose source remains private.

**[Game studio recruitment](recruitment/game-development.md)** · **[Technical evidence](recruitment/technical-skills.md)** · [Engineering samples](#engineering-samples) · [WIZZARD Interactive](https://chm-interactive-showcase-kamil-cde9.vercel.app/)

## Current project role

**[Imperial Roleplay: Lead Developer](experience/imperial-roleplay.md)** · As the project's sole active developer, I handle its technical direction, FiveM resources, gameplay integration, NUI and release preparation. This is my current project role, not a claim of studio employment or authorship of the full server.

## Game development

### IMPERIAL FIRE DEPARTMENT

**Flagship gameplay project · FiveM / CfxLua / NUI · Solo local prototype**

A playable rescue carries the same patient through extraction, stretcher transport, ambulance loading and hospital handover. Physical equipment, validated phase changes and recovery paths make the incident repeatable through normal controls.

[<img src="https://i.ytimg.com/vi/sCjpi1mm2Hg/maxresdefault.jpg?sqp=-oaymwEmCIAKENAF8quKqQMa8AEB-AH-CYAC0AWKAgwIABABGFwgXChcMA8=&amp;rs=AOn4CLAhX7Xg8bKSSt1qznB6bZFHComp3A" alt="IMPERIAL FIRE DEPARTMENT gameplay: a firefighter secures an extracted patient on a stretcher." width="640">](https://www.youtube.com/watch?v=sCjpi1mm2Hg)

**[Watch Gameplay Showcase · 3:28](https://www.youtube.com/watch?v=sCjpi1mm2Hg)** · [Read the rescue systems case study](case-studies/emergency-response.md)

### FORSAKEN

**Original third-person dark fantasy action RPG · Godot .NET / C# · In development**

Melee contacts are sampled from an animated blade and resolved through the combat rules. The project combines abilities, a three-phase boss and travel between regions. Earlier local gameplay and the current development inventory are documented separately.

[Read the case study](case-studies/forsaken.md) · [Explore the engineering notes](projects/forsaken/README.md)

### WARSAW RACING

**Vehicle gameplay and open-world engineering · Roblox / Luau · In development**

The case study follows player input into custom driving logic and Roblox physics, then connects that vehicle work to race rules, navigation and city infrastructure. The CP10 findings come from a static audit, not a new Studio playtest.

[Read the case study](case-studies/warsaw-racing.md) · [Explore the engineering notes](projects/warsaw-racing/README.md)

## Engineering samples

### WIZZARD Combat Framework v1.0.0

**C# / .NET 10 · Engine-independent gameplay core · Godot .NET adapter**

A deterministic 60 Hz combat lab with two-stage input buffering, explicit commitment, cooldowns, and target deduplication. Reproduce the same trace in the console or inspect the Godot adapter. The published sample was produced with AI assistance; it is independent of FORSAKEN.

[Read the source and build instructions](engineering-samples/wizzard-combat-framework/README.md) · [Inspect xUnit tests](engineering-samples/wizzard-combat-framework/tests/Wizzard.Combat.Tests) · [Windows and Linux CI](https://github.com/KamilChmi/KamilChmi/actions/workflows/wizzard-combat-framework.yml)

### WIZZARD Physical Interaction Framework v1.0.0

**Lua / CfxLua · FiveM source sample**

A shared object can be carried, offered or loaded without granting two players the same reservation. The core separates object identity from the network entity and rejects stale operations. Core and mocked adapter tests cover conflicts and recovery; live FiveM and two-client verification are pending.

[Read the source and setup](engineering-samples/wizzard-physical-interaction-framework/README.md) · [Windows and Linux CI](https://github.com/KamilChmi/KamilChmi/actions/workflows/wizzard-physical-interaction.yml)

### Hotel Booking Core

**Hotel Booking Core · TypeScript / Node.js 24**

A runnable extract for civil dates, seasonal pricing, half-open stays and blocked nights. It comes from the fictional Tatra project and uses only synthetic example data. The automated checks cover leap days, Warsaw DST changes, adjacency and integer overflow.

[Source, setup and example](engineering-samples/hotel-booking-core/README.md) · [Automated tests](engineering-samples/hotel-booking-core/test/booking.test.mjs)

`npm ci` · `npm run typecheck` · `npm test`

## Native engine and multiplayer infrastructure

### WIZZARD4S

**Legacy MMORPG restoration · C++ / Win32 / Direct3D 9 / SQL Server · Local research**

The case study covers a documented native Windows build, a symbolized crash investigation and integration work across seven local service roles. An earlier client reached the world; the modernized build has not demonstrated the same result. No original game code or binaries are distributed.

[Read the technical case study](case-studies/wizzard4s.md) · [Explore the engineering notes](projects/wizzard4s/README.md)

## Game UI and technical art

### Vehicle telemetry and NUI

**FiveM / Lua / Web UI · Independent interactive exhibit**

Speed, RPM, gears and fuel update in a custom instrument interface. The live example is independent; it is not footage from the Imperial integration.

[<img src="https://chm-interactive-showcase-kamil-cde9.vercel.app/interactive/projects/stage066/hud-example-945.webp" alt="Actual independent telemetry exhibit showing speed, RPM, gear and fuel" width="560">](https://chm-interactive-showcase-kamil-cde9.vercel.app/lab/vehicle-hud)

[Try the independent HUD](https://chm-interactive-showcase-kamil-cde9.vercel.app/lab/vehicle-hud) · [Read the interface case study](case-studies/vehicle-hud.md)

### WIZZARD Drive

A secondary browser simulation showing procedural vehicle geometry and near-field clipping. [See the matched renderer comparison](case-studies/wizzard-drive.md).

See [FORSAKEN technical art](projects/forsaken/technical-art.md) for documented rigs, procedural pose correction, PBR assets and effects. The project uses AI-assisted and procedural workflows.

## Web and business software

### Tatra Grand Resort

**Original fictional resort demo · React / Next.js · Local PostgreSQL / Prisma**

Six room categories and a four-stage booking flow. A separate local back office adds server quotes, conflict checks and administration.

<img src="assets/evidence/tatra-s0853-hotel-home.webp" width="640" alt="Original Tatra Grand Resort public project homepage">

[Booking and admin case study](case-studies/tatra-grand-resort.md) · [Open the public demo](https://tatra-grand-resort-portfolio-demo.vercel.app/)

### DOMMUR

**Live client website · Responsive HTML and CSS**

Services, real project galleries and a direct path to request a quote.

<img src="assets/evidence/dommur-s0851-hero.webp" width="510" alt="DOMMUR desktop website with services and quote navigation">

[Website case study](case-studies/dommur.md) · [Open the live client site](https://dom-mur.pl/)

### Bistro Coffee & Cookies

**Reservation interface demo · Next.js · Separate local SQLite backend**

Date and time selection feed an interactive nine-table plan. The demo does not send reservations.

<img src="assets/evidence/bistro-s0852-desktop-map-full.webp" width="510" alt="Bistro demo floor plan used to choose a table">

[Reservation case study](case-studies/bistro-reservations.md) · [Try the simulated reservation flow](https://bistro-2-0-demo.vercel.app/rezerwacja)

### MAISON NOIR

**Original storefront demo · React · Separate local Medusa.js architecture**

Watch and jewellery collections, product details and a demonstration cart. No production checkout.

<img src="assets/evidence/maison-s0855-hero-full-safe.webp" width="510" alt="MAISON NOIR storefront homepage with editorial campaign imagery">

[Storefront case study](case-studies/maison-noir.md) · [Open the public demo](https://demo-vercel-mainson.vercel.app/)

[CHM Web Studio](https://chmwebstudio.pl/) · [Web studio contact](https://chmwebstudio.pl/kontakt)

## Contact

I’m interested in paid international remote work in gameplay, game systems, game UI and tools. I prefer written, asynchronous communication.

**[Contact WIZZARD Interactive](https://chm-interactive-showcase-kamil-cde9.vercel.app/contact)** · Discord: `unclewizzard_`

Private project source, training materials and restricted media are not distributed here. The public samples disclose AI assistance and the limits of their verification.
