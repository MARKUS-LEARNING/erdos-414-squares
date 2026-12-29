---
name: sigma_a_constant
description: Leading constant of Σa_k (Li's active deficits); square-shift term; why data show 2.16
---
# The constant in Σ a_k, and why the data look like 2.16 (2026-12-28)

Notation (Li, arXiv 2606.17926): a_k = #{1 ≤ j ≤ 2k−2 : τ(k² − j) ≥ j}. Hyp6666 (claimed, unrefereed,
audited by us) proves Σ_{k≤K} a_k ≍ K log K. The constant is not stated anywhere we found
(literature log 2026-12-27/28 in `docs/LITERATURE_PROTOCOL.md`). Our data gave a slope ≈ 2.16 per unit
ln k (P28, P43).

## 1. What a_k counts (Proved, elementary)
For a non-square n write m(n) for the next square above n. Then
  Σ_{k≤K} a_k = #{ n < K² non-square : n + τ(n) ≥ m(n) },
the number of steps n → h(n) that reach or jump over a square. *Proof.* n = k² − j with 1 ≤ j ≤ 2k−2
runs over the non-squares in ((k−1)², k²) exactly once, and the condition is τ(n) ≥ j = m(n) − n. ∎

A "random" n at height x jumps over the next square with chance about τ(n)/(2√x), which suggests
mean a_k ≈ mean τ near k² = 2 ln k + 2γ. So the natural guess is **C = 2**.

## 2. Split by the shape of j
a_k = S_k + N_k, where S_k counts square shifts j = c² and N_k the rest. For j = c² the number factors:
k² − c² = (k − c)(k + c), so its τ is about τ(k−c)·τ(k+c), a product of two independent-looking
divisor counts. That is much larger than a generic τ, and these shifts are active far more often.

**Proposition S (Proved (informal); one Known input).** Uniformly for large X,
  Σ_{X<k≤2X} S_k ≪ X (log X)^{2√2−2} log log X,   2√2 − 2 = 0.8284…
In particular Σ_{k≤K} S_k = o(K log K).

*Proof.* Put T_c = τ(k² − c²) ≤ τ(k−c)τ(k+c). For any α > 1/2, 1{T_c ≥ c²} ≤ (T_c/c²)^α, so
  Σ_k S_k ≤ Σ_{c ≤ 2√X} c^{−2α} Σ_{X<k≤2X} τ(k−c)^α τ(k+c)^α.
The inner sum is a Nair–Tenenbaum sum for the two linear forms k ∓ c with F(u,v) = τ(u)^α τ(v)^α.
Henriot's version uniform in the discriminant (K. Henriot, Math. Proc. Camb. Phil. Soc. 152 (2012)
405–424, arXiv 1102.1643, Thm 3: irreducible, pairwise coprime Qᵢ, multiplicative F; the resultant of k − c and k + c is 2c) gives ≪ Δ(c) X (log X)^{2(2^α − 1)}, with
Δ(c) = ∏_{p | 2c}(1 + O(1/p)), uniformly for c ≤ 2√X. Since Σ_c Δ(c) c^{−2α} ≪ 1/(2α − 1), the total is
≪ X (log X)^{2(2^α−1)}/(2α − 1). Take α = 1/2 + 1/log log X: then
(log X)^{2(2^α−1)} = (log X)^{2√2−2}·exp(2√2(2^{1/loglog X} − 1) log log X) ≪ (log X)^{2√2−2}. ∎

The exponent is the right one heuristically: the count of active c is about E⌊√T⌋, and
E√(τ(a)τ(b)) ≈ (E√τ)² ≈ A²(log X)^{2(√2−1)} by Selberg–Delange, where
A = Γ(√2)^{−1} ∏_p (1 − 1/p)^{√2} Σ_{e≥0} √(e+1) p^{−e} = 1.1478 (computed, primes < 2·10⁶).
A matching lower bound would need joint lower bounds for τ(k−c) and τ(k+c); it is **Conjectured**.

## 3. The non-square shifts: depletion (Heuristic)
If τ(k² − j) had the generic law for every j, then Σ_j P(τ ≥ j) = Eτ = 2 ln k + 2γ exactly ("generic").
Average over *all* j of the local laws of k² − j is the generic law (s² − j with s and j uniform mod pᵉ
is uniform). So if square shifts carry a surplus, the non-square shifts must, on average over small
primes, carry a matching deficit. The P30 model (exact local law at p ≤ √k, squares as two factors; no
constants fitted to a_k) shows both:

| k | generic | model total | square surplus σ | non-square depletion δ | θ = δ/σ | excess σ − δ |
|---|---|---|---|---|---|---|
| 9·10⁴ | 23.969 | 24.542 | 4.334 | 3.761 | 0.868 | 0.573 |
| 9.9·10⁵ | 28.765 | 29.771 | 5.409 | 4.404 | 0.814 | 1.006 |
| 8·10⁶ | 32.944 | 34.366 | 6.325 | 4.903 | 0.775 | 1.422 |
| 3·10⁷ | 35.591 | 37.348 | 6.898 | 5.141 | 0.745 | 1.757 |
| 3·10⁸ | 40.193 | 42.461 | 7.870 | 5.603 | 0.712 | 2.268 |

The cancellation is exact only at primes small enough for the shifts j ≤ (typical τ) to cover their
residues evenly; at larger primes it fails. So θ falls slowly as k grows. The excess σ − δ therefore
grows *faster* than σ at these heights, and this is what makes the slope look like 2.16–2.2.

**Conjecture C2.** Σ_{k≤K} a_k = 2K log K + o(K log K).
Under the model it follows from Proposition S, because 0 ≤ δ ≤ σ, so the excess is at most σ = o(log k).
A proof needs (i) Proposition S (done, modulo Henriot) and (ii) Σ N_k ≤ (2 + o(1))K log K, which is a
statement about the distribution of τ on numbers just below squares, averaged over the shift. (ii) is
open; we see no route yet.

## 4. Tests (P51, pre-registered, all PASS)
`predictions/PREREG_2026-12-28_p51_sigma_a_constant.md`, result in `predictions/RESULT_2026-12-28_p51.md`.
- The square part S, measured from k = 10⁸ to 10¹⁴, grows like (log k)^{0.825} (predicted 0.70–0.95,
  central 0.82). Exponent 1, which a true constant 2.16 coming from squares would need, is rejected.
- S/M (measured vs independence model) is 0.771–0.773 at every scale from 10⁵ to 10¹⁴.
- Full a_k at k ≈ 3·10⁸ matches the model to 0.04 (squares to 0.01).

## What would change our mind
A sharp lower-bound construction showing Σ N_k ≥ (2 + c)K log K, or data where S/M drifts or the
exponent of S climbs toward 1 at k beyond 10¹⁴.
