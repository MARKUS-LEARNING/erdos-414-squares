# Theorem 4′: Σ_{k≤K} a_k ≪ K log K · log log K (2026-12-21)

**Status: Proved (informal), candidate.** Not expert-reviewed. It sharpens Theorem 4 of theory/exit_sets_note.md (§5), which is frozen. It removes the factor (log K)^δ that the pointwise bound L_M(1, χ_j) ≪_ε j^ε caused, by averaging over j instead.

**Theorem 4′.** Σ_{k≤K} a_k ≪ K log K · log log K.

Together with Theorem 3: K(log K)^{1−o(1)} ≤ Σ|E_k| ≤ Σa_k ≪ K log K·log log K.

## What changes
Only step 2 of Theorem 4 changes: the non-square j ≤ J₁ = (log K)^{2^{33}}. Steps 1 (j > J₁, fourth moment) and 3 (squares) give o(K) and O(K log K), as before. We need

(★)  Σ_{j≤J₁, j nonsquare} N_j ≪ K log K · log J₁.

## Step 2′
Put A = 2^{35} and M₀(j) = exp(j^{1/A}). Note M₀(j) ≤ exp((log K)^{1/4}) = K^{o(1)} for j ≤ J₁.

- **Small k (k ≤ 2M₀(j)).** These contribute at most Σ_{j≤J₁} 2M₀(j) ≤ J₁·K^{o(1)} = o(K).
- **Large k (dyadic M ≥ M₀(j)).** Let q ≤ 4j be the conductor of χ_j. Then q ≤ (log M)^{A}·4, so Siegel–Walfisz applies to every prime p > M. Partial summation gives |Σ_{p>M} χ_j(p)/p| = O_A(1). Hence L_{2M}(1, χ_j) ≪ L(1, χ_j), with an absolute constant (ineffective).
- **Combine.** Using Li's Lemma 8.6 and summing over dyadic M ≤ K,
  N_j ≤ j^{−1}Σ_k τ(k² − j) ≪ j^{−1}·K log K·D_C(j)·L(1, χ_j) + j^{−1}·o(K/J₁).

So (★) follows from the averaged bound

(AV)  Σ_{j≤Y, j nonsquare} D_C(j) L(1, χ_j) ≪ Y,  for all Y ≥ 2,

by partial summation: Σ_{j≤J₁} D_C(j)L(1, χ_j)/j ≪ log J₁.

## Proof of (AV) (elementary, using Pólya–Vinogradov)
1. **Reduce to squarefree s.** Write j = su² with s > 1 squarefree. Then χ_j = χ_s and D_C(j) ≤ D_C(s)D_C(u). Since Σ_u D_C(u)/u² < ∞, it is enough to show Σ_{s≤S, s squarefree, s>1} D_C(s)L(1, χ_s) ≪ S.
2. **Truncate.** For the primitive character χ_s of conductor ≤ 4s, Pólya–Vinogradov and partial summation give L(1, χ_s) = Σ_{n≤N} χ_s(n)/n + O(√s·log s/N). Take N = S^{0.6}. The error terms total ≪ S^{1.5}·log S/S^{0.6}·(log S)^C = o(S).
3. **Expand the weight.** D_C(s) = Σ_{d|s} g(d) with g(d) = μ²(d)C^{ω(d)}/d, and Σ_{d≤S} g(d) ≪ (log S)^C.
4. **Square n = m².** χ_s(m²) ∈ {0, 1}. This part is ≤ Σ_m m^{−2}·Σ_{s≤S} D_C(s) ≪ S.
5. **Non-square n ≤ N.** For fixed n, s ↦ χ_s(n) is (up to a factor depending only on the 2-part of s) a non-principal character in s with modulus ≪ n. This uses quadratic reciprocity; the 2-part is split into ≤ 8 residue classes of s mod 8.
   - Remove squarefreeness with μ²(s) = Σ_{e²|s} μ(e).
   - Apply Pólya–Vinogradov in s for each d and e. Each inner sum is ≪ √n log n.
   - The sum over e ≤ √S, weighted by g(d), totals ≪ √S·√n log n·(log S)^C.
   - Summing (1/n)·that over n ≤ N gives ≪ √S·√N·(log S)^{C+1} = S^{0.8+o(1)} = o(S). ∎

## Self-audit
1. **The conductor of χ_j.** Li's Lemma 8.6 uses χ_j(p) for p ∤ 2j, which is the Kronecker character of Q(√j) = Q(√s), with conductor |disc| ≤ 4s ≤ 4j. ✓
2. **Siegel–Walfisz range.** We need q ≤ (log t)^{A} for t ≥ M ≥ exp(j^{1/A}). Since (log t)^A ≥ j ≥ q/4, this holds after enlarging A by a constant. ✓ The constants are ineffective.
3. **Step 5.** The map s ↦ (D_s/n) is a character in s only after fixing s mod 8, because of the 2-adic part of D_s. This splits into 8 classes, each a twist by a character mod 8. ✓ Non-principality for non-square n holds after removing the square part of n (n = n₀m², with n₀ > 1 squarefree). Then (s/n₀) is non-principal in s. The factor χ_s(m²) only removes s sharing primes with m, which is handled by inclusion–exclusion inside the same bound. *This is the step to check most carefully.*
4. **Not claimed.** Σa_k ≍ K log K is not claimed. The remaining log log K comes from the harmonic sum over j ≤ (log K)^{2^{33}}, because only a crude fourth moment is available beyond that range. A sharp r-moment bound, Σ_k τ(k² − j)^r ≪ K(log K)^{2^r−1}·(L-factors) for r slightly above 1, would remove it via Rankin in r.
5. **Relation to Li's HQE.** Li's Hypothesis 8.10 asks for (AV)-type averages uniformly in the truncation M and for conductors up to K. We need it only for conductors ≤ polylog K, where truncation can be removed by Siegel–Walfisz. So we avoid HQE rather than prove it.

## Exploratory data (k ∈ (9·10⁴, 10⁵]; `code/annular/exitsets/p28_perj.c`; not pre-registered)
This compares the per-deficit activity P(τ(k² − j) ≥ j) with the generic tail P(τ(n) ≥ j) for n ∈ [9·10⁹, 9·10⁹ + 10⁷).
- The generic sum is 24.075, matching the parameter-free heuristic H0 = 24.077.
- **Square deficits** add **+4.40** above generic.
- **Non-square deficits** fall **−3.83** below generic.
- The net excess is +0.58, the P28 gap.

| j band | excess, squares | excess, non-squares | net |
|---|---|---|---|
| 1–4 | +0.04 | −0.02 | +0.03 |
| 5–16 | +0.74 | −0.54 | +0.20 |
| 17–64 | +1.78 | −1.69 | +0.09 |
| 65–256 | +1.51 | −1.36 | +0.15 |
| 257–2304 | +0.34 | −0.23 | +0.11 |

**Heuristic reading.** For square j = a², k² − a² = (k − a)(k + a) has a heavier τ-tail. For non-square j, the per-j distributions of τ(k² − j) are spread around the generic one, with means proportional to L(1, χ_j). Averaging tail probabilities over such a spread lowers them at these thresholds. The two effects nearly cancel, so the constant c in Σa_k ~ cK log K depends on a delicate balance. That is consistent with P28 failing.
