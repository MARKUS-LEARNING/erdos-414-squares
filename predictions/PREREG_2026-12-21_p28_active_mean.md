# P28 pre-registration: the mean of a_k near k = 10⁵ (2026-12-21)

Frozen before any computation of a_k for k > 2·10⁴. Do not edit; corrections go in a new dated file.

**Quantity.** ā = the mean of a_k = #{1 ≤ j ≤ 2k − 2 : τ(k² − j) ≥ j} over k ∈ (90000, 100000] (10⁴ levels).

**Predictions.**
- **H0 (parameter-free heuristic, theory/active_deficits_upper.md).** E a_k ≈ log k² + 2γ, which gives **ā = 24.0768**.
- **H1 (fit, not a test of theory).** H0 plus a square-deficit term c·(log k)^{2√2−2}, with c = 0.03466 fitted to k ∈ (5000, 20000] (in-sample mean excess 0.2211). This gives **ā = 24.3382**. It tests only whether the excess grows like (log k)^{0.83}.
- **Direction.** ā > H0. In-sample, the excess over H0 was positive and growing.

**Precision.** The in-sample standard deviation of a_k is 2.43, so the standard error over 10⁴ levels is about 0.03 (ignoring correlation).

**Pass rules.** H0 passes if |ā − 24.0768| ≤ 0.10. H1 passes if |ā − 24.3382| ≤ 0.10. Both can fail.

**What would change our mind.**
- If both fail with ā far above H1, the excess is not a small lower-order term. The constant 2 in "Σ a_k ~ 2K log K" would then be in doubt (not the order: Theorems 3 and 4 do not depend on this).
- If ā < H0, the square-deficit explanation is wrong.

**Method (fixed now).**
- **Run 1.** C segmented sieve of τ over n ∈ [90000², 10¹⁰), using primes ≤ 10⁵ plus a final cofactor > 1, which then counts as one more prime. a_k is computed from it (`code/annular/exitsets/p28_active.c`).
- **Run 2.** sympy `divisor_count` for 30 random k (seed 28), all j ≤ 2k − 2, compared with Run 1.
