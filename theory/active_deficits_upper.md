# Active deficits at the K log K scale: Σ_{k≤K} a_k ≪_δ K (log K)^{1+δ} (2026-12-21)

**Status: Proved (informal), candidate.** Not expert-reviewed. With Theorem 3 (theory/exit_sets_large_deviation.md), it pins down the order of both of Li's first moments up to (log K)^{o(1)}.

## Statement
Li (arXiv 2606.17926) defines a_k = #{1 ≤ j ≤ 2k − 2 : τ(k² − j) ≥ j}, so that |E_k| ≤ a_k.

**Theorem 4.** For every δ > 0, Σ_{k≤K} a_k ≪_δ K (log K)^{1+δ}.

**Corollary.** Σ_{k≤K} |E_k| = K (log K)^{1+o(1)} and Σ_{k≤K} a_k = K (log K)^{1+o(1)}. The lower bounds come from Theorem 3, using |E_k| ≤ a_k.

**What Li proved.**
- Unconditionally, Σ a_k ≪ K (log K)³ (Thm 8.3).
- Assuming HST + HQE, Σ a_k ≪ K (log K)² (Thm 8.14).
- Remark 8.15 calls K log K the natural scale.
- Li writes that replacing the indicator by τ/j "introduces a harmonic logarithm which current upper-bound technology does not cancel".

The idea below cancels that logarithm with a short argument. The replacement 1[τ ≥ j] ≤ τ/j is used only for polylogarithmic j. For larger j we use a high moment: 1[τ ≥ j] ≤ (τ/j)⁴. The harmonic sum then has length log log K instead of log K.

## Inputs (all elementary except (S))
- **(L) Li, Lemma 8.6** (elementary: divisor pairing plus root counting). Uniformly for non-square j and dyadic M,
  Σ_{M<k≤2M, k²>j} τ(k² − j) ≪ M log(2M)·D_C(j)·L_{2M}(1, χ_j).
  Here D_C(j) = ∏_{p|j}(1 + C/p) and L_M(1, χ) = ∏_{p≤M}(1 − χ(p)/p)^{−1}.
- **(P) Li, Prop. 8.9, B = 1 form** (elementary additive-divisor bound (8.2)). Σ_{M<k≤2M, k>a} τ(k² − a²) ≪ M (log 2M)²·D_C(a).
- **(F) Fourth moment.** This is D_proof_v2 §6.2 with M = 1 and no CRT primes (F8, F9, F10, F11; F8 is Landreau's bound, Formalized as `landreau_weak`). Uniformly for 1 ≤ j ≤ 2K, square or not,
  Σ_{k≤K} τ(k² − j)⁴ ≪ K (log K)^{2^{33}}·j^{o(1)}.
  *Why squares are included:* the only arithmetic input is ρ_j(p^ν) ≤ 2 for p ∤ 2j (F7, F10), which holds for every j.
- **(S) Siegel–Walfisz.** It gives L_M(1, χ_j) ≪_ε j^ε uniformly in M ≥ 2, for non-square j.
  - *Proof.* Let q ≤ 4j be the conductor and fix A = 1/ε. log L_M = Σ_{p≤M} χ(p)/p + O(1).
  - For p ≤ t₀ = exp(q^{1/A}), bound the sum trivially by log log t₀ + O(1) = ε log q + O(1).
  - For p > t₀, SW applies (q ≤ (log t)^A), so θ(t, χ) ≪_A t·exp(−c√log t). Partial summation then gives Σ_{t₀<p≤M} χ(p)/p = O_A(1).
  - Hence L_M ≪_ε q^ε ≪ j^ε. The constant is ineffective, which is harmless for an asymptotic statement. ∎

## Proof
Put J₁ = (log K)^{2^{33}}. Then

Σ_{k≤K} a_k ≤ Σ_{1≤j≤2K} N_j,  where N_j = #{k ≤ K : k² > j, τ(k² − j) ≥ j}.

1. **Large j (j > J₁, square or not).** By Markov's inequality with the fourth moment (F),
   N_j ≤ j^{−4}·Σ_k τ(k² − j)⁴ ≪ K (log K)^{2^{33}}·j^{−4+o(1)}.
   So Σ_{j>J₁} N_j ≪ K (log K)^{2^{33}}·J₁^{−3+o(1)} = o(K).
2. **Small non-square j (j ≤ J₁).** By N_j ≤ j^{−1}Σ_k τ(k² − j), Lemma (L) summed over dyadic M ≤ K, and (S),
   N_j ≪_ε K log K·D_C(j)·j^{ε−1}.
   Using Σ_{j≤J} D_C(j)/j ≪ log J,
   Σ_{j≤J₁} N_j ≪_ε K log K·J₁^{ε}·log J₁ = K (log K)^{1 + 2^{33}ε}·O(log log K).
3. **Small square j = a² (a ≤ √J₁).**
   - For a ≤ log K, use the trivial bound N_{a²} ≤ K. These contribute ≤ K log K.
   - For log K < a ≤ √J₁, use (P) summed over dyadic M: N_{a²} ≤ a^{−2}Σ_k τ(k² − a²) ≪ K (log K)²·D_C(a)/a². These contribute ≪ K (log K)²/log K = K log K.
4. Choose ε = δ/2^{34}. Then all parts total ≪_δ K (log K)^{1+δ}. ∎

## Self-audit (where to look hardest)
1. **(F) in this form.** D_proof_v2 §6.2 is written for N = x₀ + Mt in a long interval, with a CRT modulus M. Here M = 1 and N = k² − j, k ≤ K. The error term there is ρ_j(e)/T. Here it is ρ_j(e)·1 per residue class, summed over e ≤ 2K^{1/2}: ≪ K^{1/2+o(1)} = o(K). **Check:** the j^{o(1)} factor comes from the e₁-part ∏_{p|2j}C(v_p(j)+3)^{33} = j^{o(1)}. ✓
2. **(L) range.** Lemma 8.6 needs k² > j inside the dyadic block. We only count such k. ✓ Its constant C is absolute. ✓
3. **(S).** This is the only non-elementary input, and it is a textbook theorem. It needs χ_j non-principal, that is, j not a square. ✓
4. **Not claimed.** We do not claim Σ a_k ≍ K log K, and we do not claim Σ a_k ≪ K log K (log log K)^{O(1)}. That would need L_M(1, χ_j) ≪ (log j)^{O(1)} uniformly in M, which we did not verify.
5. **Why Li did not get this.** Li applies τ/j over the whole range j ≤ 2K. His Theorem 8.24 interpolates fixed moments of |E_k|, which is a different quantity. Using a high moment of τ only for the threshold events with large j appears to be the missing step. *We did not find it in Li, in Mian–Siddique, or in trureturing#25602.*

## Numerics (Observed, k ≤ 2·10⁴; exploratory, not pre-registered)
Σ a_k/(K ln K) = 1.80, 1.86, 1.90 and 1.93 at K = 10², 10³, 5·10³ and 2·10⁴ (data/annular/exitsets_k20000.txt).

**Heuristic.** If τ(k² − j) behaves like τ of a random integer near k², independently of j, then E a_k ≈ E τ = log k² + 2γ. That gives Σ a_k ≈ 2K log K + (2γ − 2)K:
- at K = 5000 the prediction is 80,944 against 81,040 observed (+0.1%);
- at K = 2·10⁴ it is 379,228 against 382,642 (+0.9%).

The positive drift fits a lower-order term from square deficits, of size about K(log K)^{2√2−2} (heuristic: E√τ for a product of two numbers). A pre-registered test at larger K is the next step.
