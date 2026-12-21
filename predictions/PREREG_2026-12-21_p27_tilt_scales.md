# P27 pre-registration: tilted moments across scales (2026-12-21)

Frozen before any measurement of these quantities. Do not edit; corrections go in a new dated file. Suggested by Jordan (review of 84c6ff2, §5): "measure the tilted distribution itself over several increasing values of K".

## Quantity
- K ∈ {10⁴, 10⁵, 10⁶, 10⁷}; window k ∈ (0.9K, K].
- j ∈ {2, 3, 5, 7, 11, 13}; y ∈ {1.5, 2}.
- θ ∈ {1/8, 1/4, 1/2, 1}, with z = ⌊K^θ⌋.
- ω*_z(k) = #{p ≤ z prime : p ∤ 2j, p ∥ k² − j}.
- Measured: m = mean over the window of y^{ω*_z}.
- Theory: M_j(y, z) = ∏_{p≤z, p∤2j} (1 + (y − 1)δ_p), with δ_p = (1 + (j|p))(p − 1)/p². Values are in `data/annular/p27/model_M.txt`, from `code/annular/exitsets/p27_model.py`, computed before the data.
- Ratio r = m / M. "j-averaged ratio" means the arithmetic mean of r over the 6 values of j.

Lemmas T1/T2 say r → 1 when z = K^{1/L³} (very small z). They say nothing for fixed θ. This test asks what happens at fixed θ.

## Predictions
- **S27 (sanity, nearly automatic).** At θ = 1/8 and K ≥ 10⁵, |r − 1| ≤ 0.03 in at least 90% of the 36 cells (2 K × 6 j × 3… namely K ∈ {10⁵, 10⁶, 10⁷}, 6 j, 2 y = 36 cells).
- **H2 (dependence at full range).** At θ = 1 and y = 2, the j-averaged ratio is < 0.95 at each K ≥ 10⁵. *Disclosure:* P25 (k ~ 10⁶, all primes) already showed the variance of ω* is about half the independence value, so H2 is weakly informed by earlier data.
- **H3 (scale invariance at fixed θ).** For θ ∈ {1/2, 1} and y = 2, the j-averaged ratios at K = 10⁵, 10⁶, 10⁷ span ≤ 0.05; that is, max − min ≤ 0.05 for each θ. Reasoning: size constraints depend on u = log(k²)/log z = 2/θ, not on K. This is genuinely untested.
- **H4 (monotone in θ).** For each K ≥ 10⁵ and y = 2, the j-averaged ratio is non-increasing in θ (1/8 ≥ 1/4 ≥ 1/2 ≥ 1), within a tolerance of 0.01.

K = 10⁴ is reported but not scored, because its window has only 1000 values.

## Method (fixed now)
- **Run 1.** C sieve (`code/annular/exitsets/p27sieve.c`). For each prime p ≤ K with p ∤ 2j, take the roots of x² ≡ j (mod p) by Tonelli–Shanks, then check p² directly on each hit.
- **Run 2.** sympy `factorint` on 300 random k (seed 27) from the K = 10⁷ window. Compare ω*_z for all θ against Run 1; there must be 0 mismatches.

## What would change our mind
- If H3 fails (the ratio drifts with K at fixed θ), the size-constraint explanation of P25 is incomplete.
- If S27 fails, something is wrong with the counting itself. That would need investigation before any use of Lemmas T1/T2 numerics.
