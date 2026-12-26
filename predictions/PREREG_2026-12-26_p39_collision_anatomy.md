# P39 pre-registration: anatomy of exit-set collisions at a fresh k (2026-12-26)

Frozen before any run in the target window. Hash in `predictions/SHA256SUMS`.

## Background (exploratory, seen data: k ∈ (10⁴, 2·10⁴] and (9·10⁴, 9.2·10⁴])
Conjecture E says Σ|E_k| ≍ Σa_k. Its "loss" is a_k − |E_k|, the active deficits whose overshoot repeats. The exploratory anatomy, from `code/annular/exitsets/p39/anat.c`:
- ratio Σ|E|/Σa = 0.830 and 0.836;
- 100% of losses have min v₂(τ) below the bit length of the larger j, as Lemmas B and C force;
- 64–65% of losses involve a deficit whose τ(k² − j) has an odd part > 1 (a square factor p² ∥ … with an even exponent);
- 35% are both-certified cross-block pairs, the mechanism Theorem 3″ already controls;
- overshoot class sizes are geometric: 1: 141,601, 2: 24,404, 3: 4,273, 4: 577, 5: 66, 6: 6, so n₃/n₂ = 0.175.

## Target window
k ∈ (5·10⁵, 5·10⁵ + 2000], not computed before. JMAX = 8192, which exceeds the maximal τ below 10¹².

## Predictions
| id | statement | rule |
|---|---|---|
| P39a | Σ\|E_k\|/Σa_k | ∈ [0.838, 0.850] (interpolating 0.839 at 3·10⁵ and 0.849 at 10⁶) |
| P39b | share of the loss involving an odd τ-part | ∈ [0.61, 0.68] |
| P39c | share of the loss from both-certified cross-block pairs | ∈ [0.30, 0.40] |
| P39d | class-size ratio n₃/n₂ | ∈ [0.13, 0.22] |
| P39e | losses with min v₂(τ) < bit length of the larger j | = 100% (forced by Lemmas B and C; a bug check) |

**What would change my mind.**
- If P39b drifts well outside its band, the odd-τ (square-factor) mechanism is not a stable share. The decomposition of Conjecture E into two mechanisms would then be wrong.
- If P39d fails high, multiplicities are not geometric, and a bounded-multiplicity route to Conjecture E is unlikely.

## Second method
A sympy recount of a_k and |E_k| for 5 values of k in the window, compared exactly.
