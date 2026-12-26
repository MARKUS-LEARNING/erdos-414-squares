# P46 — pre-registration: is the expected number of square hits per unit of ln s constant?

Frozen 2026-12-26 before any of the runs below.

## The quantity
For the orbit of 1 (in H), a square hit needs (1) an exit at 2s², which by h(2m) = 2h(m) is an odd
walk landing on the odd square s², and then (2) the Z-walk from 2s² landing on the next even square k².
With g = k² − 2s² uniform on (0, 4√2·s), the expected number of hits per unit of ln s is

  A(s) = ρ(s)·K(s)/(8√2),

where ρ(s) is the chance that an odd walk crossing s² lands on it, and K(s) = ∫ P(reach k² and land) dg.
Conjecture A (Q(X) ≍ log X) says A(s) tends to a constant. P45 suggests the reach grows like L^{2.6},
not L², which would make A grow like about L^{0.6} if nothing else compensates.

We use model expectations (hypothesis (T), passed in P32, P37, P44): ρ_E = mean of 2F/μ over odd
walks, K_E = G·Σ_{reaching walks}(2F/μ)/#exits. Observed hits are reported alongside.

## Runs (seeds and ranges fixed here)
- **R, calibration:** 4000 random odd s in [10⁸, 1.1·10⁸), seed 461. `code/orbit/p46/p46r.c`.
- **R, target:** 4000 random odd s in [2.5·10⁹, 2.6·10⁹), seed 462.
- **K, calibration:** all odd s in [5·10⁷, 2·10⁸] with g ≤ G = 8·10⁴. `code/orbit/p46/p46k.c` (= p44.c with a
  32-bit prime table).
- **K, target:** all odd s in [1.5·10⁹, 2.9·10⁹] with g ≤ 8·10⁴.
(s lists for R from `code/orbit/p45/p45_slist.py`.)

## Predictions
| id | statement | rule |
|---|---|---|
| P46a | A_t/A_c (model expectations) | within [0.88, 1.12] |
| P46b | (T) for odd squares: hits/E in the R runs, each scale | within [0.80, 1.20] |

Rivals recorded in advance: A ∝ L^{0.6} gives about 1.10 (inside the band, so this test cannot separate
it from a constant; it can reject A ∝ L^{±1}, about 1.17 or 0.86).

## What would change our mind
P46a above 1.12: hits per unit ln s grow, so Q(X) grows faster than log X. Below 0.88: Q grows more
slowly (toward log log X). Either would revise Conjecture A's order.

## Second method
sympy re-walk of 5 R walks per scale and 3 K exits per scale, compared exactly.
