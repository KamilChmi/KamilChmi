<img src="assets/branding/wizzard-interactive.jpg" alt="WIZZARD Interactive — Independent Game Development" width="100%">

# Kamil Chmielowski

**Independent Software & Game Developer · Poland · Programming since 2020**

I build gameplay systems and the software behind interactive products: combat and physical interactions, in-game interfaces, booking workflows and storefronts. My work spans implementation, UI/UX, 3D modelling and animation integration.

**[WIZZARD Interactive](https://chm-interactive-showcase-kamil-cde9.vercel.app/)** · Game development and interactive systems  
**[CHM Web Studio](https://chmwebstudio.pl/)** · Websites, commerce and business applications

**[Game studio recruitment →](recruitment/game-development.md)** · [Game projects](#game-development) · [Web projects](#web-and-business-software) · [Engineering samples](#engineering-samples) · **[C# Combat Framework](engineering-samples/wizzard-combat-framework/README.md)**

## Game development

### IMPERIAL FIRE DEPARTMENT

**Flagship gameplay project · FiveM / CfxLua / NUI · Solo local prototype**

A playable rescue carries the same patient through extraction, stretcher transport, ambulance loading and hospital handover. Physical equipment, validated phase changes and recovery paths make the incident repeatable through normal controls.

[<img src="https://i.ytimg.com/vi/sCjpi1mm2Hg/maxresdefault.jpg?sqp=-oaymwEmCIAKENAF8quKqQMa8AEB-AH-CYAC0AWKAgwIABABGFwgXChcMA8=&amp;rs=AOn4CLAhX7Xg8bKSSt1qznB6bZFHComp3A" alt="IMPERIAL FIRE DEPARTMENT gameplay: a firefighter secures an extracted patient on a stretcher." width="640">](https://www.youtube.com/watch?v=sCjpi1mm2Hg)

**[Watch Gameplay Showcase · 3:28](https://www.youtube.com/watch?v=sCjpi1mm2Hg)** · [Read the rescue systems case study](case-studies/emergency-response.md)

### Vehicle telemetry and NUI

**FiveM / Lua / Web UI · Independent interactive exhibit**

Speed, RPM, gears and fuel update in a custom instrument interface. The live example is independent; it is not footage from the Imperial integration.

[<img src="https://chm-interactive-showcase-kamil-cde9.vercel.app/interactive/projects/stage066/hud-example-945.webp" alt="Actual independent telemetry exhibit showing speed, RPM, gear and fuel" width="560">](https://chm-interactive-showcase-kamil-cde9.vercel.app/lab/vehicle-hud)

[Try the independent HUD](https://chm-interactive-showcase-kamil-cde9.vercel.app/lab/vehicle-hud) · [Read the interface case study](case-studies/vehicle-hud.md)

### FORSAKEN

**Original dark fantasy action RPG · Godot .NET / C# · In active development**

Gameplay showcase coming once the project meets the quality bar. [Read the technical development note](case-studies/forsaken.md).

### WIZZARD Drive

A secondary browser simulation showing procedural vehicle geometry and near-field clipping. [See the matched renderer comparison](case-studies/wizzard-drive.md).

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

## Engineering Samples

### WIZZARD Combat Framework v1.0.0

**C# / .NET 10 · Engine-independent gameplay core · Godot .NET adapter**

A deterministic 60 Hz combat lab with two-stage input buffering, explicit commitment, cooldowns, and target deduplication. Reproduce the same trace in the console or inspect the Godot adapter. The published sample was produced with AI assistance; it is independent of FORSAKEN.

[Read the source and build instructions](engineering-samples/wizzard-combat-framework/README.md) · [Inspect xUnit tests](engineering-samples/wizzard-combat-framework/tests/Wizzard.Combat.Tests) · [Windows and Linux CI](https://github.com/KamilChmi/KamilChmi/actions/workflows/wizzard-combat-framework.yml)

### Hotel Booking Core

**Hotel Booking Core · TypeScript / Node.js 24**

A runnable extract for civil dates, seasonal pricing, half-open stays and blocked nights. It comes from the fictional Tatra project and uses only synthetic example data. The automated checks cover leap days, Warsaw DST changes, adjacency and integer overflow.

[Source, setup and example](engineering-samples/hotel-booking-core/README.md) · [Automated tests](engineering-samples/hotel-booking-core/test/booking.test.mjs)

`npm ci` · `npm run typecheck` · `npm test`

## Technical focus

- **Games:** C# / Godot .NET, Lua / CfxLua / FiveM, Luau / Roblox Studio and C++ / Unreal Engine 5 prototyping; gameplay architecture, NUI and animation integration.
- **Web:** TypeScript, JavaScript, React, Next.js, HTML and CSS; responsive interfaces, APIs and commerce flows.
- **Data and production:** PostgreSQL, Prisma and SQLite; separate Medusa.js / Redis commerce work, Blender, Git, Vercel and automated regression checks.

## Work with me

Available for paid international remote freelance and contract work: gameplay systems, in-game UI, 3D modelling and animation integration, full-stack apps, business websites, booking and e-commerce. I prefer written, asynchronous communication.

**[Game and interactive projects](https://chm-interactive-showcase-kamil-cde9.vercel.app/contact)** · **[Web and business projects](https://chmwebstudio.pl/kontakt)**

This is a documentation portfolio. No private project source, customer data or restricted recordings are distributed here.
