# Database architecture and recoverable writes

[Engineering notes](README.md) · [Game backend services](../../services/game-backend-development.md)

Resource initialization uses an asynchronous MariaDB adapter with liveness and schema checks. A connection generation separates callbacks belonging to an older connection from the current state. SQL is kept apart from game presentation, and callback recovery does not blindly repeat a write when its outcome is uncertain.

| Example | Inspected design |
| --- | --- |
| Scene editing | Stored operations combine row locks, an expected revision and replay-detecting operation IDs. A publication snapshot is a separate durable record. |
| Selected vehicle and service operations | Ownership and money changes use server-side transactions. Some paths lock wallets in a consistent order, persist operation intents or receipts and resolve an ambiguous callback before acknowledgement. |
| Schema installation | A manifest orders 30 tracked migration units and pairs unit names with SHA-256 digests. Separate schema verification scripts exist. Integrity checks prove file identity, not SQL execution. |

Some registry and road features are trial- or feature-gated. Neither the presence of a transaction nor this static audit proves general concurrency safety, full economy coverage or production throughput. The database installer was parsed as Python source only; neither it nor the migrations were run.
