---
name: R2_transfer_map_2026-12-30
description: Step-by-step map of the 2026 Poisson–Dirichlet method for p−1 onto k²−j; where it breaks (sparsity), with P53 evidence
---
# Route R2: can the 2026 Poisson–Dirichlet method for p − 1 be run on k² − j? (2026-12-30)

Jordan chose R2 on the decision card (`theory/parity_wall_methods_2026-12-30.md` §3). Source read:
OpenAI, *The Poisson–Dirichlet law for prime predecessors* (github openai/math, 2026-09-24; Known (claimed,
unrefereed)), §1–3 and the statements and openings of §4–8, plus the outline of its companion *Weighted dilation
graphs, smooth shifted primes and totient fibers* ("S"). We did not check their proofs. The map below concerns the
**architecture**: which input each step consumes and whether our family supplies it.

## 1. What the paper proves and how (one paragraph)
For primes p ≤ x, the large prime factors of p − 1 follow PD(1). The intensities with total size < 1/2 follow
from Bombieri–Vinogradov (level 1/2). Beyond 1/2 one must count p with p − 1 = q·h, q a large prime, averaged
over h. That is a parity problem, of the same type as Sophie Germain primes. The new input is a **one-sided marked Type II estimate** (their Thm 3.1):

  Σ_{m,n} α_m β_n F(mn − 1) 𝒲(mn − 1) ≪ X (log x)^{−D},

where α_m = m^{iv}(1_{m prime} − 1_{m rough}/(V(W) log m)) is the *centered* prime indicator, β_n is arbitrary on
rough n, both m, n ≥ x^δ, 𝒲 counts "marks" (prime divisors of mn − 1 in K bands exp(L^a), 0.1 < a < 0.2),
and F is invariant under multiplication by band primes. Cauchy–Schwarz over h with mn − 1 = (marks)·h creates
pairs with b(mn − 1) = a(rs − 1), where a, b are products of band primes, **of size only x^{o(1)}**. Then lattice and
determinant geometry, a root-residue formula, and a "memory" expansion of signed moments give the saving.
This saving replaces a prime slot by a rough slot with its local density. The rest is sieve bookkeeping and
probability.

## 2. The map

| step (paper) | input it consumes | analogue for n = k² − j | status of the analogue |
|---|---|---|---|
| presieve, W = exp(L^{0.24}), block sieve (§2) | small primes of p − 1 | small primes of k² − j, densities ρ_j(p)/p | transfers (standard) |
| marks in bands, F(ph) = F(h) (§3) | band primes dividing p − 1 | band primes dividing k² − j (2 roots or none) | transfers formally |
| **one-sided marked Type II (Thm 3.1)** | **p = mn with both m, n ≥ x^δ, and α centered** | the "constrained endpoint" is N = k². Its bilinear form is 1_□ = λ * 1 | **breaks** (§3) |
| Cauchy → b(mn−1) = a(rs−1), determinant / projective-line geometry (§3–4) | linear relation, one projective line per prime (probability 1/(p+1)) | b(k² − j) = a(k′² − j): a conic, two roots per split prime, Pell-type counts | would change shape. Moot, because there is no α left to cancel |
| memory / signed moments, rank grouping (§4) | combinatorics of prime labels | same | transfers |
| major arcs (§5) | local densities | ρ_j | transfers |
| two-sided correlations via S's dilation graphs (§6) | marks on both endpoints of a *shift* | the second endpoint is a square, not a marked integer | not checked; needs §3 first |
| extraction: prime slot → rough slot (§7) | Thm 3.1 | Thm 3.1 analogue | breaks with §3 |
| PD law from intensities (§8) | probability (size-biased) | same | transfers |

## 3. Where and why it breaks: the sparsity obstruction
**Primes are log-sparse; squares are power-sparse.** In the paper the constrained endpoint (p prime) has density
1/log x. A saving of (log x)^{−D} per bilinear piece therefore beats the trivial bound. For us there are two ways to
set up the endpoint, and both fail.

(a) *Parametrize by N = k² ≤ X and use 1_□ = λ * 1* (the exact analogue of p = mn):
  T(X, j) := Σ_{j<k²≤X} λ(k² − j) = Σ_{m n ≤ X} λ(m) λ(mn − j).
The left side has √X terms, so its trivial bound is √X. Each dyadic piece S_M of the right side is a dense sum
of about X terms. Even with square-root cancellation, a piece is of size about √X, which is already the trivial
bound. **P53 (preregistered, C and Python identical; Observed X ≤ 10⁸):** the median piece is 0.32–0.84·√X, and
the total is 0.11–1.6·X^{1/4}. The pieces cancel each other by factors of 69 to 1,716. So no bound on the pieces one at a time
can say anything about T. The method would need savings X^{−1/2−δ} per piece, not (log X)^{−D}.
(`predictions/RESULT_2026-12-30_p53_sparsity.md`.)

(b) *Parametrize by k (density one)*. Now there is no constrained endpoint and no α to centre. The only
information beyond level 1/2 would have to come from the divisibility d | k² − j for d > K. That is, roots ν of
ν² ≡ j (mod d) must equidistribute in windows of length 1/K, with d up to K^{2−ε}. The best known exponents come
from spectral methods: Duke–Friedlander–Iwaniec (1995) and Tóth (2000) for root equidistribution; Iwaniec and
de la Bretèche–Drappeau (arXiv 1703.03197) for well-factorable levels; Merikoski n^{1.279}, then Pascadi
(arXiv 2404.04239) n^{1.3} for P⁺(n² + 1). These reach prime factors of size about x^{0.65}, where x = K². The full law needs
x^{1}. This is the level gap of `parity_wall_methods_2026-12-30.md` §1a.1 again.

Both setups meet the same quantity: the relative density X^{−1/2} of a one-variable quadratic family. This is
the third time the wall has appeared as *polynomial sparsity*. The first two were the dilation lift R1 (sparse
pattern k² − jy²) and the harmonic form (e(m√n), m ≤ √X/J).

## 4. Assessment
- **R2 as a transfer: closed (Heuristic verdict, with P53 as Observed evidence).** The architecture's only source of
  beyond-level information is a Type II estimate on a log-sparse constrained endpoint. Our endpoint is
  power-sparse.
- What *would* transfer: every sieve, marking, memory and probability step. If someone proved a level-one
  root-equidistribution statement for x² ≡ j (mod d) on average (an "Elliott–Halberstam for quadratic roots"), the
  paper's §7–8 bookkeeping should give PD(1) for k² − j and hence I_sq. Pascadi's x^{0.65} is the current record
  in that direction.
- Methods known to beat power-sparsity (Friedlander–Iwaniec x² + y⁴, Heath-Brown x³ + 2y³, Maynard's incomplete norm
  forms, Green–Sawhney p² + nq²) all need **two** free variables of power size. Our second variable j has polylog size,
  and Pouly's barrier says multiplicative methods need it of size about N.

## 5. What would change our mind
- A Type II or dispersion estimate for k² − j with a power saving at moduli d ≈ K^{1+θ} for all θ < 1 (level one).
- A one-variable polynomial family for which a 2026-type method gets parity (for example λ(n² + 1) sign changes).
  Search: none found (Teräväinen's Conjecture 1.2 still open for every irreducible quadratic; literature log 2026-12-30 (3)).
- P53 at larger X showing pieces much smaller than √X (not expected: random-sign size).
