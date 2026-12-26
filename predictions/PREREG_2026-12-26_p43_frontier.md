# P43 — pre-registration: square-frontier scaling (test of the Hyp6666 "Square frontiers" theorem)

Frozen 2026-12-26, before any of the windows below was computed.

Claim under test (Known, claimed and unrefereed: github.com/Hyp6666/erdos-414-spiro, paper/frontiers.tex):
X log X ≪ Σ_{X<s≤2X} |E_s| ≤ Σ a_s ≪ X log X, and a positive proportion of s have |E_s| ≥ c log X.
Here a_s = #{1 ≤ j ≤ 2s−2 : τ(s² − j) ≥ j} and E_s = {τ(s² − j) − j : such j} (Li's notation).

Windows: k ∈ (10^i, 10^i + 1000] for i = 4, 5, 6, 7 (1000 consecutive k each).

- **P43a (order).** mean a_k / ln k lies in [1.8, 2.6] in all four windows.
- **P43b (distinct landings, Conjecture E).** mean |E_k| / mean a_k lies in [0.75, 0.92] in all four windows.
- **P43c (positive proportion).** The fraction of k with |E_k| ≥ 0.5 ln k is ≥ 0.85 in every window and
  never drops by more than 0.03 from one window to the next.
- **P43d (our heuristic constant, NOTES §35).** mean a_k is within 5% of 2 ln k₀ + 2γ, where
  k₀ = 10^i + 500 and γ is Euler's constant.

What would change our mind: a steady downward drift of mean |E_k|/ln k or of the P43c fraction across
the four windows would point to a gap in the H66 lower bound, or show that its asymptotic regime starts
far beyond 10⁷. P43d failing would mean our constant 2 is wrong, not H66.

Method 1: code/annular/exitsets/p43/p43.c (segmented sieve of τ on [k² − J, k² − 1], J = min(2k−2, 40000);
the largest τ(n) for n < 1.1·10¹⁴ is far below 40000).
Method 2: code/annular/exitsets/p43/p43_sympy.py, sympy divisor_count on 5 random k per window with
J = min(2k−2, 20000), compared row by row.
