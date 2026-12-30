---
name: C2_next_steps_2026-12-29
description: Lower bound for the square part, status of an explicit constant C′, and the parity literature for k²−j
---
# C2: the two reachable steps, and the parity wall revisited (2026-12-29, second pass)

This note follows `theory/C2_reduction.md` (same day) and refines its §3. Notation is as in
`theory/sigma_a_constant.md`: a_k = S_k + N_k, where S_k counts the square shifts j = c²
(k² − c² = (k−c)(k+c)) and N_k counts the rest.

## 1. Lower bound for the square part (Proved (informal), sketch; standard inputs)

**Proposition S⁻.** For large X,
  Σ_{X<k≤2X} S_k ≫ X (log X)^{2√2−2} (log log X)^{−1}.
Together with Proposition S (upper bound with a factor log log X), the square part has order exactly
X(log X)^{2√2−2}, up to powers of log log X. Exponent 2√2 − 2 = 0.8284. P51 measured 0.825.

*Proof sketch.* Let L = log log X and c ≤ (log X)^{A}. We use τ(m) ≥ 2^{ω(m)}. Since
gcd(k−c, k+c) divides 2c, ω((k−c)(k+c)) ≥ ω_z(k−c) + ω_z(k+c) − ω(2c), where ω_z counts the
prime factors up to z. So S_k ≥ #{c : ω_z(k−c) + ω_z(k+c) ≥ 2 log c / log 2 + ω(2c)}.

1. *Kubilius model* (Known: Kubilius; Tenenbaum, *Introduction to analytic and probabilistic number
   theory*, Ch. III.4; Elliott). Take z = X^{1/u} with u log u ≥ (A + 2)L. The law of the residues
   of k mod p for all p ≤ z, for k uniform in (X, 2X], is within total variation exp(−(1+o(1))u log u)
   ≤ (log X)^{−A−2} of the product of uniform laws. The proof is the fundamental lemma of sieve
   theory. Summed over the (log X)^{A} values of c, the total error is o(X).
2. In the model, for p ∤ 2c the events p | k−c and p | k+c are disjoint, each with probability 1/p.
   So ω_z(k−c) + ω_z(k+c) is a sum of independent Bernoulli(2/p), with mean
   2 log log z + O(1) = 2L − 2 log u + O(1), where log u ≍ log L.
3. *Large deviations.* For a Poisson variable with mean m, P(≥ αm) ≍ (αm)^{−1/2} e^{−m(α log α − α + 1)}.
   The Bernoulli sum obeys the same bound up to constants, by Bennett/Cramér with the exact
   cumulant Σ log(1 + (e^t − 1)2/p). Write c = e^{v}. The condition reads ω-sum ≥ 2v/log 2. Summing
   over c means integrating e^{v} dv. With α = v/(L log 2), the exponent per unit L is
   f(α) = α log 2 − 2(α log α − α + 1). It is maximized at α = √2, with f(√2) = 2√2 − 2. Laplace's
   method contributes width L^{1/2} in v, which cancels the Poisson prefactor L^{−1/2}. The mean shift
   −2 log u costs a factor e^{−O(log u)} = L^{−O(1)}. A careful count gives exponent 2(√2 − 1) < 1 on
   L, hence the stated (log log X)^{−1}.
4. ω(2c) ≤ (1 + o(1)) log c / log log c. This shifts the threshold by o(v) and does not change the
   exponent. The sketch absorbs it into the L-power; a full proof should track it. ∎

*What would change our mind:* a lower-order count of S above 1e14 falling clearly below
(log k)^{0.83}/log log k. P51 (S/M = 0.772 flat from 1e8 to 1e14) shows no sign of that.

## 2. An explicit constant C′ in Σa ≤ (C′ + o(1)) K log K (assessment: not worth it)

- Σa ≪ K log K is known in the literature (Hyp6666 frontiers note, unrefereed; our audit found no
  gap). Its constant comes from Nair–Tenenbaum/Henriot-type bounds for multiplicative functions at
  polynomial values. Those constants are inexplicit.
- Explicit versions exist only for sums over intervals of n, not over polynomial values. The
  constants are astronomically large: Bordellès, arXiv 2402.12333, Theorem 1, has
  Λ(k,ℓ) ∋ (10ℓ(k−1))^{k^{16ℓ(k−1)}} and needs x > exp((12eℓ)^{28}).
- An explicit C′ along this route would be a meaningless number. The honest statement stays
  "C′ = O(1), inexplicit (Known modulo H66)". We drop this step.

## 3. The parity wall, revisited

### 3a. What the constant 2 needs (refines C2_reduction §3)
Write n = k² − j = a·b, with a the x^ε-smooth part, b the rough part and x = K². The sieve
(level K^{1−ε}) gives the law of a and, by divisor switching, the mean of τ(b) given (a, block of j).
The sum over j of 1{τ(a)τ(b) ≥ j} is linear in τ(b) only after summing over all blocks of j with
**the same** conditional law of b. An adversary who may choose the law of τ(b) separately for each
(a, block), with the mean fixed, can change the total by a large factor. Two-point laws placed at
the ramp of each block do it. So the input needed is

**Hypothesis I_sq (block independence).** For n = k² − j, k ≤ K, the conditional law of τ(b) given a
is asymptotically the same for all blocks j ∈ (J, 2J], J ≤ (log K)^{A}.

The parity statement Λ_sq of `C2_reduction.md` is a necessary part of I_sq, since the parity of Ω(b)
is one feature of that law. **Correction:** Λ_sq alone may not suffice. At level 1/2 the sieve does not
even fix the law of Ω(b) modulo parity (it cannot tell b prime from b = p₁p₂p₃). C2_reduction §3
said Λ_sq was an input "of this shape", not a sufficient one. We state it now explicitly.

Numerical support for I_sq (Observed): the zero-parameter independence model (P30/P51), which
assumes I_sq, matches the measured mean of a_k at k ∈ (3·10⁸, 3·10⁸ + 2000] within 0.1%
(42.417 ± 0.083 vs 42.461).

### 3b. Can smoothing in y avoid point information? No (Proved, elementary)
C(y+1) = C(y) + 1 − F(y), so one can trade C(k²) for averages of C over windows [k², k²+T] plus a
feeder sum. Summed over k, the feeder sum carries a sawtooth weight that jumps at every square, and
it returns Σa exactly. The identity is tautological: any proof must use information about τ at
points within polylog(k) of the squares.

### 3c. Literature (2026-12-29; see the log in docs/LITERATURE_PROTOCOL.md)
- **Pouly, "Chowla averages with only the constant term varying"**, Zenodo 10.5281/zenodo.25441689
  (2026-12-20; unrefereed; the author says it was written with substantial help from OpenAI models).
  We read the abstract, Theorems 1.1–1.4, Corollary 1.5 and the related-work section. This is the
  closest result to our family.
  - Thm 1.2: for P(n) + h with h in an interval of length H, N < n ≤ 2N, L = N^{d−1}, every moment of
    the λ-mean over h is ≪ (1 + log max(1, L/H))/log N. For n² this gives cancellation only when
    H ≥ N^{1−o(1)}. At H = (log N)^{A} it gives nothing.
  - **Thm 1.3–1.4 (a barrier, the important part for us):** for H ≤ L the bound is sharp in the
    class of completely multiplicative signs that differ from λ on a set of primes with Σ1/p < ∞. It
    is also sharp under the strong L-function condition (A). So no argument that uses only "λ is
    multiplicative with good L-functions" gives cancellation over shifts h ≤ N^{1−δ}, let alone
    polylog. This is with free weights on n and h. Our sum has specific weights, so it is a barrier
    for methods, not a disproof of Λ_sq or I_sq.
  - Thm 1.1 (single h, x ≤ h, outside a sparse exceptional set) does not apply: our shifts are −j,
    with j tiny compared with the range of k.
  - Related work it cites, already in our ledger or not needed: Teräväinen (n^d + h, occurrence),
    Baier–Zhao (primes n² + h, H ≥ z^{1/2+ε}), Wilson (random polynomials).
  **So the shortest known constant-term average is about N, against our polylog, and Pouly shows
  that general multiplicative methods cannot shorten it.**
- Browning–Sofos–Teräväinen, arXiv 2212.10373 (Crelle 2026), and Kravitz–Woo–Xu, arXiv 2512.03292:
  these vary all coefficients, or the last two, over huge boxes (up to exp(X^δ)). Not applicable.
- Andreevski, arXiv 2610.28328 (2026-10): joint local law of (Ω(n), Ω(n+1)), Tao–Teräväinen circle
  method, valid on a log-density-one set of scales. It is for consecutive integers, not quadratic
  values. It shows the joint-law technology exists, but at mean-scale deviations, not the large
  deviations (α = √2, 2 log 2) we need.

**Verdict.** No known theorem crosses the wall at the polylog range. The gap from Pouly's range is
N^{1−o(1)} versus (log N)^{A}, which is huge, not technical. By Pouly's Thm 1.3–1.4, closing it needs
arithmetic specific to λ (or τ) beyond multiplicativity and L-function bounds. C2 stays Conjectured. The square part
is now settled up to log log powers (S⁻ and S).

## 4. What would change our mind
A Chowla-type or law-of-Ω result for n² + h averaged over h ≤ N^{θ} with θ < 1 would be a first
step. Even then the polylog range would need a new idea.
