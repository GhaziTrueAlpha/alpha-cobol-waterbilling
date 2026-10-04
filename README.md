# Prorated Water Bill Engine

> Small water utilities still prorate tiered rates for mid-cycle move-ins and apply leak credits by hand, which produces disputed finals and inconsistent exceptions. This GnuCOBOL batch engine loads a class-based tier tariff, normalizes consumption for billing days, handles analog meter rollover, leak credits, late fees, and credit balances, then writes audit-ready posting and exception registers.

**Stack:** COBOL

**Status:** v0.19.0 development checkpoint (2026-10-04)

## Recent checkpoints
- v0.14.0 (2023-05-05): clarify add baseline waterbilling regression checks for proration, late, and leak rules implementation...
- v0.15.0 (2023-05-25): add baseline waterbilling regression checks for proration, late, and leak rules
- v0.16.0 (2023-05-30): prepare reject duplicate accounts and add edge-case meter fixture implementation notes in DEVLOG
- v0.17.0 (2026-09-25): reject duplicate accounts and add edge-case meter fixture
- v0.18.0 (2026-10-01): handle five-digit analog meter rollover with bounded usage guard
- v0.19.0 (2026-10-04): record validate leak flag values and blank accounts, extend edge regression coverage implementation notes...

## Next milestone
- v0.21.0: validate leak flag values and blank accounts, extend edge regression coverage
