# Prorated Water Bill Engine

Small water utilities still prorate tiered rates for mid-cycle move-ins and apply leak credits by hand, which produces disputed finals and inconsistent exceptions. This GnuCOBOL batch engine loads a class-based tier tariff, normalizes consumption for billing days, handles analog meter rollover, leak credits, late fees, and credit balances, then writes audit-ready posting and exception registers.

**Stack:** COBOL  
**Edition:** Public  
**Maintainer:** Alpha Insiders

## Features
- Prorates tier boundaries and the base service charge by actual billed days, rounded to cents
- Applies a leak credit on usage above twice the prorated tier-one allowance, capped at $250 and at current charges
- Supports five-digit meter rollover, duplicate-account rejection, signed prior balances, and late fees only when past due
- Separates valid postings from exception records with explicit reason codes for batch reconciliation

## Quick start
```bash
Compile with cobc -x -free -o waterbilling src/WATERBILL.cob, then run ./waterbilling samples/tariff.dat samples/meters.dat out-postings.dat out-exceptions.dat.
```

## Project layout
- `CHANGELOG.md`
- `LICENSE`
- `README.md`
- `VERSION`
- `docs/DEVLOG.md`
- `samples/edge-meters.dat`
- `samples/meters.dat`
- `samples/tariff.dat`
- `src/WATERBILL.cob`
- `tests/check.sh`

## Versioning
This repository follows a versioned commit timeline: each commit in the history records a concrete milestone, starting from 0.1.0 up to v1.0.0. See `CHANGELOG.md` for the full release timeline.

## License
MIT © 2026 Alpha Insiders
