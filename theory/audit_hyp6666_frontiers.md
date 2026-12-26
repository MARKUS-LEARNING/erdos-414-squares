---
name: audit_hyp6666_frontiers
description: Line-by-line audit of the Hyp6666 "Square frontiers" proof (paper/frontiers.tex)
---
# Audit of the Hyp6666 "Square frontiers" theorem (2026-12-26)

**Source.** github.com/Hyp6666/erdos-414-spiro, commit 1c90a7e (2026-11-28), `paper/main.tex`
(statement) and `paper/frontiers.tex` (proof). Unrefereed; Codex-assisted per its own statement.

**Theorem.** With a_s = #{1 ≤ j ≤ 2s−2 : τ(s² − j) ≥ j} and E_s = {τ(s² − j) − j}:
X log X ≪ Σ_{X<s≤2X}|E_s| ≤ Σ a_s ≪ X log X, and ≥ c′X roots s have |E_s| ≥ c log X.

**Verdict.** We found **no error**. Every step below was checked by hand; the Tenenbaum input was checked against
its published statement. Label: **Known (claimed, unrefereed); audited by us, no gap found.** It is not Proved by us.

## Upper bound Σ a_s ≪ X log X

| step | what it says | our check |
|---|---|---|
| (rough) | Σ_s τ(s² − j)² ≪ X(log X)^C, uniformly in j ≤ 4X | OK. Prime factors of n ≤ 4X² fall in ≤ 3 groups of product ≤ 2X (one prime > 2X costs a factor 4), so τ(n)² ≤ 4Σ_{m\|n, m≤2X}τ(m)⁶. The count is ≤ Σ_m τ(m)⁶ρ_j(m)(X/m + 1) ≤ 3X Σ τ(m)⁶ρ_j(m)/m, and ρ_j(p^a)/p^a ≤ 4p^{−⌈a/2⌉} makes every Euler factor 1 + O(1/p), uniformly in j. |
| large j | j > (log X)^B cost O(X) | OK: 1[τ ≥ j] ≤ τ²/j², sum over j > J gives X(log X)^C/J. |
| square j | cost O(X log X) | OK: t ≤ log X directly; larger t by 1[τ ≥ t²] ≤ τ/t² and Σ_s τ(s² − t²) ≪ X(log X)². |
| squarefull part m | keep m ≤ (log X)^{B′}, B′ > 6B + 8 | OK: medium m cost X·2^{1+ω(m)}√j/m, the squarefull series Σ2^{ω(m)}m^{−3/4} converges, and Σ_{j ≤ (log X)^B}√j needs B′/4 > 3B/2. Large m: Lemma "sqtail" (Pell spacing ≥ 2 + √3 between solutions of s² − wq² = d). Checked. |
| ω(v) = k large | k > RL costs O(X) | OK: 2^{2k} ≤ τ² and (rough). |
| Lemma "char" | Σ_{j≤Y} e^{AM(j)}G(j)^A ≪_A Y, M(j) = sup_z \|Σ_{p≤z}χ_b(p)/p\| | OK. Dyadic L² bounds (diagonal 1/P, off-diagonal P²/Y via incomplete character sums), the multiplicative large sieve for P ≥ Y³, and Siegel–Walfisz for z ≥ exp(Y^δ) (modulus ≤ 4Y ≤ (log z)^{1/δ}). This handles a possible exceptional character, with ineffective constants. The Chebyshev tail integrates since Aδ < 1/4. |
| main term | Tenenbaum's local upper bound for ω(Q_a(t)) = k, Q_a(t) = mt² + 2at + (a² − j)/m, uniform in polylog coefficients and k ≤ RL | OK, checked against the source: G. Tenenbaum, J. Number Theory 182 (2018) 88–95, Théorème 1 and Remarque (ii) (author's copy, fetched 2026-12-26). The bound is uniform for x > c₀‖Q‖, x^α ≤ y ≤ x, k ≤ R log₂x. The bad-prime factor is (βD/φ₀(βD))^K with β = m and D = disc Q_a = 4j, so it is a power of G(m)G(j). The bias enters as e^{(R+1)M} with M = sup_x \|Σ_{p≤x}ρ(p)/p − log₂x\| = M(j) + O(1 + Σ_{p\|2jm}1/p). H66 splits the t-interval to meet x^α ≤ y ≤ x. Our text extraction of the displayed formula was partly garbled, so a reader should confirm the exact exponent placement in the original. |
| final sum | Σ_k 2^k L^{k−1}/(k−1)! = 2e^{2L} = 2(log X)², times X/log X | OK. The j-sum uses Σ_{j≤D}(m,j) ≤ Dτ(m), Cauchy–Schwarz and Lemma "char"; the squarefull series Σ2^{ω}τ^{3/2}G^{C}/m converges. |

## Lower bound Σ|E_s| ≫ X log X

| step | our check |
|---|---|
| good shifts j ∈ (2^{k−1}, 2^k], 6 \| j, non-square, M(j) + log G(j) ≤ C₀, for \|k − 2L\| ≤ √L | OK: Markov on Lemma "char" leaves ≫ 2^k of them. |
| k chosen primes in (p₀, y], y = X^ε, exact valuation 1; all other primes ≤ y sieved out | OK. 6 \| j makes g(2) = 1/2 and g(3) = 1/3, so no fixed prime divisor. Dimension 2, level X^{1/4}, progression length ≥ X^{3/4} since a ≤ X^{1/8}. Lower sieve product ≫ 1/log X by the bound on M(j). |
| count per shift ≫ X L^k/(k! log X) | OK: Σ_a ρ_j(a)/a ≫ W^k/k! with W = L + O(1); distinct a give disjoint sets of s. |
| crossing | OK: τ(s² − j) = 2^k t with 2 ≤ t ≤ 2^{⌈3/ε⌉}, so τ ≥ 2^{k+1} > j. |
| distinct landings | OK: e = 2^k t − j ∈ [2^k, T₀2^k] fixes k up to O(1), then t fixes j. Bounded multiplicity. |
| total | OK: Σ_{\|k−2L\|≤√L}(2L)^k/k! ≫ e^{2L} = (log X)². |
| positive proportion | Plausible: two-polynomial Tenenbaum bound gives Σ Z_s² ≪ X(log X)²; then Cauchy–Schwarz. Same Tenenbaum theorem with two polynomials (r = 2); the new bad primes divide j₁ − j₂. |

## Numerical check
P43 (pre-registered, `predictions/RESULT_2026-12-26_p43.md`): all four parts pass at k up to 10⁷.
a_k/ln k ≈ 2.15 is flat; |E|/a rises slowly from 0.830 to 0.854.

## What would change our mind
- Tenenbaum's Theorem 1 turns out not to be uniform in the way used (bad primes, interval length
  conditions): then the upper bound needs repair, and our Theorem 4′ (K log K log log K) would again be
  the best bound we know.
- A drop of |E|/ln k at larger k (P43 shows a rise).

## How to build on it
1. **The constant.** H66 gives only the order. P43 suggests Σa_k ~ C·K log K with C ≈ 2.15–2.17
   (Observed), not 2. An asymptotic with an explicit Euler-product constant is a natural next theorem.
2. **Pre-specified orbits.** H66's own closeout says the gap to #414 is control of *given* old orbits.
   Our Conjecture A (the orbit of 1 and Pell-near exits) sits exactly there.
