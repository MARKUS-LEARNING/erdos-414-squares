# Correction 2026-12-27: `code/orbit/exsamp.c` prime list too short for very long excursions

**What was wrong.** exsamp sieved τ with primes up to √(2s² + 2²⁴). An excursion that walks more than
about 2²⁴ past its exit 2s² can reach numbers x with a prime factor p in (√(2s²+2²⁴), √x]. Then a
leftover p·q (or p²) was counted as a single prime, and τ(x) came out wrong.

**How it was found.** P50 check V2 (protocol in `predictions/PREREG_2026-12-26_p50_orbit_1e13.md`).
For the orbit's exit s = 1396089 (span 177,702,736, the longest excursion we have seen) exsamp reported
10,696,863 steps and orbO reported 10,696,871. Both walks ended at the same point with the same two
squares. A third program, `code/verification/chainver.c` (Pollard rho factoring, no sieve), gave
**10,696,871**, agreeing with orbO. With the fix, exsamp agrees too.

**Fix.** Primes up to √(4 s_max²), plus a hard stop if the walk ever gets near (prime limit)².

**Effect on past results: none found.** No orbit excursion to 10¹² has span > 2²⁴ (0 of 40,278). In the
P24 samples (`data/orbit/neven/`), 6 excursions have span > 2²⁴ (all in `all_1e5_7e5.txt`). Re-run
with the fixed exsamp, all 6 lines are byte-identical. The other P24 files have none.
