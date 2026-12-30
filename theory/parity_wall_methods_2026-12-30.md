---
name: parity_wall_methods_2026-12-30
description: Second literature review of parity-breaking methods (incl. Sept–Dec 2026 preprints) mapped onto the #414 wall (Λ_sq, I_sq); untried routes ranked
---
# Breaking the parity wall on #414: which methods could reach k² − j? (2026-12-30)

Jordan chose option 2 ("be bold"). This note does a fresh literature review of parity-breaking methods,
including the wave of claimed results from September to December 2026, and checks each one against
our wall. Status labels as in the project rules. Search log: `docs/LITERATURE_PROTOCOL.md`, row 2026-12-30 (2).

## 0. Verdict in one paragraph
The field moved a lot in late 2026. There are claimed proofs of the ordinary two-point Chowla conjecture,
of parity for predecessors of primes (μ(p − 1) = 1 infinitely often), of the Poisson–Dirichlet law for p − 1,
of the exclusion of Landau–Siegel zeros, and even of the extended Riemann hypothesis (ERH). All are Known (claimed,
unrefereed), mostly AI-generated preprints. **None of them reaches our family k² − j.** Every new
parity-breaking method uses two *linear* forms (n and n + h, or p and p − 1). Our family has one
*quadratic* form. For a single irreducible quadratic, even "λ(k² − j) changes sign infinitely often" is
still open (Teräväinen, Conjecture 1.2). Our Hypothesis Λ_sq is stronger than that. So the wall stands. Below are the
precise reasons, three equivalent forms of the wall that we did not have before, and the untried routes,
ranked.

```
                 parity broken (claimed 2026)?      what the method needs        k² − j has it?
two-point Chowla      yes (linear forms)          dilation n→pn keeps the family   only for j = c²
μ(p−1), PD for p−1    yes (shifted primes)        Type II (bilinear) structure     no (one quadratic form)
Siegel zeros gone     removes one conspiracy      –                                that conspiracy never hurt us
ERH / RH              no parity content           –                                level already elementary
F_q[u] (Sawin–Shusterman)  yes                    geometry over finite fields      only in the model
```

## 1. The wall, restated (from `C2_reduction.md`, `C2_next_steps_2026-12-29.md`)
n = k² − j = a·b, with a the smooth part and b the x^ε-rough part, x = K².
- **Λ_sq:** Σ_{k≤K} Σ_{J<j≤2J} λ(b(k² − j)) = o(KJ) for J ≤ (log K)^A.
- **I_sq:** the conditional law of τ(b) given a is the same for every block of j. C2 needs I_sq. Λ_sq is necessary.

### 1a. New equivalent forms (from this review)
1. **Poisson–Dirichlet form (Known reduction + our application).** For values of an irreducible
   polynomial, the rough-part law is conjecturally the Poisson–Dirichlet law PD(1) of the large prime
   factors, rescaled by log n. If PD(1) holds for k² − j uniformly in j ≤ (log K)^A, I_sq follows: the
   number of parts above ε, and hence Ω(b) and τ(b) for squarefree b, is a continuous functional of the law. Bharadwaj–Rodgers
   (arXiv 2402.11884, Canad. Math. Bull.) prove PD(1) for sequences with **level of distribution 1**
   (their Thm 6). Quadratic values have level 1/2 only (their Prop. 2), and they write that level 1 does
   not seem to hold in degree ≥ 2. At level 1/2 they get the PD correlation intensities only on
   {y₁ + … + y_k < 1/2} (Lemma 7) and P(P⁺(u) ≥ u^{1−ε}) ≪ ε (Thm 9). **So I_sq is a PD(1) statement for
   quadratic values, and the gap is the region of the simplex with sum ≥ 1/2.** (Heuristic link; the
   continuity step is standard.)
2. **Harmonic form (Heuristic, derivation sketch).** Write Σ_k λ-sum over [k² − 2J, k² − J) by Mellin
   inversion and apply Poisson summation in k. The smooth part of the square-sampling gives the
   Lebesgue average (handled by Matomäki–Radziwiłł). The rest gives sums Σ_{n~X} λ(n) e(m√n)
   for 1 ≤ m ≤ √X/J. Λ_sq needs their average over m to show **near square-root cancellation**,
   roughly O(J√X) against the trivial X. Known exponential-sum methods for λ or Λ twisted by
   e(m√n) (Piatetski-Shapiro type) give only power savings X^{1−δ}. This is the "primes and λ just below
   squares" problem (Legendre type), and RH alone does not reach it.
3. **Chowla-type form.** Λ_sq for a single j already contains Teräväinen's Conjecture 1.2 for
   P(k) = k² − j (sign changes). That conjecture is open for every nonlinear irreducible P
   (arXiv 2010.07924, §1). The best "almost all" result, his Thm 2.11(ii) (λ(n^d + a) takes both signs
   for almost all a in logarithmic density), is qualitative and needs a of size up to N, not polylog.

## 2. The new literature, method by method

| source | claim | label | parity tool | does it reach k² − j? |
|---|---|---|---|---|
| OpenAI, *Ordinary two-point correlations of multiplicative functions* (github openai/math, 2026-09-24) | Σ_{n≤X} λ(a₁n+b₁)λ(a₂n+b₂) ≪ X/(log X)^c, fixed nonproportional forms; binary Elliott | Known (claimed, unrefereed) | divisibility (dilation) graphs, centered prime weights 1_{p∣n} − 1/p, high-trace bounds | **Only for square shifts** j = c²: λ(k² − c²) = λ(k − c)λ(k + c). Needs uniformity in c ≤ (log K)^A (stated for fixed forms). Gives cancellation for the square part, which is already settled in order (Props S, S⁻) and is o(K log K). |
| Guo, arXiv 2608.23500 (2026-08) | two-point log Chowla at growing shifts h ≤ exp(L^η); density of ω(n) = ω(n+h) | Known (claimed, unrefereed) | short-interval Fourier uniformity, uniform in h | Same: square shifts only, log-averaged. |
| OpenAI, *Prime predecessors with an even number of prime factors* (2026-09-17) | infinitely many p with μ(p − 1) = 1 | Known (claimed, unrefereed) | marked Type II weights; "the sign of a shared dilation occurs twice and cancels" | **No.** It needs a two-endpoint (bilinear) structure: the prime p and its predecessor. k² − j has one endpoint. |
| OpenAI, *The Poisson–Dirichlet law for prime predecessors* (2026-09-24) | PD(1) for the factors of p − 1 (Ford–Konyagin–Luca conjecture) | Known (claimed, unrefereed) | marked Type II estimate + determinant / lattice geometry + "memory" expansion of prime labels | **No, but it is the closest model.** It is exactly the statement we need (§1a.1) for the family p − 1 instead of k² − j. It goes beyond level 1/2 through Type II information about the primes. |
| OpenAI, *Uniform exclusion of Landau–Siegel zeros* (2026-10-01); Tao's sketch (blog, 2026-10-19); digests by Banks (arXiv 2610.15483), Kerr (2610.21099), Green | (1 − β) log q ≥ c for all real characters | Known (claimed; partly digested by experts, not refereed) | polynomial method: Frobenius α^p ≡ ᾱ mod p for **inert** p | **Not relevant to us.** Only split primes divide k² − j. And the Siegel-zero conspiracy λ ≈ χ is harmless for Λ_sq anyway: for a prime q ∤ j the complete sum Σ_{k mod q} (k² − j | q) equals −1 (classical evaluation), so a world where λ pretends to be χ satisfies Λ_sq. |
| OpenAI, *The extended Riemann hypothesis for Dedekind zeta functions* (2026-12-11) | ERH for every number field, hence RH and GRH for finite-order Hecke and Artin L-functions | Known (claimed, unrefereed) | – | **No.** GRH carries no parity information (twin primes are not known under GRH). Our level K^{1−ε} is already elementary. It does not cover Hecke Größencharaktere (infinite order), which §3 R1 would need. |
| Sawin–Shusterman, arXiv 2008.09905 (Invent. Math.) and 1808.04001 | Chowla on polynomial sequences and quadratic Bateman–Horn over F_q[u], some q | Known (refereed) | étale cohomology; Pellet's formula μ(f) = (−1)^{deg f} χ(disc f) | **Only in the model.** Over F_q[u] the parity is a quadratic character of the discriminant, so it can be computed. ℤ has no such formula. |
| Teräväinen, arXiv 2010.07924 (Amer. J. Math.) | λ(P(n)) changes sign for P with linear factors, special products of quadratics, almost all P | Known (refereed) | Tao-type 2-point methods; averaging over coefficients | No: single irreducible quadratics are open; averages need coefficient range N. |
| Bharadwaj–Rodgers, arXiv 2402.11884 | PD(1) at level 1; partial results at level ϑ < 1 | Known (refereed) | correlation intensities | Gives the reduction in §1a.1 and the level-1/2 partial law. |
| Pouly, Zenodo 10.5281/zenodo.25441689 (logged 2026-12-29) | Chowla averages over P(n) + h need H ≥ N^{1−o(1)}; barrier for multiplicative methods | Known (claimed, unrefereed) | – | Barrier, already in our ledger. |

What the four new parity results have in common: they relate λ at **two** points that a dilation n → pn
moves together. One prime p then appears at both ends, and λ(p)² = 1 cancels. That is how the methods
keep a parity-sensitive quantity through the averaging. A one-point quadratic sum has no second end.

## 3. Untried routes, ranked by (chance of new checkable knowledge) × (relevance to #414)

**R1. Dilation lift for the quadratic family (untried; Heuristic sketch; first step Proved).**
- *Exact identity (Proved, elementary):* λ(p²m) = λ(m), so for every prime p
  Σ_{k≤K, p∣k} λ(k² − p²j) = Σ_{m≤K/p} λ(m² − j).
  So the family has a dilation graph on shifts, j → p²j, and the sign is squared, as in the 2026 methods.
- *Plan.* (B) With logarithmic averaging in k, an entropy-decrement argument (Tao 2016) might show that
  k mod p is nearly independent of the block (λ(k² − h))_{h≤H'} for most p ~ P. Then
  Λ(j) ≈ Λ(p²j) on average over p. (C) Then one needs avg_p Σ_k λ(k² − j p²), which is λ on the binary
  form x² − j y² with y ~ P prime.
- *Where it breaks (found here).* Entropy decrement gives P only slowly growing. For such P, the
  points k² − j y² (y ≤ P) are a **sparse quadratic pattern** inside [k² − jP², k²]. Fourier uniformity of λ
  in short intervals (Matomäki–Radziwiłł–Tao) gives sup_α |λ̂| = o(H). The pattern's Weyl sum has
  L¹ norm about √P, so the bound is o(P^{5/2}) against the needed o(P). It fails by a power. If instead P were a power K^θ,
  step (C) would become a question about λ on thin boxes x ≤ K, y ≤ K^θ in ℤ[√j]. That is Hecke-Größencharakter
  territory and is plausibly within reach for θ near 1/2 (sector results of Coleman, Harman–Lewis type).
  But step (B) cannot take P that large. Both ends fail at the same place, the polynomial sparsity.
- *Verdict.* A clean reformulation, not a proof. Worth a short written note. It tells a reviewer exactly
  which uniformity statement would finish the job: λ along x − j y², y ≤ P, for almost all x near squares.

**R2. Transfer the 2026 PD method from p − 1 to k² − j (bold, months, high risk).**
Target theorem: a PD(1) law for k² − j, or the first step, "λ(k² − j) = ±1 with k² − j squarefree,
infinitely often". The second alone would settle Teräväinen's Conjecture 1.2 for that quadratic, which
would be a major result. Quadratic values do have Type II structure: Iwaniec's P₂ theorem for n² + 1,
and Merikoski's large-prime-factor bounds, use bilinear forms in the roots of k² ≡ j (mod d). The
open question is whether the marked-Type-II plus memory machinery can be run there. First milestone:
a "transfer map" of the PD paper, listing every step that uses linearity of p − 1. Honest odds: low.

**R3. Direct numerical test of I_sq (cheap; falsification).** Preregister and measure, by block of j,
the law of the large prime factors of k² − j (largest-factor ratio V₁, the number of parts above ε, and
the parity of Ω(b)) for k up to about 10⁹, against PD(1) and across blocks. I_sq predicts no
dependence on the block beyond the sieve-visible small-prime factors. A clear block dependence would
falsify the hypothesis that C2 rests on. It costs hours, in C and Python.

**R4. The parity window for the constant in C2 (new, computable, medium value).** Instead of the constant
2, compute the range [C_min, C_max] of Σa/(K log K) over all rough-part laws that agree with every
statistic visible at level 1/2 (Bharadwaj–Rodgers Lemma 7 + Thm 9 + the sieve). This is a linear program.
If the window is narrow, that is a sharp, honest statement of what sieves can and cannot give. Label
Heuristic unless we also prove achievability.

**R5. Function-field model (known in spirit).** Prove the F_q[u] analogue of C2/I_sq using
Sawin–Shusterman, and check numerically that it holds in odd characteristic and how it fails in
characteristic 2 (Conrad–Conrad–Gross phenomena). Shows the conjecture is the right one; does not
transfer to ℤ.

## 4. What would change our mind
- A 2026 preprint that does Type II or entropy decrement for one-point quadratic families: R1 or R2 would become
  realistic. We did not find one (search log).
- R3 showing block dependence: C2 and I_sq would be in doubt, and the independence model's 0.1% match
  at 3·10⁸ would be a coincidence of scale.
- Any refutation of the claimed 2026 results changes nothing here, because we use none of them as inputs.
