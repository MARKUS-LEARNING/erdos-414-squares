# Exit sets of the n + τ(n) map grow like K log K / log log K

*Internal note for expert review. Repository-private. Status: **Proved (informal), candidate**, not reviewed outside the project. Written 2026-12-26. It consolidates `exit_sets_note.md` (frozen), `exit_sets_kubilius.md` (Theorem 3″ addendum and audits) and `active_deficits_loglog.md` (Theorem 4′).*

## 1. Setting (Li, arXiv 2606.17926)
Let τ be the number of divisors and h(n) = n + τ(n). For k ≥ 2 and a *deficit* j ∈ [1, 2k − 2], call j **active** if τ(k² − j) ≥ j. Li's **exit set** is

  E_k = {τ(k² − j) − j : j active} (the overshoots past k²), and a_k = #active j.

Li proves Σ_{k≤K}a_k ≥ 3K and Σ|E_k| ≥ 9K/4 (Prop 7.5), and K ≪ Σa_k ≪ K(log K)³. In Remark 8.25 he asks whether Σ|E_k| = O(K).

## 2. Results
| | statement | status |
|---|---|---|
| Thm 3″ | Σ_{k≤K}\|E_k\| ≫ K log K / log log K | Proved (informal), candidate |
| Thm 5 | Σ_{k≤K}a_k ≫ K log K / log log K | Proved (informal), candidate |
| Thm 4′ | Σ_{k≤K}a_k ≪ K log K · log log K | Proved (informal), candidate |
| Cor | K log K/log log K ≪ Σ\|E_k\| ≤ Σa_k ≪ K log K·log log K | from the three |

This answers Remark 8.25 in the negative, with a superlinear rate. An earlier qualitative refutation idea appears in GitHub `the-omega-institute/trureturing` issue 25602 (an outline, credited).

## 3. The proof of Theorem 3″ in five ingredients
Let L = log log K, z = K^{1/(C₁L)} with C₁ = 4·2^{33} + 200, and ℓ = log log z.

For j ≥ 1 let X_j(k) = #{odd p ≤ z, p ∤ j : p ∥ k² − j}, with k uniform on [1, K]. The model S_j is a sum of independent Bernoulli(δ_p), with δ_p = (1 + (j/p))(p − 1)/p², and M_j(w) = E w^{S_j}.

1. **2-adic certificates (Formalized, `ExitSets.lean`).**
   - Lemma A: V simple primes of n force 2^V | τ(n).
   - Lemma B: deficits j < 2^V in one block whose τ(k² − j) are divisible by 2^V have distinct overshoots.
   - Collision counting: |E_k| ≥ |S| − #{j ∈ S : j mod 2^{V′} ∈ S for some V′ < V(j)} (Formalized, `CollisionCount.lean`).
2. **Cross-block collisions (Formalized, `BlockCollision.lean`).** Lemma C: if j ∈ [2^{V−1}, 2^V), j′ ∈ [2^{V′−1}, 2^{V′}) with V′ < V, both certified, and the overshoots are equal, then j′ = j mod 2^{V′}.
3. **Complex-tilt comparison (Lemma L).** |E_k w^{X_j} − M_j(w)| ≪ (log K)^{−10} uniformly for |w| = 2 and j ≤ (log K)². Cauchy's formula then gives point probabilities to within 2^{−V}(log K)^{−10}. Inputs:
   - the local counting (2.1) (Formalized: `PeriodCount`, `Window`);
   - Rankin's trick;
   - the fourth moment E τ(k² − j)⁴ ≪ (log K)^{2^{33}}j^{o(1)} (Lemma F, `exit_sets_note.md` §4, elementary via a Landreau-type inequality Formalized in `Landreau.lean`).
4. **Model local limit (Lemma M).** The 2-tilted model is Poisson-binomial, hence log-concave. Darroch's mode theorem and Berry–Esseen give mass ≥ c/σ at every point within 2σ of the mean.
5. **Good shifts (Lemma Λ).** A positive proportion of j ∈ [N, 2N) have |Σ_{p≤z}(j/p)/p| = O(1). The proof uses moments of L̃_j = Σ_{n odd}(j/n)/n, Pólya–Vinogradov, Paley–Zygmund, and Siegel–Walfisz for the tail; this step is ineffective.

**Assembly.**
- Let S(k) = {non-square j in blocks V ∈ I = [2ℓ − √ℓ, 2ℓ + √ℓ] with X_j(k) ≥ V}. By ingredients 3–5, E|S| ≫ log z.
- By ingredients 1–2, |E_k| ≥ |S| − P(k), where P(k) counts the pairs (j, j mod 2^{V′}) in S.
- A joint moment E 2^{X_j + X_{j′}} ≪ M_jM_{j′}∏_{p | j−j′}(1 + 2/p) gives E P(k) ≪ (log z)^{2−2log2+o(1)} = (log z)^{0.614+o(1)}. Its off-G part needs only the fourth moment, by AM–GM.
- So E|E_k| ≫ log z ≍ log K/log log K. ∎

The full proof is in `exit_sets_kubilius.md`; Theorem 4′ is in `active_deficits_loglog.md`.

## 4. Checks
- **Lean 4 + Mathlib**, no sorry, standard axioms: Lemmas A, B and C, the local counting (2.1), the Landreau-type inequality, and the CRT counting lemmas (`lean/E414/`, CI-checked).
- **Numerics (Observed).**
  - Lemma C was checked by two programs, sympy and a C sieve with full factorization: 2,445 equal-overshoot pairs at k up to 10⁷, 0 violations.
  - Collision share 5.3%, 4.9%, 4.4% at k ≈ 1.5·10⁴, 10⁶, 10⁷, slowly falling as predicted.
  - Pre-registered P35: Σ|E_k|/Σa_k = 0.836 on (9·10⁴, 9.2·10⁴], inside the frozen band.

## 5. Where to look hardest
1. **Lemma L, step 3**, the off-G part. Cauchy–Schwarz with E 16^{X} ≤ E τ⁴, uniformly in j ≤ (log K)². The constant C₁ is chosen so that the exponent is < −10.
2. **Lemma F**, the fourth moment of τ(k² − j) uniformly in j, elementary but long (`exit_sets_note.md` §4). Gorodetsky (arXiv 2608.14190) may give a cleaner route, unchecked.
3. **The joint moment.** A common prime of T and T′ must divide j − j′, with density ≤ 2/p, and the pair period count is ≤ 2^{|T∪T′|}lcm(e, e′).
4. **Lemma Λ**, the ineffective Siegel–Walfisz step, and the character mod 8j for even j.
5. **Theorem 4′'s averaged bound (AV)**, Σ_{j≤Y}D_C(j)L(1, χ_j) ≪ Y, step 5 (audited in `audit_2026-12-21_AV_step5.md`, three small repairs).

## 6. What is not claimed
- Σa_k ≍ K log K is not claimed: a (log log K)² gap remains.
- Conjecture E (Σ|E_k| ≍ Σa_k, observed ratio ≈ 0.84) is open. The obstruction is the large primes of k² − j.
- None of this proves #414.

## 7. Novelty
We did not find a superlinear lower bound for Σ|E_k| or Σa_k in:
- Li 2606.17926, Mian–Siddique 2609.22298 or trureturing 25602;
- web searches, last on 2026-12-25.

The comparison method is classical (Kubilius; for polynomial values, Gorodetsky 2608.14190).

## 8. Questions for the reviewer
1. Is Lemma F (uniform fourth moment of τ at k² − j) standard, and in which form? Citing it would shorten the proof a lot.
2. Does Gorodetsky's TV bound apply with constants uniform in j ≤ (log K)²? If so, z = K^{c log L/L} and both bounds improve by log log log K.
3. Is K log K the expected true order of Σ|E_k|, and is there a known route past the large-prime obstruction?
