# P45 — pre-registration: the reach of Z-walks grows like (log s)²

Frozen 2026-12-26 before either run below (calibration or target) was computed.

## Question
After an exit 2s² (s odd), the walk n → n + τ(n) moves in Z = {n ≡ 0 mod 4}. Let D be the distance
from 2s² to the walk's first point that is back in H = {n ≡ 2 mod 4} or is a square. The Pell-near
landing picture (`theory/pell_landing.md`) needs P(D ≥ g). The heuristic there says the scale of D
grows like (log s)²: each Z-step leaves Z with probability ≍ 1/log n, and the mean step is ≍ log n.
P44's pass rates hinted at this (exploratory).

## Design (code `code/orbit/p45/p45.c`, s lists from `p45_slist.py`, seeds fixed here)
- **Calibration**: N = 2000 random odd s in [10⁸, 1.1·10⁸), seed 451. Measure mean D, median D, and
  the survival S_c(t) = P(D ≥ t).
- **Target**: N = 2000 random odd s in [2.5·10⁹, 2.6·10⁹), seed 452.
- Scale factor r = (L_t/L_c)², with L = ln(2s̄²) at the midpoints s̄ = 1.05·10⁸ and 2.55·10⁹.
  r = (ln(2·2.55²·10¹⁸)/ln(2·1.05²·10¹⁶))² ≈ 1.378.

## Predictions (target computed from calibration, no fitted constant)
| id | statement | rule |
|---|---|---|
| P45a | mean D (target) / (r · mean D (calibration)) | within [0.88, 1.12] |
| P45b | median D (target) / (r · median D (calibration)) | within [0.85, 1.15] |
| P45c | S_t(10⁴) vs S_c(10⁴/r) | absolute difference ≤ 0.04 |

Rival hypotheses, recorded in advance: no growth (ratio of means ≈ 1.00) or growth like log s
(ratio ≈ 1.17). P45a separates (log s)² from both if the statistical error is about 3%.

## What would change our mind
- P45a below 0.88: the reach grows more slowly than (log s)². Then Q(X) in Conjecture A would grow more
  slowly than log X (for example like log log X if the reach stays bounded).
- P45a above 1.12: faster growth, so Q would grow faster than log X.

## Second method
Python with sympy divisor_count re-walks 10 random calibration s and 3 random target s, comparing
D, steps and end code exactly.
