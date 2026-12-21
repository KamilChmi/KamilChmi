# Beyond Gameplay: Rebuilding Legacy MMORPG Infrastructure

**WIZZARD4S · SQL Server engineering · Database State Consistency Guard**

I’m recovering the infrastructure behind a legacy MMORPG. One failure mode I had to reason about in HF4.8 was disagreement between a catalog query from one SQL connection and metadata returned in the target database’s context. A successful connection alone doesn’t tell me that I reached the intended database or that the database is in the state required for a read-only diagnostic.

> **Illustrative reconstruction.** This is the complete example I’m sharing to explain the engineering problem. It is not an extract from my original patch, and I haven’t tested this implementation on my Windows environment. It does not establish production deployment, completed database integration, server startup, online login or multiplayer.

## What I check and why

- **Independent contexts.** I supply two already-open connections: one bound to `master`, one bound to the target database. The example verifies the target identity; it assumes the caller actually supplied an independent `master` connection and doesn’t verify the instance or the `master` context itself.
- **Parameterized lookup.** I pass the expected name as an `nvarchar(128)` value for the catalog query, rather than interpolating it into SQL.
- **Identity and state.** I compare the exact target identity, both catalog read-only bits, and the target context’s `Updateability` value. A missing row or mismatch stops this check before the result can be treated as a pass.
- **Resource ownership and diagnostics.** I dispose of the reader and commands in `finally` blocks and leave the caller-owned connections open. When a comparison fails, the example emits a compact JSON snapshot. I would redact the returned database identity before sharing diagnostics outside the development environment.

## Illustrative implementation

```powershell
function Assert-DatabaseConsistency {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)]
        [System.Data.SqlClient.SqlConnection]$Master,

        [Parameter(Mandatory)]
        [System.Data.SqlClient.SqlConnection]$Target,

        [Parameter(Mandatory)]
        [string]$Database
    )

    $masterCommand = $Master.CreateCommand()
    $targetCommand = $Target.CreateCommand()

    try {
        $masterCommand.CommandText = @'
SELECT CONVERT(int, is_read_only)
FROM sys.databases
WHERE name = @database
'@

        [void]$masterCommand.Parameters.Add(
            '@database',
            [System.Data.SqlDbType]::NVarChar,
            128
        )

        $masterCommand.Parameters['@database'].Value = $Database

        $masterState = $masterCommand.ExecuteScalar()

        $targetCommand.CommandText = @'
SELECT
    DB_NAME() AS DatabaseIdentity,
    CONVERT(int, is_read_only) AS ReadOnlyBit,
    CONVERT(nvarchar(60),
        DATABASEPROPERTYEX(DB_NAME(), 'Updateability')
    ) AS Updateability
FROM sys.databases
WHERE database_id = DB_ID()
'@

        $reader = $targetCommand.ExecuteReader()

        try {
            if (!$reader.Read()) {
                throw 'DATABASE_METADATA_UNAVAILABLE'
            }

            $snapshot = [PSCustomObject]@{
                Database     = $reader['DatabaseIdentity']
                MasterState  = $masterState
                ContextState = $reader['ReadOnlyBit']
                Updateability = $reader['Updateability']
                TimestampUtc = [DateTime]::UtcNow
            }
        }
        finally {
            $reader.Dispose()
        }

        $consistent = (
            $snapshot.Database -ceq $Database -and
            $snapshot.MasterState -eq 1 -and
            $snapshot.ContextState -eq 1 -and
            $snapshot.Updateability -ceq 'READ_ONLY'
        )

        if (!$consistent) {
            throw (
                'DATABASE_STATE_DIVERGENCE: ' +
                ($snapshot | ConvertTo-Json -Compress)
            )
        }

        return $snapshot
    }
    finally {
        $masterCommand.Dispose()
        $targetCommand.Dispose()
    }
}
```

## What a pass would tell me

I would have agreement in two sampled reads, not an atomic snapshot or a guarantee about future state. Permissions and concurrent changes can affect what the reads return. Before using this pattern as a runtime gate, I would test the wrong target, a missing catalog row, either context reporting read-write, and a connection failure. I would also verify both connections’ instance and database contexts and move command allocation into protected cleanup scopes so a failure creating the second command cannot leave the first undisposed. The example performs metadata reads only; it doesn’t change any database setting.

[Back to WIZZARD4S engineering notes](README.md)

### Join the conversation

Discuss WIZZARD4S’s native DirectX 12 and development milestones in the [official WIZZARD Interactive Discord](https://discord.gg/K6xVHGqWfK).
