# WIZZARD4S: Automated gameplay and runtime health

[Engineering index](README.md) · [Crash diagnostics](crash-diagnostics.md) · [Build and launch](build-infrastructure.md)

## December 25 runtime and candidate evidence

| Verification layer | Reported outcome | What it establishes |
| --- | --- | --- |
| HF30–HF31 persistence and SQL | Scoped transaction checks; 167/181 SQL requirements satisfied | Isolated data and contract coverage, not production persistence. |
| HF31 and HF35 local service deployment | 7/7 services RUNNING after HF35 | Local service readiness at the reported check, not player login. |
| HF32 infrastructure | Six TCP endpoints and actual patch negotiation/address handoff | Local connectivity; neither online login nor world entry. |
| HF33–HF35 source and tests | 873/873 protocol checks, 83/83 HF35 integration checks | Scoped checks, not gameplay or universal network security. |
| HF36 source candidate | 17/17 scoped entry checks; previously 9/15 (different suites); three C++ files compiled | One entry-order fix tested, three other fixes compile-only; no full online client. |
| HF36 strict full linking | Blocked by 23 reported SafeSEH errors in external libraries | No new client EXE; no online gameplay. |
| Actual offline gameplay | Existing accepted offline EXE preserved | Earlier recording and runtime receipts remain valid for their versions; no fresh offline rerun after HF36. |
| Actual online gameplay, private multiplayer | Not yet available | Authorized test access, approved MapServer gameplay activation, client linking and real player/session tests are still required. |

[Full current evidence](engineering-report.md#december-25-milestones-and-evidence) · [Current architecture](engineering-diagrams.md#december-25-current-integration) · [Watch the earlier offline Return to Iberia](https://youtu.be/N5HgFOyUruA). The table summarizes local development reports and owner deployment receipts, not an independent rerun or public standalone CI.

## Historical offline verification through December 18

I separated three questions that were easy to confuse: could I control the character, did the client stay responsive, and did the automated run close and write its result? Each needs its own evidence.

| Check | What I use it for | Scope |
| --- | --- | --- |
| WorldSmoke | Short offline check through map activation and basic gameplay/render activity. | HF2 report: **PASS in 19.301 s**. |
| WorldStability | Longer observation with explicit runtime and shutdown criteria. | HF2 report: **PASS in 621.307 s**. That does not transfer to later HF1 builds. |
| WorldCancel and frame/streaming checks | Exercise map-load cancellation, flag incomplete frames, and count sector/world activity. | Earlier pass and diagnostics are reported in version-scoped records, not blanket runtime acceptance. |
| Health monitor | Track heartbeat, render returns, responsiveness, and unsafe samples independently of the test runner. | Evidence for the observed process and interval only. |
| WorldLifecycle | Short **45-second** test intended to verify terminal events and process exit using an independent 64-bit time base. | Candidate in the lifecycle repair, not a verified pass. Manual WorldPlay is supposed to remain untimed. |

## December 17 health observation

| Signal | Reported reading |
| --- | ---: |
| Launcher overhead | 285.35 ms |
| Monitoring coverage | 899.67 s |
| Health samples, recomputed from the local CSV | 426 |
| Normal observing / slow rendering without hang | 420 / 6 |
| Unsafe health samples | 0 |
| Successful Present returns | 12,439 |

The health sample reported responsive operation, including six slow-render observations without a hang. The Present count is an event count over the monitored interval, not display FPS, a percentile, or a rendering-parity result. Launcher overhead is not time to interactive login.

In the later HF1 sequence, **WorldSmoke passed**, while **Batch and WorldStability did not pass**. WorldStability reported failure after **907,727 ms**: the client did not exit and its diagnostic log remained locked. Automatic lifecycle completion was not established. These findings do not contradict the separate evidence that the game remained responsive while observed.

## Shutdown recovery and remaining validation

Hotfix 3 introduced termination handling and a short lifecycle check. Its Windows MSVC build then failed because a lifecycle call was not declared at the point of use. Hotfix 3.1 corrects the header dependency without replacing the real function or changing the intent of manual WorldPlay. This is a delivered source correction, **not a confirmed Windows build or runtime pass**.

At that December 17 checkpoint my next check was to rebuild both client variants, confirm the short test emitted its expected terminal result and closed cleanly, then rerun the longer suite. Ordinary WorldPlay needs an independent check that it does not exit on the test clock.

## December 17 window-state retest

On the later local HF3.2 build with the corrected health monitor, my Windows test log reports **WorldSmoke PASS (23.323 s)**. The longer automated run still did not pass. In the reported sample, the client's window became minimized and lost foreground status near 180 s. Successful Present returns stopped at **2,385**, while the heartbeat continued and the recorded API status remained successful.

The two events line up in the log, but I have not established what initiated minimization. This is not a new stability pass, a confirmed GPU failure, or a performance benchmark. I prepared HF3.3 to improve window-state handling and diagnostics; deployment and a fresh Windows runtime pass were pending at that checkpoint. The later HF3.4 offline retest passed WorldSmoke, WorldWindow and WorldStability; the separate batch catalog and visual acceptance remained open.

No raw telemetry, proprietary code, private builds, or infrastructure are published here.

### Join the conversation

I share WIZZARD4S gameplay footage and technical updates in the [official WIZZARD Interactive Discord](https://discord.gg/K6xVHGqWfK); join to discuss the work in progress.
