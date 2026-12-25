# Almost-all merging needs infinitely many fed squares (2026-12-25)

Status labels as in the project rules. Map h(n) = n + τ(n).

## 1. The reduction (Formalized)
A square m is **fed** if m = h(n) for some n. Let F be the set of fed squares (blueprint L2: is F infinite?).

* `fed_squares_infinite_of_hits` (lean/E414/Feeding.lean): suppose infinitely many starts n reach a square after at least one step. Then F is infinite.
  Proof: h never decreases n, so every such n is at most the first fed square on its orbit. If F were finite and bounded by B, all those n would be ≤ B.
* `fed_squares_infinite_of_414`: Erdős #414 implies that F is infinite. This goes through `necessary_square_hitting`: either every odd orbit or every even orbit hits a square. The starts n ≡ 3 (mod 4), or n ≡ 2 (mod 4), are never squares themselves, so the hit comes after at least one step.
* Axioms: propext, Classical.choice, Quot.sound only.

**Consequence.** Blueprint L3 ⇒ L2, L4 ⇒ L2 and L6 (#414) ⇒ L2. Here L3 is "a positive lower log-density of odd n hit a square" and L4 is "almost all n merge with the orbit of 1". Every route to the almost-all target therefore passes through L2. This holds in any density, logarithmic or natural. L2 is the bottleneck of the whole ladder, not a side question.

## 2. Routes to L2 we checked (all dead or blocked)
- **Fixed overshoot j.** τ(m² − j) = j for infinitely many m. Two cases (Heuristic):
  - j = 2 is Bunyakovsky for m² − 2.
  - j = 2^r needs m² − j to have one of a few exact factorization shapes, for example pqr when j = 8. Exact-shape counts for values of a quadratic polynomial are parity-blocked: Iwaniec gets P₂ for m² + 1, not exactly pq.
- **Odd j: impossible beyond small m (Proved (informal)).** If τ(N) is odd then N = s² is a square. Then j = m² − s² ≥ 2s + 1, while τ(s²) = s^{o(1)}. This includes every attempt through Pythagorean triples.
- **j = c², N = (m − c)(m + c).** This needs τ(a)·τ(a + 2c) = c² with exact values at a shift. That is again a twin-type problem, and parity-blocked for fixed c.
- **Two-variable prime families (Friedlander–Iwaniec style).** The equation N + τ(N) = m² ties the shift to τ(N). We found no parametrization in which τ(N) is a polynomial in a second free variable, so the x² + y⁴ technology does not apply directly.

## 3. The one route not yet ruled out (Heuristic, untested)
Heath-Brown (1984) proved τ(n) = τ(n+1) infinitely often despite the parity barrier. The trick: one does not need an exact shape, only a coincidence among a few sieve shapes, forced by counting (after Spiro's τ(n) = τ(n+5040)).

For L2 the analogue lets j range over a small set of values tied to shapes:
- j ∈ {2τ(a), 4τ(a), 8τ(a)};
- N_j = m² − j = a·P_j with Ω(P_j) ∈ {1, 2, 3}.

We need one j with Ω(P_j) = log₂(j/τ(a)). Unlike τ(n) = τ(n+1), the target is fixed, not symmetric, so a plain pigeonhole does not close it. Whether a chain or weighting argument in Heath-Brown's style does is open to us. This is the question to put to an analytic number theorist, together with the parity question in blueprint §5.

**What would change our mind.** A proof that every sieve-weight configuration consistent with the parity barrier allows Ω(P_j) ≠ log₂(j/τ(a)) for all j would show this route is dead too. A literature hit on τ(f(m) − j) = j or n + τ(n) = □ would make L2 Known.

## 4. Literature check (2026-12-25)
Searches for "n + d(n) perfect square", "n + τ(n) square infinitely many" and Heath-Brown-type results for polynomial values found nothing on L2 (we did not find it). Erdős 1985 (Rényi archive, "Some problems and results in number theory") discusses d(n) = d(n+1), not n + d(n).
