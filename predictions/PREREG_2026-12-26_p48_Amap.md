# P48 — pre-registration: the hit rate A(s) rises with s and stays below its large-s value

Frozen 2026-12-26 before the runs below.

A(s) = ρ_E·K_E/(8√2) is the model's expected even-square hits per unit of ln s, defined and computed
exactly as in P46 (`code/orbit/p46/p46r.c`, `p46k.c`, `p46_score.py` logic, G = 8·10⁴, W = 2·10⁵).
P46 found A = 1.40 at s ≈ 10⁸ and 1.44 at s ≈ 2·10⁹. The orbit of 1 itself had Σq ≈ 0.79 per unit of
ln s at s ∈ [10⁴, 7·10⁵] (P47, exploratory).

## Runs
| point | R walks (random odd s, 4000, seed) | K exits (all odd s with g ≤ G) |
|---|---|---|
| A₁ | [3·10⁵, 3.3·10⁵), seed 481 | [2·10⁵, 5·10⁵] |
| A₂ | [10⁶, 1.1·10⁶), seed 482 | [5·10⁵, 2·10⁶] |
| A₃ | [10⁷, 1.1·10⁷), seed 483 | [5·10⁶, 2·10⁷] |

## Predictions
| id | statement | rule |
|---|---|---|
| P48a | ordering | A₁ < A₃ and A₂ < A₃ < 1.40 · 1.10 |
| P48b | level at the orbit's heights | A₁ within [0.55, 1.10] |

## What would change our mind
A₁ near 1.4 or above: A does not rise, so the orbit's lower rate (0.79) would need another cause
(its exit rate, not the landing chance). A₃ above 1.54: A is not monotone and the flattening read from
P46 is wrong.

## Second method
sympy re-walk of 3 R walks and 2 K exits per point, compared exactly (as in P46).
