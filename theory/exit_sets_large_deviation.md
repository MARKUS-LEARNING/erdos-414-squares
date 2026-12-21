# Exit sets at the K log K scale: Σ_{k≤K} |E_k| ≥ K (log K)^{1−o(1)} (2026-12-21)

**Status: Proved (informal), candidate.** Not expert-reviewed.
- Builds on theory/exit_sets_grow.md (Lemmas A, B and C) and corrections/2026-12-21_exit-sets.md.
- New Lean in `lean/E414/SimpleDiv.lean`: `count_periodic`, `count_simple_div`, `count_pair_le`.

**Theorem 3.** As K → ∞, Σ_{k≤K} |E_k| ≥ K (log K)^{1−o(1)}, and therefore Σ_{k≤K} a_k ≥ K (log K)^{1−o(1)}.

Li (2606.17926, Remark 8.15) proposes K log K as the natural scale and proves K ≪ Σ a_k ≪ K (log K)³. Theorem 2 gave the exponent log 2 ≈ 0.693. Theorem 3 reaches exponent 1 − o(1). The improvement comes from a lower bound for large deviations of ω*.

## Idea in one line

Lemma B counts deficits j < 2^V whose k² − j has at least V simple primes. The best trade-off between 2^V and P(ω* ≥ V) is V ≈ 2μ, twice the mean. There
- 2^{2μ} = (log K)^{2 log 2}, and
- P(ω* ≥ 2μ) ≈ (log K)^{1 − 2 log 2}, the Poisson large-deviation rate,
- and the product is (log K)^{1}.

To make this rigorous we need a lower bound for P(ω* ≥ 2μ). We get it from an exponentially tilted measure. All of its moments are computed by elementary CRT counting.

## Setup

- L = log log K, z = K^{1/L³}, and j ≤ J₀ := (log K)^{3/2}.
- P_j = primes p ≤ z with p ∤ 2j. For p ∈ P_j, δ_p = ρ_j(p)(p − 1)/p².
- **`count_simple_div`** (Formalized): the number of x mod p² with p ∥ x² − j is exactly pρ_j(p) − ρ_j(p²) = ρ_j(p)(p − 1). The last equality uses Hensel's lemma, ρ_j(p²) = ρ_j(p).
- ω*(k) = #{p ∈ P_j : p ∥ k² − j}; μ_j = Σ_{p∈P_j} δ_p; M_j(y) = ∏_{p∈P_j} (1 + (y − 1)δ_p).
- For T ⊆ P_j, put Π(T) = ∏_{p∈T} p² and δ_T = ∏_{p∈T} δ_p.
  - **`count_periodic`** gives #{k ≤ K : every p ∈ T has p ∥ k² − j} = Kδ_T + θΠ(T), with |θ| ≤ 1.
  - The CRT product formula for the count of one period is the standard bijection. **`count_pair_le`** formalizes the "≤" direction, which is all the upper bounds use.
- Uniform size: (1 − ε)L ≤ μ_j ≤ (1 + ε)L for all j ≤ J₀ and K ≥ K₀(ε). This is the Siegel–Walfisz argument of exit_sets_grow.md (b), with the error from the correction file. Moduli 4j ≤ (log K)^{2} sit in the Siegel–Walfisz range for log y = (log K)^ε.
- Since δ_p ≤ 2/p, Σ δ_p² = O(1). Hence log M_j(y) = (y − 1)μ_j + O(1) for 1 ≤ y ≤ 3.

## Lemma T1: lower tilted moment, for 1 ≤ y ≤ 2

E_k[y^{ω*}] ≥ M_j(y) − o(1).

*Proof.*
- Expand y^{ω*} = Σ_{T ⊆ simple primes} (y − 1)^{|T|}. Drop every T with Π(T) > K^{1/2}.
- **Kept terms.** Their errors total ≤ Σ_{Π(T)≤K^{1/2}} Π(T)/K ≤ K^{−1/2}·#{T : Π(T) ≤ K^{1/2}} ≤ K^{−1/4}, using (y − 1)^{|T|} ≤ 1.
- **Dropped terms (Rankin, σ = 1/log z).** Σ_{Π(T)>K^{1/2}} (y−1)^{|T|}δ_T ≤ K^{−σ/2}∏_p (1 + δ_p p^{2σ}) ≤ exp(−L³/2 + e²(μ + O(1))) = o(1). ∎

## Lemma T2: upper tilted moment, for 1 ≤ y ≤ 3

E_k[y^{ω*}] ≤ M_j(y) + o(1), uniformly for j ≤ J₀.

*Proof.* Let s(k) be the product of the simple primes in P_j dividing k² − j. Split on G = {s ≤ K^{1/4}}.
- **On G.** Every T ⊆ simple primes has ∏_{p∈T} p ≤ K^{1/4}, so Π(T) ≤ K^{1/2}. Then E[y^{ω*}1_G] ≤ Σ_T (y−1)^{|T|}(δ_T + Π(T)/K).
  - The main part is ≤ M_j(y).
  - The error is ≤ K^{−1/2}·Σ_{∏p≤K^{1/4}} 2^{|T|} ≤ K^{−1/4+o(1)}.
- **Off G.** Here s > K^{1/4}, and all prime factors of s are ≤ z ≤ K^{1/8}. Multiplying them in one at a time, s has a squarefree z-smooth divisor e ∈ (K^{1/8}, K^{1/4}].
  - Root counting (F9 with M = 1, F7) and Rankin with σ = 2/log z give P(not G) ≤ Σ_{e>K^{1/8}} 2^{ω(e)}(1/e + 1/K) ≤ exp(−L³/4)·(log K)^{O(1)}.
  - Cauchy–Schwarz: E[y^{ω*}1_{not G}] ≤ (E 9^{ω*})^{1/2} P(not G)^{1/2}.
  - Since 9^{ω*} ≤ τ(k² − j)⁴, the D_proof_v2 §6.2 bound (F8, F9, F11; uniform in j up to j^{o(1)}) gives E 9^{ω*} ≤ (log K)^{C}.
  - So this part is (log K)^{C/2} exp(−L³/8) = o(1). ∎

## Lemma T3: concentration under the tilt

Fix y ∈ [1.5, 2], η ∈ (0, 1/4) and V± = (1 ± η)yμ_j. For K ≥ K₀(η), the k with V₋ ≤ ω* ≤ V₊ carry at least half of E[y^{ω*}].

*Proof.*
- **Lower tail.** Take y′ = y(1 − η). For ω* < V₋, y^{ω*} ≤ (y/y′)^{V₋}y′^{ω*}. So, by T2 at y′ and T1 at y,
  E[y^{ω*}1{ω*<V₋}]/E[y^{ω*}] ≤ (1 − η)^{−V₋}·M(y′)/M(y)·(1 + o(1)) = exp(yμ[−(1−η)log(1−η) − η] + O(1)) ≤ exp(−yη²μ/2 + O(1)) → 0.
- **Upper tail.** Take y″ = y(1 + η) ≤ 3. The same computation gives exp(yμ[−(1+η)log(1+η) + η] + O(1)) ≤ exp(−yη²μ/3 + O(1)) → 0.
- The bound in T1 is used at y ≤ 2, and T2 at y′, y″ ≤ 3. ∎

**Corollary.**
P(ω* ≥ V₋) ≥ y^{−V₊}·E[y^{ω*}1{V₋≤ω*≤V₊}] ≥ (1/3)·y^{−(1+η)yμ_j}·M_j(y) ≥ c·exp(μ_j[(y − 1) − (1 + η)y log y]).

## Proof of Theorem 3

1. Take y = 2. Put V = ⌊2(1 − η)(1 − ε)L⌋ ≤ min_j V₋ and J = 2^V − 1 ≤ (log K)^{1.39} ≤ J₀.
2. Discard k ≤ J (o(K) values). For the remaining k, Lemmas A and B give |E_k| ≥ #{j ≤ J : ω*_j(k) ≥ V}.
3. Each j ≤ J has P(ω*_j ≥ V) ≥ P(ω*_j ≥ V₋(j)) ≥ c·exp(−(2(1+η)log 2 − 1)μ_j). The coefficient of μ_j is negative, so use μ_j ≤ (1 + ε)L.
4. Hence
   E_k|E_k| ≥ (J/2)·c·exp(−(2(1+η)log 2 − 1)(1+ε)L) ≥ c′·exp(L[2(1−η)(1−ε)log 2 − (2(1+η)log 2 − 1)(1+ε)]) = (log K)^{1 − O(η+ε)}.
5. Let η, ε → 0 slowly. ∎

## Self-audit (where to look hardest)

1. **T2 off G** is the most delicate step. It uses a polylog fourth moment of τ(k² − j) that is uniform in j ≤ (log K)^{3/2}. The bound we cite (D_proof_v2 §6.2) carries d^{o(1)} = j^{o(1)} ✓. Its exponent C is huge (about 2^{33}), but exp(−L³/8) beats any fixed power of log K.
2. **The CRT product count** #{x mod Π(T) : all p ∈ T simple} = ∏ ρ(p)(p − 1). This is an equality by the CRT bijection; Lean has only "≤" (`count_pair_le`). The lower bound T1 needs "≥". Formalizing the bijection is a short next step. Until then this step is Proved (informal), and it is standard.
3. **Siegel–Walfisz** has ineffective constants, so K₀(ε) is ineffective. The theorem is asymptotic, so this is fine.
4. **Not claimed.** We do not claim Σ|E_k| ≍ K log K. The (log K)^{o(1)} loss comes from η, ε and the z = K^{1/L³} truncation. Li's upper bound is K(log K)³.

## Numerical check (Observed)

The tilted-moment identity E[y^{ω*}] = M(y) holds when Π(P_j) is small compared with K. Test: K = 2·10⁶, z = 60, j ∈ {2, 3, 5, 7, 11, 13}, y ∈ {1.5, 2, 3}. All 18 cases agree to 4 decimals; the largest gap is 7·10⁻⁴, at y = 3, j = 7. Script: `code/annular/exitsets/tilt_check.py`.

## Novelty

We did not find a lower bound of this strength in Li, in Mian–Siddique, or in trureturing#25602, which covers only the qualitative statement. The Sathe–Selberg-type tilt is classical. Applying it to exit sets through 2-adic distinctness is, as far as we found, not in the literature.
