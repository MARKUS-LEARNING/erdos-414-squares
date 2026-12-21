# The first moments of Li's exit sets are K (log K)^{1+o(1)}

*Self-contained note for expert review. Internal draft, 2026-12-21. Not for public posting.*
*Erdős Problem #414 itself is not addressed. This concerns one statistic in E. Li's framework (arXiv 2606.17926, §7–8).*

**Status labels.** **Formalized** = Lean 4 + Mathlib, no `sorry`, standard axioms, checked in CI. **Proved (informal)** = a written argument, not expert-checked. **Known** = cited.

## 0. Summary

For k ≥ 2, Li defines the exit set and the active-deficit count:
- E_k = {τ(k² − j) − j : 1 ≤ j ≤ 2k − 2, τ(k² − j) ≥ j};
- a_k = #{1 ≤ j ≤ 2k − 2 : τ(k² − j) ≥ j}.

So |E_k| ≤ a_k. Li proves K ≪ Σ_{k≤K} a_k ≪ K(log K)³ unconditionally (Prop 7.5, Thm 8.3), and ≪ K(log K)² under the unproved hypothesis HQE (Thm 8.14). He calls K log K the natural scale (Remark 8.15) and leaves the linear bound Σ|E_k| = O(K) open (Remark 8.25).

| | Statement | Status |
|---|---|---|
| Thm 1 | \|E_k\| → ∞ for almost all k; hence Σ\|E_k\| ≠ O(K) | Proved (informal). Qualitative outline first given in trureturing#25602 (2 Nov 2026) |
| Thm 3 | Σ_{k≤K} \|E_k\| ≥ K(log K)^{1−o(1)} | Proved (informal), candidate |
| Thm 4 | Σ_{k≤K} a_k ≪_δ K(log K)^{1+δ} for every δ > 0 | Proved (informal), candidate |
| Cor | Σ\|E_k\| = K(log K)^{1+o(1)} and Σa_k = K(log K)^{1+o(1)} | follows from Thms 3 and 4 |

(Theorem 2, exponent log 2, is superseded by Theorem 3 and omitted here; see theory/exit_sets_grow.md.)

**Inputs used.**
- Elementary counting, all of whose finite parts are Formalized.
- Li's Lemma 8.6 and Prop 8.9 (B = 1). Both are elementary.
- A fourth-moment bound for τ(k² − j), elementary (§4).
- Siegel–Walfisz (Known; ineffective constants).
- Dirichlet's L(1, χ) ≠ 0 (Known).

No Henriot or Nair–Tenenbaum input is needed.

## 1. Two arithmetic lemmas (Formalized)

**Lemma A** (`two_pow_dvd_card_divisors`, ExitSets.lean). If n ≠ 0 has V primes p with p ∥ n, then 2^V | τ(n).

**Lemma B** (`card_le_exitSet`, ExitSets.lean). Let S ⊆ [1, 2k − 2] with k² − j ≠ 0, j < 2^V and 2^V | τ(k² − j) for all j ∈ S. Then |S| ≤ |E_k|.
*Why:* each such j is active, since τ ≥ 2^V > j. Two overshoots τ_j − j = τ_{j′} − j′ force j ≡ j′ (mod 2^V), and |j − j′| < 2^V, so j = j′.

`exitSet` in Lean is Li's definition verbatim. The Lean `#eval` gives |E_100| = 7 and |E_315| = 11, matching independent C.

## 2. Local counting for simple primes (Formalized)

Fix j ≥ 1. Let ρ_j(m) = #{x mod m : x² ≡ j (mod m)}, and say p is *simple* at k if p ∥ k² − j.

- `count_simple_div`: #{x mod p² : p ∥ x² − j} = pρ_j(p) − ρ_j(p²). For p ∤ 2j this equals ρ_j(p)(p − 1), by Hensel.
- `count_simpleAll_eq`, `count_simpleAll_le` (PeriodCount.lean). For a finite set T of primes and e = ∏_{p∈T} p, the number of x mod e² at which every p ∈ T is simple is R_T = ∏_{p∈T} #{x mod p² : p simple}, and R_T ≤ 2^{|T|}e. The proof is a CRT product via `count_pair_eq` (CRTEq.lean), using ρ_j(p) ≤ 2 (`sqrt_count_le`).
- `count_window_le`, `count_simple_all_window` (Window.lean). In any window of K consecutive k, the number of k at which every p ∈ T is simple is at most (K/e² + 1)·R_T.

Hence, writing δ_p = ρ_j(p)(p − 1)/p² and δ_T = ∏_{p∈T} δ_p, for p ∤ 2j:

(2.1)  #{k ≤ K : all p ∈ T simple} = Kδ_T + θR_T,  with |θ| ≤ 1 and R_T ≤ min(e², 2^{ω(e)}e).

## 3. The lower bound (Theorems 1 and 3)

**Setup.**
- L = log log K, z = K^{1/L³}, and P_j = {p ≤ z : p ∤ 2j}.
- ω*_j(k) = #{p ∈ P_j : p simple at k}, μ_j = Σ_{p∈P_j} δ_p, and M_j(y) = ∏_{p∈P_j}(1 + (y − 1)δ_p).
- Since δ_p ≤ 2/p, log M_j(y) = (y − 1)μ_j + O(1) for 1 ≤ y ≤ 3.

**Size of μ_j.** μ_j = log log z + Σ_{p≤z} χ_j(p)/p + O(log log log(3j)), where χ_j = (j/·). The error term comes from the primes p | 2j.
- **(a) Fixed non-square j.** Σ_p χ_j(p)/p converges. (Known: L(1, χ) ≠ 0 gives Σ_{p≤x} χ(p) log p/p = O(1), Apostol §7; then use partial summation.) So μ_j = L + O_j(1).
- **(b) Uniformly for j ≤ (log K)^{3/2}.** Split at log y = (log K)^ε. Siegel–Walfisz (moduli ≤ 4j ≤ (log y)^{O(1/ε)}) and partial summation give |Σ_{y<p≤z} χ_j(p)/p| = O_ε(1). So (1 − ε)L − O(log log L) ≤ μ_j ≤ (1 + ε)L for square-free-part-non-trivial j. Square j only make μ_j larger.

### Theorem 1 (Proved (informal))
For each fixed J, #{k ≤ K : |E_k| < J} = o(K).

*Proof.*
1. Let V = ⌈log₂(J + 1)⌉.
2. Use (2.1) with |T| ≤ 2 and z = K^{1/10}. This gives Var(ω*_j) ≤ μ_j + o(1), so Chebyshev gives #{k : ω*_j(k) < V} = O(K/μ_j) = o(K) for each j ≤ J.
3. Remove these k and k ≤ J. For the rest, Lemma A gives 2^V | τ(k² − j) for every j ≤ J, and Lemma B with S = [1, J] gives |E_k| ≥ J. ∎

### Lemma T1 (lower tilted moment, 1 ≤ y ≤ 2)
E_{k≤K}[y^{ω*_j}] ≥ M_j(y) − o(1), uniformly for j ≤ (log K)^{3/2}.

*Proof.* Expand y^{ω*} = Σ_{T ⊆ simple} (y − 1)^{|T|} and keep only T with e(T)² ≤ K^{1/2}.
- **Kept terms.** By (2.1), each contributes (y − 1)^{|T|}(δ_T + O(e²/K)). Their total error is ≤ K^{−1/2}·#{T} ≤ K^{−1/4}.
- **Dropped terms.** Rankin's trick with σ = 1/log z gives Σ_{e²>K^{1/2}} (y − 1)^{|T|}δ_T ≤ K^{−σ/4}∏_p(1 + δ_p p^{2σ}) ≤ exp(−L³/4 + e²(μ + O(1))) = o(1). ∎

### Lemma T2 (upper tilted moment, 1 ≤ y ≤ 3)
E[y^{ω*_j}] ≤ M_j(y) + o(1), uniformly for j ≤ (log K)^{3/2}.

*Proof.* Let s(k) be the product of the simple primes in P_j at k, and let G = {s ≤ K^{1/4}}.
- **On G.** Every T has e² ≤ K^{1/2}. By (2.1), E[y^{ω*}1_G] ≤ Σ_T (y − 1)^{|T|}(δ_T + e²/K) ≤ M_j(y) + K^{−1/4+o(1)}.
- **Off G.** s has a squarefree z-smooth divisor e ∈ (K^{1/8}, K^{1/4}], since its prime factors are ≤ z. By (2.1) with R_T ≤ 2^{ω(e)}e:
  P(not G) ≤ Σ_{K^{1/8}<e≤K^{1/4}} 2^{ω(e)}(1/e + e/K)
     ≤ exp(−L³/4)(log K)^{O(1)} + K^{−3/4}Σ_{e≤K^{1/4}}τ(e)
     ≤ exp(−L³/4)(log K)^{O(1)} + K^{−1/2}(log K + 1).
  The first term is Rankin's trick with σ = 2/log z. *The endpoint term e/K is as corrected in corrections/2026-12-21_T2-endpoint.md; we thank Jordan for catching it.*
- **Cauchy–Schwarz.** E[y^{ω*}1_{not G}] ≤ (E 9^{ω*})^{1/2}P(not G)^{1/2}. By Lemma A, 9^{ω*} ≤ τ(k² − j)⁴, so §4 gives E 9^{ω*} ≤ (log K)^{C}j^{o(1)}. The product is o(1). ∎

### Lemma T3 (concentration under the tilt)
Fix y ∈ [1.5, 2], η ∈ (0, 1/4), and V± = (1 ± η)yμ_j. Then the k with V₋ ≤ ω* ≤ V₊ carry at least half of E[y^{ω*}].

*Proof.* Compare with y′ = y(1 ∓ η), using T1 at y and T2 at y′. Both tails are ≤ exp(−yη²μ_j/3 + O(1)) → 0. ∎

**Corollary.** P(ω*_j ≥ V₋) ≥ (1/3)y^{−V₊}M_j(y) ≥ c·exp(μ_j[(y − 1) − (1 + η)y log y]).

### Theorem 3 (Proved (informal), candidate)
Σ_{k≤K}|E_k| ≥ K(log K)^{1−o(1)}.

*Proof.*
1. Take y = 2, V = ⌊2(1 − η)(1 − ε)L⌋ and J = 2^V − 1 ≤ (log K)^{1.39}.
2. For k > J, Lemmas A and B give |E_k| ≥ #{j ≤ J : ω*_j(k) ≥ V}.
3. By the Corollary and μ_j ≤ (1 + ε)L, each j contributes probability ≥ c·exp(−(2(1 + η)log 2 − 1)(1 + ε)L).
4. Summing over j ≤ J: E|E_k| ≥ (log K)^{2(1−η)(1−ε)log 2 − (2(1+η)log 2 − 1)(1+ε)} = (log K)^{1−O(η+ε)}. ∎

## 4. The fourth moment (elementary)

**Lemma F.** Uniformly for 1 ≤ j ≤ 2K: Σ_{k≤K, k²>j} τ(k² − j)⁴ ≪ K(log K)^{2^{33}}j^{o(1)}.

*Proof.* This is D_proof_v2 §6.2 with the CRT modulus equal to 1.
1. By Landreau's inequality (Formalized as `landreau_weak`), τ(n)⁴ ≤ 64⁴ Σ_{e|n, e⁴≤n} τ(e)^{32}.
2. Count k with e | k² − j by ρ_j(e)(K/e + 1) (F9).
3. Use ρ_j(p^ν) ≤ 2 for p ∤ 2j (F7, F10) and τ(e)^{33} ≤ τ_{2^{33}}(e) (F11). This gives K(log K)^{2^{33}} times ∏_{p|2j} C(v_p(j) + 3)^{33} = j^{o(1)}.
4. The "+1" terms total ≪ K^{1/2+o(1)}.
5. Squares j are allowed: only ρ_j(p) ≤ 2 for p ∤ 2j is used. ∎

## 5. The upper bound (Theorem 4)

**Inputs.**
- **(L) Li, Lemma 8.6** (elementary). For non-square j and dyadic M: Σ_{M<k≤2M, k²>j} τ(k² − j) ≪ M log(2M)·D_C(j)·L_{2M}(1, χ_j). Here D_C(j) = ∏_{p|j}(1 + C/p) and L_M(1, χ) = ∏_{p≤M}(1 − χ(p)/p)^{−1}.
- **(P) Li, Prop 8.9, B = 1** (elementary additive-divisor bound). Σ_{M<k≤2M, k>a} τ(k² − a²) ≪ M(log 2M)²D_C(a).
- **(S)** L_M(1, χ_j) ≪_ε j^ε uniformly in M, for non-square j.
  *Proof.* Let q ≤ 4j be the conductor and A = 1/ε.
  - The primes p ≤ exp(q^{1/A}) contribute ≤ ε log q + O(1) to log L_M.
  - Beyond that, Siegel–Walfisz gives θ(t, χ) ≪_A t·exp(−c√log t). Partial summation then makes the tail O_A(1). ∎

**Theorem 4 (Proved (informal), candidate).** Σ_{k≤K} a_k ≪_δ K(log K)^{1+δ}.

*Proof.* Σ_k a_k ≤ Σ_{j≤2K} N_j, where N_j = #{k ≤ K : k² > j, τ(k² − j) ≥ j}. Put J₁ = (log K)^{2^{33}}.
1. **j > J₁.** Markov with Lemma F gives N_j ≤ j^{−4}Σ_k τ⁴. So Σ_{j>J₁} N_j ≪ K(log K)^{2^{33}}J₁^{−3+o(1)} = o(K).
2. **Non-square j ≤ J₁.** N_j ≤ j^{−1}Σ_k τ ≪_ε K log K·D_C(j)j^{ε−1}, by (L) summed over dyadic M and (S). Summing, Σ_j N_j ≪ K log K·J₁^{ε}log J₁.
3. **Square j = a² ≤ J₁.**
   - For a ≤ log K, use the trivial bound N_{a²} ≤ K: total K log K.
   - For a > log K, N_{a²} ≤ a^{−2}Σ_k τ ≪ K(log K)²D_C(a)/a², by (P): total ≪ K log K.
4. Take ε = δ/2^{34}. ∎

**Why this beats Li's bound.** Li replaces 1[τ ≥ j] by τ/j for *all* j ≤ 2K, which costs a harmonic factor log K. Here τ/j is used only for j ≤ (log K)^{O(1)}, so the harmonic factor is O(log log K). A fourth moment handles the rest.

## 6. Numerics (Observed; all pre-registered tests reported, including failures)

- **Exit sets.** Computed for k ≤ 2·10⁴, reproducing Mian–Siddique exactly; sympy check on 548 levels.
- **Tilted moments (P27, K ≤ 10⁷).** They match M_j(y) within 0.1% for z ≤ K^{1/2}, and within 3–5% for z = K.
- **P25.** The independence model fits the mean of ω*, but overstates its variance about 2×, because of the large cofactor. The threshold test failed at V = 5.
- **P28.** The mean of a_k near k = 10⁵ is 24.65. The parameter-free heuristic 2 ln k + 2γ gives 24.08 (FAIL). The excess grows roughly linearly in ln k up to 10⁶, so the leading constant in Σa_k ~ cK log K is **open**; it may be about 2.16, not 2.

## 7. Where an expert should look hardest
1. **Lemma F.** Its adaptation from D_proof_v2 §6.2, and the j^{o(1)} uniformity used for j up to 2K in Theorem 4, step 1.
2. **Lemma T2 off G.** The Rankin sum over z-smooth e, and Cauchy–Schwarz against Lemma F.
3. **(S) and §3(b).** The Siegel–Walfisz ranges, which are ineffective.
4. **Li's Lemma 8.6 and Prop 8.9.** These are cited from a 2026 preprint. Their proofs are short and elementary, and we re-read them (divisor pairing, root counting, the additive divisor bound (8.2)).

## 8. Lean map (lean/E414/, all in CI)

| File | Theorems | Used in |
|---|---|---|
| ExitSets.lean | `exitSet`, `card_le_exitSet`, `two_pow_dvd_card_divisors` | Lemmas A, B |
| SimpleDiv.lean | `count_periodic`, `count_simple_div`, `count_pair_le` | §2 |
| CRTEq.lean | `count_pair_eq` | §2 |
| PeriodCount.lean | `count_simpleAll_eq`, `count_simpleAll_le` | (2.1), R_T bound |
| Window.lean | `count_window_le`, `count_simple_all_window` | (2.1), incomplete periods |
| Landreau.lean, Counting.lean, DivisorPower.lean, RootCount.lean | `landreau_weak`, root counts, τ^r ≤ τ_{2^r} | Lemma F |

## 9. Novelty (what we searched)
We searched Li 2606.17926 (v1), Mian–Siddique 2609.22298, the erdosproblems.com page and forum, erdosproblemaday.com report 414, GitHub issues (trureturing#25602, solved-conjectures#1206), and general web search.
- **Found:** the qualitative Theorem 1 was outlined in trureturing#25602 (credited).
- **Not found:** Theorems 3 and 4, or the order K(log K)^{1+o(1)}.

That means only "we did not find it". No expert has reviewed any of this.

## Sources
Li, *Square-Annular Dynamics and Coalescence Frontiers for n+τ(n)*, arXiv 2606.17926. Mian–Siddique, arXiv 2609.22298. Apostol, *Introduction to Analytic Number Theory*, §7. Landreau (1989) for the divisor inequality (our weak form is Formalized). Davenport, *Multiplicative Number Theory*, Ch. 22 (Siegel–Walfisz).
