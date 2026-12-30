# P53 preregistration: size of the convolution pieces for squares (2026-12-30, frozen before any run)

Context: `theory/R2_transfer_map_2026-12-30.md` (written after this file). The 2026 Poisson–Dirichlet method
for p − 1 handles the prime endpoint through bilinear (Type I/II) pieces with savings (log X)^{−D}. The
square analogue is the exact identity 1_□ = λ * 1, so for j ≥ 1
  T(X, j) := Σ_{j < k² ≤ X} λ(k² − j) = Σ_{M dyadic} S_M,   S_M := Σ_{M ≤ m < 2M} λ(m) Σ_{n ≤ X/m, mn > j} λ(mn − j).

Claim to test (Heuristic, "sparsity obstruction"): the pieces are of size about √X (random-sign model),
while the total is about X^{1/4}. Then even square-root cancellation in every piece gives only
|T| ≪ √X log X, which is the trivial bound for T. The transfer cannot work piece by piece.

Runs: X ∈ {10⁶, 10⁷, 10⁸}, j ∈ {2, 3, 5, 6, 7}. Two implementations: C (`code/p53/pieces.c`) for all X,
Python (`code/p53/pieces.py`) for X ∈ {10⁶, 10⁷}; outputs must agree exactly (integers).

Predictions (fixed now):
- (a) Identity check: Σ_M S_M = T(X, j) exactly, and T computed directly from k agrees. Any mismatch = bug.
- (b) For each (X, j), the median over dyadic M ≥ 2 of |S_M| / √X lies in [0.1, 10].
- (c) |T(X, j)| / X^{1/4} lies in [0.05, 20] for at least 13 of the 15 (X, j) pairs.
- (d) max_M |S_M| / |T| ≥ 10 for at least 13 of the 15 pairs (the pieces cancel by a large factor).
Fail of (b) or (d) would mean the pieces are much smaller than random, which would weaken the obstruction.
