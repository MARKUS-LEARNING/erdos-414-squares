# Arbitrarily long runs of feederless squares, and unbounded collapse depth

Status: **Proved (informal).** It is unconditional except for one input, a specialisation of a published theorem (Henriot 2012, Thm 5), whose routine derivation is sketched in §5 and has not been written out in full.
**No outside expert has checked this. Do not call it a theorem in public until someone has.**
Date: 2026-12-20.

Credit. The three-regime strategy (CRT on smooth offsets, valuation argument for rough offsets, moment bound for large offsets) was proposed in a review that Jordan relayed on 2026-12-20. Lemma 2 (killing a bounded offset with a prime power) came from an earlier relayed review. This file audits that plan, fixes three gaps (§6), fixes the parameters, and connects the result to the Lean bridge.

## 1. Statement

Write h(n) = n + τ(n), where τ is the number of divisors. A *feeder* of j² is an n ≥ 1 with h(n) = j²; equivalently n = j² − d with τ(j² − d) = d. A square with no feeder is *feederless*.

**Theorem B2.** For every m ≥ 1 there are infinitely many J such that J², (J+1)², …, (J+m−1)² are all feederless.
In fact, for large X, at least exp(−(log X)^{1/2+o(1)})·X integers J ∈ [X, 2X] have this property.

**Corollary D.** limsup_{k→∞} d(k) = ∞, where d(k) is Li's collapse depth.
Proof: apply Theorem B2 with m, take k = J, then use `frontier_two_le` (lean/E414/AnnularDynamics.lean, **Formalized**). It gives |W_{k,s}| ≥ 2 for all s < m, so d(k) ≥ m.

**Corollary B1.** Infinitely many squares are feederless.

## 2. Three elementary facts

- **F1 (odd offsets are impossible).** Suppose d is odd and τ(j² − d) = d. Then j² − d = u² is a square, so d = (j−u)(j+u) ≥ 2u + 1. But τ(u²) ≤ 2u − 1, since divisors below u pair with divisors above u. Contradiction. (Proved; holds for all j ≥ 1.)
- **F2 (prime factors of τ force high prime powers).** If p is a prime dividing τ(n) = ∏(a_r + 1), then some prime r has a_r ≡ −1 (mod p), so r^{p−1} | n.
- **F3 (killing one offset; Lemma 2).** Let d be even, let ℓ be the least prime not dividing d, and set e = ℓ − 1. Let q be an odd prime with q ∤ d and d a quadratic residue mod q. Hensel's lemma gives x with x² ≡ d + q^e (mod q^{e+1}). If y ≡ x (mod q^{e+1}), then v_q(y² − d) = e. So ℓ divides τ(y² − d), and since ℓ ∤ d, τ(y² − d) ≠ d.

## 3. Parameters

Fix m. Let X → ∞ and write L = log log X. Let C₀ be the exponent from §5. Set:
- A = C₀ + 2
- D₁ = (log X)^A
- y = 4A·log₂ log X
- Q = exp((log X)^{1/2})

Let S be the set of even, y-smooth d ≤ D₁. By Rankin's trick (Known), |S| ≤ Ψ(D₁, y) = D₁^{o(1)} = (log X)^{o(1)}.
For each pair (i, d) ∈ [0, m) × S, pick a distinct prime q_{i,d} ∈ [Q, 2Q] with (d/q) = 1. That is a condition mod 4d, with 4d ≤ (log Q)^{2A+1}. Siegel–Walfisz gives ≫ Q/log Q such primes, which is far more than the K = m|S| we need.
Combine the congruences J + i ≡ x_{i,d} (mod q^{ℓ(d)}) with the CRT to get J ≡ J₀ (mod M), where M = ∏ q^{ℓ(d)}.
Since ℓ(d) ≤ 2 log D₁, we get log M ≤ K·2A L·log(2Q) = (log X)^{1/2+o(1)}. Put T = X/M = X^{1−o(1)}.
Candidates: J = J₀ + Mt with t ∈ (T, 2T]. Write f_{i,d}(t) = (J₀ + i + Mt)² − d.

## 4. Counting the surviving feeders

Let B(t) be the number of pairs (i, d) with τ(f_{i,d}(t)) = d. We show (1/T)·Σ_t B(t) → 0, so some t has B(t) = 0.
Feeders need d ≤ max_{n ≤ 5X²} τ(n) = X^{o(1)}, and d even by F1. There are three regimes.

**(R1) d ∈ S.** Killed for every t by F3. Contribution 0.

**(R2) d ≤ D₁, d even and not y-smooth.** Some prime p > y divides d. By F2, some prime r has r^b | f with b = p − 1 ≥ y.
- If r is not a CRT prime: t ↦ J₀ + i + Mt is a bijection mod r^b. Let a = v_r(d) ≤ log₂ D₁ < b. Then x² ≡ d (mod r^b) has at most 4r^{a/2} roots. (This square-root loss when r | d is fix 1 in §6.) So #{t} ≤ 4r^{a/2}(T r^{−b} + 1).
  Summing over r ≥ 2: the density is ≤ 8·2^{a/2 − y} ≤ 8(log X)^{−3.5A}.
  The "+1" terms only involve r ≤ (5X²)^{1/y} = X^{o(1)}, so they contribute X^{o(1)}/T.
- If r = q is a CRT prime: J + i is fixed mod q^{ℓ} and uniform above that, and q ∤ d. The density is ≤ 4q^{−(y−ℓ)}, which is negligible.
- Total over ≤ D₁ values of d and m values of i: ≪ m(log X)^{A − 3.5A} → 0.

**(R3) d > D₁.** By Markov, P_t(τ(f) = d) ≤ E_t[τ(f)²]/d².
- Let g be the content of f (as a polynomial in t). Since τ is submultiplicative, τ(f) ≤ τ(g)·τ(f/g). This is fix 2 in §6.
- *Decoupling* (Proved): suppose D₁ < d < Q^{1/3} and q = q_{i',d'} divides (J₀ + i)² − d. Put k = i − i'. Then 4k²d' ≡ (d − d' − k²)² (mod q). Both sides are integers below q in absolute value, so they are equal. That forces d = (√d' ± k)², which means d ≤ (√D₁ + m)² and d is a perfect square.
  So g = 1 except for O(m²|S|) square values of d, where τ(g) ≤ (4AL)^{O(m²)}.
- For d ≥ Q^{1/3}: τ(g)² ≤ τ(M²)² = exp((log X)^{o(1)}) ≤ d^{1/2}.
- With the moment input from §5: Σ_{d>D₁} (log X)^{C₀} τ(d)^{C₁} max(1, τ(g_d)²)/d² ≪ (log X)^{C₀}·D₁^{−1+o(1)} → 0.

So (1/T)·Σ_t B(t) → 0. ∎ (given §5)

## 5. The one analytic input (needs audit)

**Input U.** For a primitive quadratic P(t) = (c + Mt)² − d (with the content removed), T ≥ ‖P‖^{1/3}, and d ≤ X^{o(1)}:
(1/T)·Σ_{T<t≤2T} τ(|P(t)|)² ≪ (log X)^{C₀} τ(d)^{C₁}, with absolute implied constants.

Where it comes from: Henriot, "Nair–Tenenbaum bounds uniform with respect to the discriminant", Math. Proc. Camb. Phil. Soc. 152 (2012), arXiv:1102.1643, Theorem 5 and Corollary 1.
- That theorem needs only that P is primitive. It allows reducible P, which covers square d. It holds for x > c₀‖P‖^δ, and its constants depend only on the degree, α, δ, A, B. τ² is in its class M(A, B, ε).
- The resulting bound is y·∏_{p≤x}(1 − ρ(p)/p)·Σ_{n≤x} τ(n)²ρ(n)/n·Δ_{D*}, with 1 ≤ Δ_{D*} ≤ ∏_{p|D*}(1 + C/p).
- For p ∤ 2dM we have ρ(p) ≤ 2. For p | M we have ρ(p) = 0 after removing the content. For p | d, the local factor is a convergent series bounded by an absolute constant, which gives τ(d)^{C₁}.
- For p ∤ 2dM, ρ(p) = 1 + (d/p), with (d/p) the Kronecker symbol. So the product of the two Euler factors is ≍ (log x)^3·L(1, χ_d)^3·(local factors at p | 2d). The bound L(1, χ_d) ≪ log(4d) ≤ log X (Known) then gives (log X)^6·(log log X)^{O(1)}·τ(d)^{C₁}. So C₀ = 7 is safe.
- Range check: with c = J₀ + i < M + m, every coefficient of P is ≤ 4M² = X^{o(1)}. So x = T = X^{1−o(1)} comfortably exceeds c₀‖P‖^δ for any fixed δ.
- **This specialisation is the step to audit line by line.**

## 6. What the audit changed relative to the proposed plan

1. In R2, when r | d, the root count of x² ≡ d (mod r^b) is up to 4r^{a/2}, not 2. This changes the exponent. It is absorbed by choosing y = 4A·log₂ log X.
2. In R3, the content of f must be split off with τ(ab) ≤ τ(a)τ(b) before applying Henriot, which requires a primitive polynomial.
3. The offset range is finite, d ≤ X^{o(1)} (the maximal order of τ). So Input U is needed only for d ≤ X^{o(1)}.

## 7. Evidence that the mechanism is real (Observed)

- 38,964 feeders with j ∈ [5·10⁵, 5.4·10⁵] (code/feeders/feed3d.c): P⁺(d) ≤ 5 for 99.77% of them, P⁺(d) ≤ 3 for 87.2%, and only 3 have P⁺(d) ≥ 11.
- 93.0% have d ≤ 100, and the maximum is 2304. This matches F2: a prime p dividing τ needs an exponent p − 1.

## 8. What would refute this

Any of these would break it:
- a specific gap in R2 or R3 that the parameter choices cannot absorb;
- Henriot's Theorem 5 not applying with leading coefficient M² = X^{o(1)} at x = T ≈ ‖P‖^{1/2};
- an error in F3 (the Hensel step needs q odd, q ∤ d, and d a quadratic residue mod q).

## 9. Literature

- Known nearby: Li (arXiv 2606.17926) proves limsup |E_k| = ∞, but nothing on depth.
- Known nearby: arXiv 2306.16035 proves the non-values of k + τ(k) have positive density, using a mod-3 bias. It says nothing about squares or runs.
- We did not find Theorem B2 or Corollary D anywhere (arXiv, erdosproblems.com, the Lean repositories Hyp6666 and Mian–Siddique).
