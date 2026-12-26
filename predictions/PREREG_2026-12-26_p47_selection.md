# P47 — pre-registration: are the orbit of 1's exits biased toward or away from squares?

Frozen 2026-12-26 before computing any walk below (beyond the 10 known hitting exits, used as a sanity check).

## Why
P46 gives about 1.4·ln X expected squares below X for the orbit of 1, but the orbit has 21 below 10¹²
(≈ 0.76·ln X). One candidate for this factor of about 2 is selection bias: the exits s that the orbit
actually visits might sit at worse positions relative to √2, or have shorter reach, than random s.

The walk from 2s² is deterministic, so the only difference between orbit exits and random s is
*which* s occur. We compare the two sets at matched heights.

## Sets
- **O**: the distinct exits s ≥ 10⁴ of the orbit of 1 below 10¹² (`data/orbit/excursions_merged_to_1e12.txt`;
  39,406 lines with s ≥ 10⁴ before deduplication).
- **C**: for each s in O, 10 random odd s′ uniform in [0.95s, 1.05s], seed 47 (`code/orbit/p47/p47_lists.py`).

For each s: g = k² − 2s² (k the next even integer above s√2); pass = the Z-walk from 2s² reaches k²;
q = pass·2F/μ, the (T) landing chance (`code/orbit/p47/p47.c`).

## Predictions (no selection bias)
| id | statement | rule |
|---|---|---|
| P47a | pass rate (O) / pass rate (C) | within [0.80, 1.25] |
| P47b | mean q (O) / mean q (C) | within [0.50, 2.00] |
| P47c | consistency (data partly seen): the orbit's 3 hitting exits with s ≥ 10⁴ (12247, 30407, 478205) vs Σ_O q | 3 inside the central 95% Poisson range of Σ_O q |

## What would change our mind
- P47a or P47b near 0.5: the orbit's exits are biased away from squares, which would explain the
  factor of 2 and would mean Conjecture A's constant must include a selection factor.
- Both near 1: the factor of 2 lies elsewhere (the 13% (T) excess, the even-to-odd bookkeeping, or the
  orbit's 2.2% of time outside H).

## Second method
sympy re-walk of 5 random O and 5 random C entries with g ≤ 2·10⁴, compared exactly.
