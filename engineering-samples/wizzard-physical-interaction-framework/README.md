# WIZZARD Physical Interaction Framework 1.0.0

A standalone multiplayer gameplay lab: discover a case, reserve it, pick it up, carry it, load it onto a drivable cargo cart, retrieve it, return it to storage, or hand it to another player. The server owns the interaction state. The same logical case and its pinned network entity are used throughout ordinary play.

**Portfolio engineering sample.** No source or assets from Imperial Fire Department, Imperial Roleplay or FORSAKEN are included. Real FiveM and two-client verification are pending.

## Start here

- [Installation and controls](docs/INSTALL.md): isolated FiveM resource and optional PowerShell lab.
- [Architecture](docs/ARCHITECTURE.md): states, entity identity, concurrency, recovery, diagnostics and trade-offs.
- [Protocol](docs/PROTOCOL.md): packet directions, revisions, server observations and client presentation.
- [Verification](docs/VERIFICATION.md): completed testing, outstanding FiveM and two-client gates.
- [Provenance](docs/PROVENANCE.md): source boundaries, contribution disclosure and release review.

## Repository layout

~~~text
resources/wizzard_interaction/
  fxmanifest.lua
  core/                   portable Lua model, request guard, state machine
  shared/                 synthetic demo constants and protocol names
  server/                 OneSync observations, transport and recovery
  client/                 replica, input, animation, attachment and diagnostics
tests/                    pure Lua and separately marked mocked adapters
examples/                 isolated cfg and optional stock spawn helper
scripts/                  stage/launch an isolated Windows lab
tools/lua/                pinned CI toolchain build recipe
../../.github/workflows/  repository-level Lua matrix, not a FiveM test
~~~

## Reproduce the portable tests

Use [official Lua 5.4.9](https://www.lua.org/ftp/), or compatible Lua 5.4 locally. From the project root:

~~~sh
lua -v
lua tests/run.lua core
lua tests/run.lua mock
lua tests/run.lua all --junit wpi-results.xml
~~~

The [GitHub Actions workflow](../../.github/workflows/wizzard-physical-interaction.yml) compiles the pinned upstream Lua archive after checking SHA-256, parses every Lua file and runs the portable and mocked test suites on Windows and Linux. It also checks the installer against synthetic PowerShell fixtures. See [CI runs](https://github.com/KamilChmi/KamilChmi/actions/workflows/wizzard-physical-interaction.yml) for actual hosted results. Mocked cases do not prove GTA physics, native animation behavior or a two-client session.

For example, when two players request the same case at the same revision, the server serializes both requests. The first valid reservation advances the revision and records the holder. The second cannot obtain the object under the stale revision. The model and mocked server both test this scenario; no live two-client result is claimed.

No ESX, QBCore, inventory, database, persistent character storage, bundled Rockstar assets, or production anti-cheat. The resource uses stock models at runtime. Simulation depends on OneSync; server-owned game state and engine ownership of a streamed entity are different contracts.
