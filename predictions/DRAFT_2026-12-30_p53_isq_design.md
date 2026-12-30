# P53 design DRAFT (not frozen): direct test of Hypothesis I_sq (2026-12-30)

Status: DRAFT. This file is not a preregistration. The frozen version will be a new file
`PREREG_2026-12-30_p53_isq.md` with its SHA-256 in `SHA256SUMS`, written before any run.

Goal: test whether the law of the large prime factors of n = k² − j depends on the block of j beyond
what the small primes explain (Hypothesis I_sq, `theory/C2_next_steps_2026-12-29.md` §3a).

Planned method:
- k uniform in (K, K + 10⁶], K ∈ {10⁷, 10⁸}; non-square j in blocks B₁ = [2, 15], B₂ = (16, 63], B₃ = (64, 255].
- Factor n completely by a polynomial sieve over k: for each prime p ≤ √(max n) ≈ K + 10⁶, the roots of x² ≡ j (mod p).
  The cofactor left after sieving to √n is 1 or a prime. Second implementation: Python with sympy factorint on a random subsample.
- Rough part b = product of the prime factors > n^ε, ε ∈ {1/5, 1/4}.
- Statistics per (j, ε): P(Ω(b) even); law of N_ε = Ω(b); V₁ = log P⁺(n)/log n quantiles.
- Null model per j (fixed before the runs, no fitted constants): independent divisibility by primes p > n^ε with
  probability ρ_j(p)/p (ρ_j(p) = number of roots of x² ≡ j mod p), plus the exact count of k that is forced by the
  "one prime above √n" constraint. The comparison is model-vs-data per j, then the spread across blocks.
- Pass/fail rule (to be fixed in the frozen file): I_sq passes if the block-to-block differences of the
  model-corrected statistics are within 3σ (binomial σ). A difference beyond 5σ that persists from K = 10⁷ to 10⁸ falsifies I_sq at these sizes.
