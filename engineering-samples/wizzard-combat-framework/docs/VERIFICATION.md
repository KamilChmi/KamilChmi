# Verification

| Gate | Evidence |
|---|---|
| Core | .NET 10.0.405 on Linux x64; locked restore and Release build with 0 warnings and 0 errors; 33 xUnit cases passed locally. The console replay also ran from the editable delivery. |
| Godot | Godot 4.7.2 .NET compiled in Debug and Release. The actual engine ran headlessly on Linux against the same Core: movement, all three abilities, Core damage, pause, resume, debug toggle and reset. |
| Hosted builds | [GitHub Actions results](https://github.com/KamilChmi/KamilChmi/actions/workflows/wizzard-combat-framework.yml). The Windows/Linux jobs cover the engine-independent core, not the Godot runtime. |
| Graphics and Windows executable | Graphical play, graphics performance, and a Windows Godot executable have not been independently verified. No executable is included. |

The tests and engine QA can be repeated from the [setup instructions](../README.md) and [Godot demo instructions](../demo/Wizzard.Combat.Godot/README.md).
