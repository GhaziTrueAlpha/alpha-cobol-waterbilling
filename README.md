# Prorated Water Bill Engine

> Small water utilities still prorate tiered rates for mid-cycle move-ins and apply leak credits by hand, which produces disputed finals and inconsistent exceptions. This GnuCOBOL batch engine loads a class-based tier tariff, normalizes consumption for billing days, handles analog meter rollover, leak credits, late fees, and credit balances, then writes audit-ready posting and exception registers.

**Stack:** COBOL

**Status:** v0.16.0 development checkpoint (2023-05-30)

## Recent checkpoints
- v0.11.0 (2023-03-20): clarify compose combined reason codes and print batch control totals implementation notes in DEVLOG
- v0.12.0 (2023-04-25): compose combined reason codes and print batch control totals
- v0.13.0 (2023-04-28): record add baseline waterbilling regression checks for proration, late, and leak rules implementation...
- v0.14.0 (2023-05-05): clarify add baseline waterbilling regression checks for proration, late, and leak rules implementation...
- v0.15.0 (2023-05-25): add baseline waterbilling regression checks for proration, late, and leak rules
- v0.16.0 (2023-05-30): prepare reject duplicate accounts and add edge-case meter fixture implementation notes in DEVLOG

## Next milestone
- v0.17.0: reject duplicate accounts and add edge-case meter fixture
