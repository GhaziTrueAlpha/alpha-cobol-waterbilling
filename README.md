# Prorated Water Bill Engine

> Small water utilities still prorate tiered rates for mid-cycle move-ins and apply leak credits by hand, which produces disputed finals and inconsistent exceptions. This GnuCOBOL batch engine loads a class-based tier tariff, normalizes consumption for billing days, handles analog meter rollover, leak credits, late fees, and credit balances, then writes audit-ready posting and exception registers.

**Stack:** COBOL

**Status:** v0.11.0 development checkpoint (2023-03-20)

## Recent checkpoints
- v0.6.0 (2020-10-14): review compute prorated tiered water charges and write posting register implementation notes in DEVLOG
- v0.7.0 (2022-09-22): compute prorated tiered water charges and write posting register
- v0.8.0 (2022-10-03): clarify apply late fees and signed prior balances to total amount due implementation notes in DEVLOG
- v0.9.0 (2022-10-24): apply late fees and signed prior balances to total amount due
- v0.10.0 (2023-03-10): apply capped leak credit above twice the prorated allowance
- v0.11.0 (2023-03-20): clarify compose combined reason codes and print batch control totals implementation notes in DEVLOG

## Next milestone
- v0.12.0: compose combined reason codes and print batch control totals
