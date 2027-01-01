---
name: parity_window_C2_2026-12-31
description: R4 result: how far a Selberg-type parity conspiracy can move the constant in C2 (Σa ~ C K log K); window ≈ C·(1 ± 1/3)
---
# R4: the parity window for the constant in C2 (2026-12-31)

Jordan chose R4. Question: if an argument sees only what sieves see (congruence sums at level 1/2 for
each shift j, the mean of τ, the small primes), how precisely can it pin down the constant C in
Σ_{k≤K} a_k ~ C K log K? C2 says C = 2. Status labels as in the project rules. Numbers from P54
(`predictions/RESULT_2026-12-31_p54_parity_window.md`).

## 1. The conspiracy (Selberg's parity example, adapted)
Σ_k a_k = Σ_j #{k : τ(k² − j) ≥ j}. Re-weight each value n by w(n) = 1 + ε_j·φ(n_s)·λ(n), where |ε_j| ≤ 1, n_s is
the W-smooth part of n (W fixed or slowly growing), |φ| ≤ 1, and λ is Liouville's function. Write n = n_s·r. Then λ(n) = λ(n_s)λ(r),
and r is a W-rough number of size about x. Its λ has mean ≈ 0 on every congruence class d ≤ x^{1/2} (Buchstab-type
decay; measured |E λ(r) | class| ≤ 0.0025 for W ≤ 30 at x = 10¹²). So every congruence sum, and the τ-mean, is unchanged to
first order. The count for shift j moves by ε_j·E[φ(n_s)λ(n)1{τ(n) ≥ j}]. The best choice of signs moves C by the factor 1 ± Δ, where

  Δ = Σ_j E_{n_s} |E[λ(n)1{τ(n) ≥ j} | n_s]| / Σ_j P(τ(n) ≥ j).

Since λ and τ of n_s are fixed once n_s is, the conditional law only needs the class (τ(n_s), λ(n_s)).

**Status.** On the integers this is the classical parity barrier (Selberg); with W fixed, the needed cancellation of λ on progressions is standard there.
For the family k² − j, the claim that the re-weighted family still has the same level-1/2 sums is itself a
Chowla-type statement. So for our family the window is a **Heuristic barrier**: it is what the standard abstract
sieve framework cannot exclude.

## 2. Exact value in the squarefree Poisson model (Proved, elementary)
For squarefree n, τ = 2^ω and λ = (−1)^ω. With s(j) = (−1)^{⌈log₂ j⌉} and Σ_{j≤2^ω} s(j) = (−1)^ω(2^ω + 2(−1)^ω)/3,
  Σ_j s(j)·E[λ 1{τ ≥ j}] = (E τ + 2 E λ)/3 exactly.
So Δ ≥ 1/3 + (2/3)Eλ/Eτ for every law supported on squarefree n. For ω ~ Poisson(λ₀) this is an equality:
Δ = 1/3 + (2/3)e^{−3λ₀}. (P54a: the numerics reproduce this formula to 5 digits.)

## 3. Measurements (Observed)
| setting | signs may depend on | Δ |
|---|---|---|
| Poisson, squarefree | j | 1/3 + (2/3)e^{−3λ₀} (exact) |
| integers near 10⁹, 10¹² (10⁷ each) | j only | 0.109, 0.105 |
| integers near 10¹², with prime squares (smeared Poisson model) | j only | 0.115 (model), drifts to ≈ 0.11 |
| integers near 10¹² (2 × 2·10⁶, split-half) | j and the class of the W-smooth part, W = 10 / 30 | 0.315 / 0.330 |
| **family k² − j**, k ∈ [10⁶, 10⁶ + 10⁵) | j only | 0.148 |
| **family k² − j**, same k | j and the class of the 10-smooth part | **0.303** |

With signs allowed to depend on j alone, prime squares smear the dyadic sign pattern and Δ drops to about 0.11.
An adversary who also sees the small primes, which is exactly the information sieves have, recovers Δ ≈ 1/3.

## 4. Conclusion
**Parity window (Heuristic barrier, numbers Observed):** information at the level of sieve methods cannot pin
the constant in C2 better than about
  C ∈ [2·(1 − 0.30), 2·(1 + 0.30)] ≈ [1.4, 2.6] at k ≈ 10⁶, tending to [4/3, 8/3] if the Poisson picture holds.
So the constant 2 is ±33% parity-sensitive for sieve-only arguments. It is not a second-order effect.

**Scope (after `corrections/2026-12-31_review.md`).** This is a barrier for arguments that use only sieve-level information.
It does not claim that block independence or rough-part cancellation is *necessary* for C2; the review shows that
neither has been proved necessary. In the review's notation, C2 ⇔ Σ_{j≤2K}(F_j − G_j) = o(log K). The conspiracy above
moves Σ_j F_j by about ±Δ·2 log K while every sieve-visible quantity stays fixed, so no sieve-only estimate can prove
that criterion.

## 5. The full linear program beyond parity (assessment)
At level 1/2 there are invisible changes other than ±λ. One example moves mass between "n has a prime factor above
x^{1/2}" and products of primes near x^{1/2}, compensated so that every intensity with total size below 1/2 is kept
(Bharadwaj–Rodgers Lemma 7). Those changes can only widen the window, so ±1/3 is a lower bound on its width. Computing the
full window needs a precise axiom set (which level-1/2 statistics count as known, jointly over the small part and the
rough part) and a discretized program over partition laws. It is feasible, but it would sharpen a negative statement
that is already clear. We recommend stopping here.

## 6. What would change our mind
- A parity-free argument giving any two-sided bound for C inside [4/3, 8/3] narrower than ±1/3: the barrier analysis would be wrong.
- Family values of Δ′ moving well away from 1/3 at larger k (the 10⁶ value is 0.30).
