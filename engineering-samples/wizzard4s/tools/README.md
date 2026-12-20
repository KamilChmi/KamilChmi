# Synthetic systems-engineering fixtures

I use these examples to show which invariants I would test before promoting an
artifact or accepting a database contract. These are standalone demonstrations,
not extracts from WIZZARD4S. No game files, databases, services or private
infrastructure are accessed.

| Example | What gets checked | How to run |
| --- | --- | --- |
| [Transactional deployment](transactional_deployment_demo.ps1) | Bad digest leaves the baseline untouched; an injected postcondition failure restores the original file; success installs the approved bytes | Windows PowerShell 5.1: `powershell -NoProfile -File .\transactional_deployment_demo.ps1` |
| [Procedure contract](procedure_contract.sql) + [fixtures](procedure_contract_test.py) | Missing, unexpected, renamed, mistyped and wrong-direction parameters; rejected duplicate ordinals or absent expected contract | `python3 procedure_contract_test.py` |
| [Executable metadata policy](windows_executable_policy.py) | One project-specific PE32/x86 policy for normalized mitigation observations and exact GUID/age symbol identity | `python3 windows_executable_policy.py` |

## Scope and limitations

- The PowerShell script allocates its own unique temporary directory. It models
  single-file replacement in a trusted, single-writer directory, with files on
  one volume. It does not activate anything, handle concurrent deployment,
  provide a durable multi-file journal, or guarantee recovery after power loss.
  The fixture retains evidence if an unexpected error occurs. Windows execution
  is still pending; the review environment did not contain PowerShell.
- The procedure example runs a read-only comparison query over synthetic,
  normalized metadata in SQLite. It is not a connection to SQL Server. A real
  importer must first resolve the intended database/schema/procedure and
  preserve ordinals and parameter modes; it must account for aliases, collation,
  SQL Server byte versus character length, and normalization rules. Shape
  equivalence is not behavioral equivalence.
- The Windows policy operates on synthetic typed observations rather than
  opening executables. In an actual pipeline I first need trusted native-tool
  and independent parser observations bound to the exact candidate binary.
  This demonstration does not parse a PE, inspect a PDB, or certify that any
  binary is secure. SafeSEH is checked here only for the chosen x86 policy.
