# WIZZARD4S | Standalone engineering examples

I use these demonstrations to explain the invariants behind my [WIZZARD4S case study](../../projects/wizzard4s/README.md). They are public, synthetic examples, not excerpts from the original client, server, or installer. They do not access game assets, real databases, live services or protected infrastructure.

| Example | What I check |
|---|---|
| [Fence retirement](fence_retirement.cpp) | Resource ownership until the last single-queue fence completes. |
| [Staged artifacts](staged_artifacts.py) | Manifest validation, isolated candidate staging and preservation of the accepted baseline. |
| [Database snapshot policy](database_snapshot_policy.py) | Independent observations agreeing on the intended entity and expected read-only state. |
| [GPU cache admission](cpp/gpu-cache-admission.cpp) | Soft trimming versus hard admission, recording and GPU pins, and conservative UMA limits. |
| [Rendering continuity](cpp/rendering-continuity.cpp) | Accepted frame progression and first, in-run and trailing gaps; Present success alone is insufficient. |
| [Transactional deployment](tools/transactional_deployment_demo.ps1) | Isolated single-file rollback with synthetic input and injected postcondition failure. |
| [SQL procedure contract](tools/procedure_contract.sql) · [fixtures](tools/procedure_contract_test.py) | Parameter shape comparison without contacting a database server. |
| [Windows executable metadata policy](tools/windows_executable_policy.py) | Defensive validation of synthetic normalized PE32 observations and symbol identity. |

## Run the examples

Run from this directory. The C++ programs exit nonzero on failure; Python 3.10+ and its standard SQLite module are required for the Python examples.

    g++ -std=c++17 -Wall -Wextra -Wpedantic -Werror fence_retirement.cpp -o /tmp/w4s-fence-demo
    /tmp/w4s-fence-demo
    python3 staged_artifacts.py
    python3 database_snapshot_policy.py
    python3 tools/procedure_contract_test.py
    python3 tools/windows_executable_policy.py

See [build commands and boundaries for the additional C++ programs](cpp/README.md) and [the PowerShell command and tooling scope](tools/README.md).

## Verification and limits

- The original fence demo and the five original Python test methods passed. Their source files are preserved unchanged from the engineering extraction.
- The additional C++ programs passed **15 cache checks and 8 continuity checks** with GCC C++17 and also passed a UBSan run. They use no GPU, driver or Direct3D device.
- The SQL comparison passed **5 SQLite fixtures** using normalized metadata. These tests are not SQL Server or ODBC acceptance.
- The metadata policy passed **6 Python tests** using synthetic observations. It neither parses a PE/PDB nor certifies real binaries.
- A byte-identical copy of the PowerShell demo passed on Windows PowerShell 5.1. It rejected a bad digest, restored the baseline after an injected failure, and installed a valid synthetic candidate. This was an isolated fixture, not a Windows game deployment.
- These results are independent of the 28 portable fixtures from the historical HF11 preparation package. I do not count them as WIZZARD4S gameplay, engine runtime or infrastructure tests.

The original game, assets, proprietary code and licensed dependencies are not included. No third-party SDK or game license is granted or implied here.

### Join the conversation

Discuss WIZZARD4S’s native DirectX 12 and development milestones in the [official WIZZARD Interactive Discord](https://discord.gg/K6xVHGqWfK).
