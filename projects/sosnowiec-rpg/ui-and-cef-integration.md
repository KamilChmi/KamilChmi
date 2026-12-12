# Embedded UI and CEF integration

[Engineering notes](README.md) · [Game UI/UX services](../../services/game-ui-ux.md)

Six HTML entry points cover login/spawn, DevStudio, mobile, Player Center, story and diagnostics. The stack is HTML, CSS and JavaScript within MTA, bridged to client Lua, not React or TypeScript and not a standalone HTML5 game.

| Boundary | Inspected behavior |
| --- | --- |
| Browser lifetime | Creation, document and app readiness, a JavaScript roundtrip, focus and disposal are tracked separately. |
| Error handling | Watchdog retries and a diagnostic surface report a missing readiness step; stale browser generations are not treated as the current instance. |
| Game and UI messages | UI requests bridge into Lua and asynchronous responses are returned to the relevant browser; game decisions stay outside rendering. |

Nine JavaScript files passed syntax checking. That does not validate embedded Chromium or input capture. In the earlier owner-reported 05.5.6.18 session the phone, Player Center and DevStudio shortcuts failed. No fresh native CEF run supersedes it.
