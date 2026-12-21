# P25 pre-registration: the Lemma B mechanism at k ~ 10⁶ (2026-12-21)

Frozen before any data for k > 2·10⁴ were computed. Do not edit; corrections go in a new dated file.

**Quantity.** For k ∈ [900001, 1000000] and V ∈ {3,4,5}, let
N_V(k) = #{1 ≤ j < 2^V : ω*(k² − j) ≥ V}, where ω*(n) = #{p : p ∥ n}.
By Lemma A, each such j has 2^V | τ(k² − j), so by Lemma B |E_k| ≥ N_V(k). This is the quantity the proof of Theorem 3 bounds from below.

**Model** (`code/annular/exitsets/p25_model.py 950000`):
- an independent Bernoulli(δ_p) for each prime p ≤ 950000, where δ_p is the exact local density of p ∥ k² − j;
- plus one independent Bernoulli(log 2) for a prime > k dividing k² − j. If such a prime exists, it is unique and simple.

**Predictions (mean of N_V over the window):**

| V | predicted E[N_V] |
|---|---|
| 3 | 4.9226 |
| 4 | 6.5386 |
| 5 | 7.0746 |

**Pass rule.** P25 passes for a given V if the observed mean is within ±10% (relative) of the prediction. It is scored separately for each V.

**Expected direction if it fails.** The model treats primes near k as independent. In reality two primes > √n cannot both divide n. So the model should *overestimate*, most of all for V = 5, where it relies on the upper tail.

**What would change our mind.** Theorem 3 does not depend on this model; its proof uses only primes ≤ K^{1/L³}. A failure would mean the numerical heuristic linking the theorem to observed |E_k| needs repair. A failure would not show the proof is wrong.

**Method (fixed now).**
- Run 1: a C sieve over primes ≤ 10⁶ with roots of x² ≡ j mod p, a p² check, and the cofactor rule.
- Run 2: Python/sympy `factorint` on 2000 random k from the window (seed 25), compared with Run 1 on the same k.
