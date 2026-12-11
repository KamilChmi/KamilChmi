# FORSAKEN — combat feedback and reliable transitions

**Original standalone action RPG · Godot .NET / C# · In development**

## Engineering challenge

Make a committed melee attack feel responsive without letting rapid button presses cancel its wind-up. Then preserve player control and scene state across travel rather than treating teleportation as a coordinate change.

## What I built

**Combat.** The player can queue one action during the relevant commitment window. The pending action runs when the current state permits it; it does not skip the cost, cooldown or active attack. The Warden exposes distinct attack tells, giving the player time to read an opening. A demonstrated build uses health-driven phases and chooses the higher relevant phase when one large hit crosses more than one threshold.

**Travel.** A waygate prompts for a destination and coordinates region selection, arrival and restored movement. The important test is the ordinary in-game interaction, not a direct developer call.

~~~text
Input → active state and action gates → execute or buffer one action → next valid state
Waygate prompt → destination menu → arrival in target region → normal controls restored
~~~

## Evidence and limits

| Evidence | What it establishes |
| --- | --- |
| Local Windows v0.4.2 combat capture | Warden defeated, ending reached and return flow exercised. |
| Local v0.5.0A.2 + teleport hotfix route | Player selected destinations via a waygate and travelled Ashenhold → Ashenwild → Blackmere → Ashenhold with movement restored. |
| Automated regression work | Separate from local footage; a passing isolated test does not certify every preset, platform or subsequent build. |

Character progression, the broader world and sustained travel testing are still in development. No public release, multiplayer acceptance or completed city is claimed. Private captures and source code are not distributed here.

[Back to the engineering portfolio](../README.md)
