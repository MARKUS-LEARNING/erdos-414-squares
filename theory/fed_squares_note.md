# Infinitely many n with n + τ(n) a perfect square

*Internal note for expert review. Repository-private; not posted anywhere. Status: **Proved (informal)**, one cited input. Written 2026-12-26.*

## Statement
Let τ(n) be the number of positive divisors of n, and h(n) = n + τ(n), the map of Erdős Problem #414 (Spiro's question).

**Theorem.** There are infinitely many positive integers n for which h(n) is a perfect square.

### Why it matters
In the iteration of h, squares are the only places where an orbit can change parity: if n is not a square, τ(n) is even. Li (arXiv 2606.17926, Prop. 12.3 and Rem. 12.4) shows that a "square gate" needs a solution of τ(k² − j) = j. He notes that the simplest case, j = 2, is the Bunyakovsky problem for primes of the form X² − 2, and calls this a genuine roadblock. The theorem gives infinitely many solutions with j ∈ {64, 256}.

Also, every route to #414 needs this theorem: if #414 holds, there are infinitely many such n (Formalized, see below).

## Cited input (Known)
**GGPY, Theorem 2.** D. A. Goldston, S. W. Graham, J. Pintz, C. Y. Yıldırım, *Small gaps between products of two primes*, Proc. London Math. Soc. (3) 98 (2009), 741–774; arXiv math/0609615.
- Let L₁, L₂, L₃ be an admissible triple of linear forms L_i(x) = A_i x + B_i: for every prime p some integer x has p ∤ L₁L₂L₃(x).
- Then two of them, L_i and L_k, are simultaneously E₂ numbers (products of two distinct primes) for infinitely many x, with every prime factor exceeding x^{1/144}.

## Proof
**Step 1 (algebra).** If n = (m − c)(m + c), then n + c² = m². So it suffices to make τ(n) = c².

**Step 2 (the forms).** Put
- L₁(x) = 2310x + 61,
- L₂(x) = 154x + 3,
- L₃(x) = 30x + 1,

and a = (1, 15, 77), so that a_i·L_i(x) = 2310x + t_i with t = (61, 45, 77). Note τ(1) = 1, τ(15) = τ(77) = 4, and 15 and 77 are coprime.

**Step 3 (admissibility).**
- Each form has coprime coefficients.
- All three values are odd.
- Modulo 3 the forms are 1, x and 1, so x ≡ 1 (mod 3) avoids 3.
- For p ≥ 5 a triple with coprime coefficients misses at most 3 of the p residue classes, so it is admissible at p.

**Step 4 (each pair gives a square).** Suppose L_i(x) and L_k(x) are E₂ with all prime factors larger than 100. Take m = 2310x + (t_i + t_k)/2 and c = |t_k − t_i|/2, so that {m − c, m + c} = {a_iL_i, a_kL_k}.

| pair | m | c | n = (m − c)(m + c) | τ(n) |
|---|---|---|---|---|
| (1,2) | 2310x + 53 | 8 | 15·L₂·L₁ | 4·4·4 = 64 |
| (1,3) | 2310x + 69 | 8 | L₁·77·L₃ | 4·4·4 = 64 |
| (2,3) | 2310x + 61 | 16 | 15·L₂·77·L₃ | 4·4·4·4 = 256 |

The four (or five) factors are pairwise coprime, so τ is multiplicative over them:
- A prime above 100 does not divide 15 or 77.
- A prime dividing both L_i and L_k divides a_kL_k − a_iL_i = ±2c ∈ {±16, ±32}, so it is 2. But all values are odd.

Hence τ(n) = c² and h(n) = m².

**Step 5.** By GGPY some fixed pair works for infinitely many x. For large x their prime factors exceed x^{1/144} > 100. Distinct x give distinct m. ∎

## Machine checks
- **Lean 4 + Mathlib** (`lean/E414/FedGGPY.lean`), no sorry, axioms propext, Classical.choice, Quot.sound:
  - Steps 1–5 are checked.
  - GGPY's conclusion for this triple is an explicit hypothesis, `GGPYTriple`; `fed_squares_infinite_of_GGPY` derives the theorem from it.
  - `fed_of_pair12/13/23` are unconditional: E₂ values give squares.
  - `lean/E414/Feeding.lean`, `fed_squares_infinite_of_414`: #414 ⇒ the theorem.
- **Numerics (Observed).** For x ≤ 2·10⁵, Python with sympy and an independent C trial-division program agree. They build 23,660 such n, with n + τ(n) a square in every case. Code and logs: `code/feeding/`, `data/feeding/`.

## A count (Proved (informal), crude exponent; added 2026-12-26)
**Claim.** #{m ≤ M : m² is fed} ≫ M/(log M)^{21}.

*Proof sketch from the GGPY proof (§3 and §8 of the preprint).*
1. GGPY show S ∼ S(L)·N(log R)^k·J/(k−1)! with J = 0.00016493 > 0 and k = 3. Here S = Σ_{N<n≤2N}(Σ_iβ(L_i(n)) − 1)Λ(n)², and Λ(n) = Σ_{d|L₁L₂L₃(n), d≤R}λ_d.
2. The bracket is at most 2, and it is positive only for *good* n: at least two of β(L_i(n)) equal 1, i.e. two forms are E₂ with prime factors > Y. So S ≤ 2Σ_{good}Λ(n)².
3. *Weights.* By (3.13)–(3.14), |λ_d| ≤ f(d)/f₁(d)·Σ_{r<R}|y_r|/f₁(r) ≪ (log R)^k(log log N)^k.
4. *Divisors.* For good n, two forms are p₁q₁ and p₂q₂. So the squarefree divisors of L₁L₂L₃(n) number at most 16·τ(L_j(n)), where L_j is the third form. Hence Λ(n)² ≪ (log N)^{2k+o(1)}τ(L_j(n))².
5. *Cauchy–Schwarz.* Σ_{good}τ(L_j)² ≤ #good^{1/2}(Σ_{n≤2N}τ(L_j(n))⁴)^{1/2}, and Σ_{n≤2N}τ(an + b)⁴ ≪_{a,b} N(log N)^{15} (Known: τ⁴ is a mean of a divisor-type function of order (log)^{15}).
6. Combining: N(log N)^k ≪ (log N)^{2k+o(1)}#good^{1/2}N^{1/2}(log N)^{7.5}, so #good ≫ N/(log N)^{2k+15+o(1)} = N/(log N)^{21+o(1)} for k = 3.

Each good n gives a distinct fed square with root m ≍ 2310n. The o(1) comes from (log log)^k and can be absorbed by any ε, so the claim is ≫ M/(log M)^{21+ε}.

**Hotspots.**
- Step 3 assumes the λ_d bound holds uniformly with GGPY's choice of y_r; their P is bounded on [0, 1], and f/f₁ ≪ (d/φ(d))^k.
- Step 5 needs uniformity in the fixed form only, which is fine.

**Truth (Heuristic).** Our construction should give about M(log log M)²/(log M)², two E₂ conditions. The exponent 21 is an artefact of Cauchy–Schwarz. Sharper weight bounds, as in Maynard-type counts, should bring it down to about (log M)^{−k} = (log M)^{−3}, which is the coordinator's guess. We have not proved that.

**Data check (Observed).** For x ≤ 2·10⁵ there are 23,660 constructed fed squares, while x/(log x)² ≈ 1.3·10³ and x/(log x)²¹ < 1. The bound is far from sharp, as expected.

### Toward (log M)³ (route, not proved; added 2026-12-26)
The loss of 18 extra logs in step 5 comes from the third form L_j, whose divisor count is unbounded. Restrict instead to good n with **all** prime factors of L₁L₂L₃(n) above N^η. Then each form has at most 3/η prime factors, so Λ(n) ≪_η (log R)^k uniformly, and the same argument gives #good ≫_η N(log R)^k/(log R)^{2k} = N/(log N)³.

What is missing is a **small-prime lemma for the GGPY (GPY-type) weights**: Σ_{p<N^η} Σ_{n : p | L_m(n)} Λ(n)² ≤ ε(η)·N(log R)^k with ε(η) → 0. That is the analogue of Maynard's Prop 4.2 (Annals 2015) for his weights. We have not proved it for GGPY's polynomial-P Selberg weights, so the (log M)³ count is a **Conjectured route**, not a result.

P38 (pre-registered) matched the fitted model within 1% for x ≤ 8.4·10⁶ (Observed). That the count is ≍ M(log log M)²/(log M)² for all M is Conjectured.

## What it does not do
- It does not show that orbits reach these squares. P37 (pre-registered) observed that odd orbits land on them at the generic rate.
- It says nothing about the orbit of 1, which lives mostly in the 2 mod 4 world and can be fed only through n = 2s² (`theory/layer2_worlds.md`).
- It is not a step toward #414 beyond removing Li's first-layer obstruction.

## Novelty (as of 2026-12-26)
We did not find this statement or argument in:
- Li 2606.17926, Mian–Siddique 2609.22298, or erdosproblems.com/414;
- the GitHub #414 repositories, or `1337isnot1337/solved-conjectures` issue 1206 (a reservation, read 2026-12-25);
- web searches.

The erdosproblems.com forum thread could not be read automatically.

## Questions for the reviewer
*Checked 2026-12-26 against the text of the 2006 preprint, arXiv math/0609615v1, from a PDF Jordan uploaded. The published 2009 Proc. LMS version has not been compared.*
- **E₂.** The Introduction defines them as numbers "that are products of two distinct prime factors". So E₂ means pq with p ≠ q, which gives τ = 4 as we need.
- **Setup (1.15)–(1.16).** The forms are "L_i(x) = a_i x + b_i (1 ≤ i ≤ k), a_i, b_i ∈ ℤ, a_i > 0", "an admissible k-tuple of distinct linear forms". Admissible means that for every prime p there is x_p with p ∤ ∏(a_i x_p + b_i). Nothing requires equal leading coefficients.
- **Theorem 2.** "Let {L₁(n), L₂(n), L₃(n)} be an admissible triplet of linear forms." Then two of them are both E₂-numbers for infinitely many n, "all the prime factors of which exceed n^{1/144}". The proof's parameters are k = 3, B = 4, η = 1/144 and P(x) = 1 + 6x. The positivity constant J recomputes to 0.00016493, matching the printed value.
- **Section 3's normalization** is a substitution n → An + B inside the proof, not a hypothesis.
- **Our triple** is distinct and has no fixed prime divisor. We checked p = 2, 3, 5, 7, 11 and 13; for p > 3 this is automatic by (3.1).

1. **Count.** We claim ≫ M/(log M)^{21+ε} (section above). Is a sharper count, like M/(log M)³, standard from the GPY weights?
2. **Prior art.** Is the statement folklore or already known? A deeper search on 2026-12-26 checked OEIS (A064180 and A076624 are different questions), arXiv 2602.20808 (n + s(n) = the next square; different) and web searches for "n + d(n)" and "n + τ(n)" squares. We did not find it.
