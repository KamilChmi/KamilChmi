# Hotel Booking Core

Standalone TypeScript extract from an original fictional resort application. It contains the date-only, price and calendar-selection rules, not a reservation service.

## Run it

Requires Node.js 24.24.0 (the version used for verification) and npm. There are no runtime dependencies. The lockfile pins TypeScript as the sole development dependency.

```sh
npm ci --ignore-scripts --no-audit --no-fund
npm run typecheck
npm test
node examples/quote.mjs
```

The example quotes **140,000 grosze (PLN 1,400)** for three synthetic nights. None of its rates describe a real hotel.

## Design

```text
ISO arrival/departure -> stay validation -> list consumed nights -> price each night -> total
Warsaw local day + capacity snapshot -> calendar-selection rules -> provisional date range
```

- **Dates:** Gregorian date-only values are checked by ISO round-trip. UTC day arithmetic avoids 23/25-hour local days. The hotel's current calendar day uses `Intl` with `Europe/Warsaw`.
- **Boundaries:** `[arrival, departure)` means checkout occupies no night. Adjacent stays do not overlap. The original maximum is 30 nights and the arrival horizon is 730 days.
- **Rates:** if rate windows overlap, the latest start takes precedence, with rate code used to break a tie. Prices and totals are safe non-negative integers in currency minor units.
- **Calendar:** a blocked day cannot be consumed, but can be a checkout boundary. The supplied set is a prior capacity snapshot, not actual booking availability.

## Tests

The ten Node test cases cover leap days, invalid dates and stays, both Warsaw daylight-saving transitions, overlap and adjacency, rate order, blocked nights, horizon and duration limits, invalid minor-unit amounts and integer overflow.

## Scope and provenance

The two files in `src/` are byte-for-byte copies of the original pure modules. No source logic or original Polish validation messages were changed. The English documentation, npm setup, example, test harness and workflow were added for this standalone extract. The code is shared for portfolio review; no separate open-source license is granted here.

`overlaps` and the pricing helpers expect validated ISO dates and ordered intervals. This sample assumes modern supported hotel dates; it does not promise correctness for historical calendar edge cases. The caller must validate input data and supply a trustworthy capacity snapshot. The module cannot reserve inventory, prevent concurrent double-booking, authenticate users, process money or replace the separate PostgreSQL backend. No database or production service is needed to run it.
