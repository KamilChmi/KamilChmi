# WIZZARD Combat Framework 1.0.0

A standalone C# lab for deterministic action combat: bounded input buffering, explicit commitment, and reliable hit registration. Created specifically for this lab, independently of FORSAKEN.

~~~text
Player input or opponent rule
             |
       bounded FIFO --> one pending action --> commit eligibility
             |
       fixed-tick combat state machine
             |
       active token + target ID + observed distance
             |
       bounded hit ledger --> damage / evade / stagger / death
             |
       bounded diagnostic trace
~~~

- **Core** has no game-engine or third-party runtime dependency.
- **Console Demo** drives the same model from replay files.
- **Tests** exercise the real .NET model.
- **Godot Demo** handles input, movement, geometry, views and the overlay. It calls Core; it does not calculate substitute damage.

## Reproduce the core

Install [.NET SDK 10.0.405](https://dotnet.microsoft.com/en-us/download/dotnet/10.0). The global.json pins that SDK. From the extracted directory:

~~~sh
dotnet restore Wizzard.Combat.Framework.slnx --locked-mode
dotnet build Wizzard.Combat.Framework.slnx -c Release --no-restore -warnaserror
dotnet test Wizzard.Combat.Framework.slnx -c Release --no-build
dotnet run --project src/Wizzard.Combat.Demo -c Release --no-build -- --replay examples/training.replay
~~~

Windows: run **scripts/verify-core.ps1** from PowerShell. Linux: **bash scripts/verify-core.sh**. The core solution deliberately excludes Godot.

## Inspect the API

~~~csharp
using Wizzard.Combat.Core;

var match = new TrainingMatch();
match.QueuePlayer(TrainingAbility.Light); // Accepted into FIFO, not yet committed.
match.Step(1_500);                        // Start at tick 1 (distance in millimetres).
match.Advance(8, 1_500);                  // Arrive at the first active tick.
Console.WriteLine($"{match.Player.State}: target HP {match.Opponent.Health}");
foreach (var entry in match.RecentEvents)
    Console.WriteLine($"{entry.Tick} {entry.ActorId}: {entry.Kind} {entry.Detail}");
~~~

A separate geometry adapter can supply callback contacts using a previously captured AttackToken. The included training adapter checks distance itself each tick. See [the full contracts](docs/ARCHITECTURE.md).

## Play the Godot lab

Install [Godot 4.7.2 **.NET**](https://godotengine.org/download/archive/4.7.2-stable/), import **demo/Wizzard.Combat.Godot/project.godot**, and run the project. Move with WASD or arrows, use **J** light, **K** heavy, **Space** evade, **P** pause, **R** restart, **Tab** debug. [Engine smoke and export instructions](demo/Wizzard.Combat.Godot/README.md).

## Verification and scope

[Windows and Linux GitHub Actions](https://github.com/KamilChmi/KamilChmi/actions/workflows/wizzard-combat-framework.yml) runs locked restore, Release build and the xUnit suite. The Godot demo was independently verified headlessly on Linux. The owner separately reported a successful Windows launch. No complete gameplay acceptance, graphics verification or Windows distributable executable is claimed.

[Architecture and timing](docs/ARCHITECTURE.md) · [Diagnostics](docs/DEBUGGING.md) · [Verification of this package](docs/VERIFICATION.md) · [Provenance](docs/PROVENANCE.md)

No network replication, rollback, animation authoring, navigation, full game or anti-cheat. The deterministic contract applies to the integral combat inputs, not rendering or Godot's floating-point movement. The opponent is a distance/cooldown heuristic.
