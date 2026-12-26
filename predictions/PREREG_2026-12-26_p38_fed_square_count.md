# P38 pre-registration: how many GGPY-type fed squares are there? (2026-12-26)

Frozen before any count in the target ranges. Hash in `predictions/SHA256SUMS`.

## Question
`theory/fed_squares_note.md` proves #{m ≤ M : m² fed} ≫ M/(log M)^{21+ε}, a crude bound. How many constructed fed squares are there in truth?

N_ik(X₀, X₁) counts the x ∈ [X₀, X₁) for which pair (i, k) of L₁ = 2310x + 61, L₂ = 154x + 3, L₃ = 30x + 1 consists of two E₂ numbers, each with both primes > 100.

## Model (fitted; fixed now)
N_ik ≈ c_ik ∫ g(L_i(x)) g(L_k(x)) dx, where g(L) = Σ_{100<p≤√L} 1/(p log(L/p)) is the density of the products pq ≤ L with 100 < p < q.
- The constants c_ik absorb local (singular-series) factors. They are **fitted** on dyadic bins x ∈ [2¹², 2¹⁸), data already seen: c = (11.97, 17.43, 9.36).
- The in-sample ratios observed/model are flat within ±5% over the six bins (`code/feeding/p38/p38_model.py`).
- An earlier model, g = log log L / log L, **drifted** in-sample from 0.6 to 1.1 and was rejected before freezing.
- Asymptotically g(L) ~ log log L / log L, so the model says N(X) ≍ X(log log X)²/(log X)² (Heuristic).

## Predictions
| id | range of x | prediction (pairs 12 / 13 / 23, total) | rule |
|---|---|---|---|
| P38a | [2²⁰, 2²¹) | 44,122 / 62,898 / 33,528; total 140,549 | total within ±5% |
| P38b | [2²², 2²³) | 177,008 / 255,298 / 137,580; total 569,886 | total within ±7% |
| P38c | both ranges | each pair separately | within ±8% |

**What would change my mind.** A systematic miss in one direction that grows from P38a to P38b would mean the g·g shape is wrong. Possible causes are correlations between the two E₂ events, or a slower second-order term. Then the true count's order would need rethinking before any sharper theorem is attempted.

## Method and second method
- Primary: `code/feeding/p38/e2count.c`, a sieve over x by prime progressions on each form.
- In-sample cross-check, already done: it reproduces the Python/sympy and C trial-division counts exactly at x ≤ 5060 (127/123/50) and x ≤ 2·10⁵ (7790/10544/5326).
- Second method on the target: trial-division recount (`code/feeding/ggpy_fed.c` logic) on a random sub-window of 10⁴ x in each range, compared exactly.
