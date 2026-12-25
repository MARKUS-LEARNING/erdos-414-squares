# P34 pre-registration: the independence (Kubilius) model for 2-adic block counts (2026-12-22)

Frozen before the scored window is computed. Do not edit; corrections go in a new dated file.
Tests the model behind `theory/exit_sets_kubilius.md` (Lemma L + Lemma M) on the exact quantities its theorems count.

## Quantity
- Window k ∈ (10⁷, 10⁷ + 2·10⁵]; shifts 1 ≤ j ≤ 1023; B_V = [2^{V−1}, 2^V).
- ω*_{j,z}(k) = #{odd p ≤ z : p ∤ j, p ∥ k² − j}, for z ∈ {23, 1000, 3162 (≈ √K)}.
- **B** = mean over k of Σ_V #{j ∈ B_V : ω*_{j,z}(k) ≥ V} (the Theorem 5 count).
- **N_V** = mean over k of #{j < 2^V : ω*_{j,z}(k) ≥ V}, V = 3..6 (the Lemma B / Theorem 3′ count).
- Model: S_j a sum of independent Bernoulli(δ_p), δ_p = (1 + (j/p))(p − 1)/p², p odd, p ≤ z, p ∤ j. Predicted B = Σ_j P(S_j ≥ V(j)), N_V = Σ_{j<2^V}P(S_j ≥ V). Computed by `code/annular/exitsets/p34/p34_model_fast.py` (exact DP; checked equal to `p34_model.py` for z = 23, 1000).

| z | B | N3 | N4 | N5 | N6 |
|---|---|---|---|---|---|
| 23 | 1.17089 | 0.39960 | 0.11133 | 0.02566 | 0.00245 |
| 1000 | 3.35859 | 1.62615 | 1.20243 | 0.83479 | 0.39835 |
| 3162 | 4.15852 | 1.92659 | 1.57625 | 1.20237 | 0.65010 |

## Predictions (relative error = observed/model − 1)
- **P34a (z = 23, nearly automatic):** B within ±1%; N3, N4 within ±3%. (N5, N6 too small to score.)
- **P34b (z = 1000, u = log k²/log z ≈ 4.7):** B within ±3%; N3, N4, N5 within ±5%.
- **P34c (z ≈ √K, u ≈ 4):** B within ±5%; N3, N4, N5 within ±10%.
- **P34d (sign):** at z ≈ √K, observed B ≥ model (the deviation, if any, is positive).

*Disclosure.* While testing the code I ran an unscored window of 200 values k ∈ (5·10⁶, 5·10⁶ + 200]: z = 1000 gave B = 3.47 (+3.3%), z ≈ √K gave B = 4.35 (+4.6%), N5 = 1.31 (+9%), N6 = 0.745 (+15%). P34d is informed by that peek; the tolerances were chosen from it too, so P34b/c are weak tests. P25 (all primes, k ~ 10⁶) found the opposite sign (−26% at V = 5), so the sign at z ≈ √K is genuinely uncertain.

## Method (fixed now)
- **Run 1.** C sieve `code/annular/exitsets/p34/p34sieve.c` (Tonelli–Shanks roots mod p, p² checked directly): `gcc -O3 p34sieve.c -o p34sieve && ./p34sieve 10000000 200000`.
- **Run 2.** `p34check.py 10000000 300 300`: trial division by every odd prime ≤ 3162, no root finding, on k ∈ (10⁷, 10⁷+300], compared exactly with `./p34sieve 10000000 300`. Must agree exactly.

## What would change our mind
- P34a failing would mean a counting bug.
- P34b failing by more than 5% at u ≈ 4.7 would mean the model is worse than the Kubilius total-variation heuristics u^{−θu} suggest, and Lemma L's prime range z = K^{1/(C log log K)} might be hiding a real problem at practical scales (it would not refute the asymptotic lemma).
