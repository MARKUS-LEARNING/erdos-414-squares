# Track C: the orbit-gap (lower-runner race) process (2026-12-21)

Proposed by Jordan's review of ab45d0b (21 Dec, 07:01 UTC). This note records:
- what is already **Known**, with citations;
- what we checked and **Formalized**;
- what is genuinely open.

The main finding: the recurrence itself is not new. It is Li's "lower-runner race".

## 1. Definitions
Let h(n) = n + τ(n). Take two orbits with current values x < y. Advance the lower one, then reorder. The gap d = y − x evolves by

  d′ = |d − τ(x)|.

The race stops exactly when τ(x) = d.

## 2. Known results (with sources)
| statement | status | source |
|---|---|---|
| The gap recurrence d′ = \|d − τ(x)\|, with next lower value x + min(d, τ(x)) | **Known** | Li, arXiv 2606.17926, §9, eqs (9.1)–(9.2) |
| The race terminates iff the two orbits coalesce | **Known**; now **Formalized** (`lean/E414/Race.lean`, `race_terminates_iff`, inputs a, b ≥ 1) | Li, Lemma 9.1 |
| Lower values in a non-terminating race increase strictly and without bound | **Known** | Li, Lemma 10.5 |
| A non-coalescing race has unbounded gaps, and gaps > G recur within explicit primorial time | **Known** | Li, Theorem 10.6 and Corollaries 10.7–10.8 |
| h(n) ≡ n + 1[n square] (mod 2), so opposite-parity orbits can meet only after a square | **Known** | Li, Props 6.1–6.2. Mian–Siddique 2609.22298 have the one-step form in Lean (`h_eq_of_parity`, `h_ne_of_parity_square`) |
| New gap parity: d′ ≡ d + τ(x) (mod 2) | elementary; **Formalized** (`race_gap_parity`) | (parity of τ: Mian–Siddique `odd_card_divisors_iff`; our `card_divisors_eq` in Highway.lean) |
| A square gate 0 ∈ U_k forces τ((k+1)² − j) = j; for j = 2 this means primes of the form X² − 2 (Bunyakovsky) | **Known** | Li, Prop 12.3 and Remarks 12.4–12.5 |
| 0 ∈ E_k ⇔ k² has a feeder, i.e. some n with h(n) = k² | elementary (τ(n) ≤ 2√n rules out feeders further below) | our Track A uses this; Li §12 |

**Correction to the review.** Jordan's items 1 and 2 (the Lean equivalence and the parity lemmas) are already in the literature. They were stated as new targets, but they are Li §9 and Prop 6.1–6.2. We have now formalized them anyway, so the repository is self-contained. "Exact feeder counts" is also not a new track here: Track A has counted feeders since 20 Dec (`code/feeders/`, feed3.c sieve), and Li's Prop 12.3 shows the j = 2 case is Bunyakovsky-hard.

The rest of the review is correct:
- the recurrence is exact;
- after a crossing the gap is τ(x) − d < τ(x);
- the parity transition happens only at squares;
- Track B on its own cannot give coalescence. Li Remark 8.34 and Remark 12.5 say the same.

## 3. Exploratory data (not pre-registered)
`code/race/race_stats.c` raced 20 000 random pairs from [10⁶, 2·10⁶] (seed 29, exact τ sieve to 6·10⁷); `data/race/`. All pairs merged, after a mean of 21 481 race moves.

- **Odd gaps dominate.** Odd gaps account for about 98% of race moves (for example 5.0·10⁶ moves at d = 1, against 5.5·10⁴ at d = 2). An odd gap can close only when the lower runner lands on a square. So the race spends most of its time in the opposite-parity state, waiting for a square. This is the parity obstruction (Li 6.2) seen quantitatively.
- **Even gaps have a 2-adic gate.** The conditional hit rate P(τ(z) = d | gap d), compared with the generic rate P(τ(n) = d), is:
  - for d ≡ 2 (mod 4): 0.02–0.6× generic (d = 2: 0.017×);
  - for d ≡ 0 (mod 8): ≈ 0.8–2.5× generic (d = 8: 1.34×; d = 16: 2.46×).
  - The likely cause: even orbit values lie mostly on n ≡ 2 (mod 4), where τ(n) = 2τ(n/2) with n/2 odd. Then 4 | τ(n) unless n/2 is a square (the highway lemma, `Highway.lean`).
  - **Heuristic:** for a non-square merge the gap must be ≡ 0 (mod 4).

These numbers answer Jordan's question A in its first form: orbit-conditioned divisor statistics are very far from generic. The difference is almost entirely parity and 2-adic structure (Observed, this sample).

## 4. What is open, and plausible next targets
1. **Time in the odd state.** Model the race as alternating between an even-gap phase and an odd-gap phase, which ends at a square. The odd phase lasts about the square-waiting time, which our Track A/orbit data measure as roughly the excursion length from 2s². A testable prediction: the race length should be dominated by the waiting time for a square, scaling with √z (the square spacing) times the highway exit rate. Not yet formulated precisely.
2. **The square-gate problem** (Li 12.3–12.5) is the real obstruction. Any proof must produce exact divisor equations τ(k² − j) = j, which are Bunyakovsky-type for small j, *and* show the race reaches them. Unconditional lower bounds for F(K) = Σ_k #{j : τ(k² − j) = j} need exact counts of ω on the values of k² − 2^r. Those meet the parity problem of sieve theory: Σ(−1)^{ω(k²−a)} = o(K) is a Chowla-type conjecture for polynomials. *We expect any F(K) ≫ K theorem to be at least this hard.* (Heuristic; this is the point to put to an expert.)
3. **The Li(x) clock** (Jordan's item D). Two observations:
   - Once two orbits merge, their clock offsets differ by a fixed constant, so the comparison is only meaningful before the merge.
   - The orbit's mean τ is not the generic log n, because of the 2-adic highway.
   It is still a cheap experiment; it is not run yet.

## 5. Recommendation
Do not present Track C as a new formulation: it is Li's §9–12. Its value here is as the place where the parity and square-gate obstruction becomes quantitative. The most promising concrete object is the **odd-phase length** (item 1). It connects to our orbit and square-landing data, and it can be predicted and tested.
