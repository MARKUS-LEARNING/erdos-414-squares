# Blueprint: what a full solution of Erdős #414 must contain (2026-12-21)

Written at Jordan's request ("imagine 414 solved"). Every line carries a status label. "Ours" means it is in this repository.

## 0. The problem, and exact reformulations
For h(n) = n + τ(n), do any two forward orbits meet?
- **Known** (Li 2606.17926, Prop 11.1). The answer is yes iff n ∼ n+1 for every n, iff every n merges with the orbit of 1.
- **Known** (Li §9, Lemma 9.1; **Formalized** in `Race.lean`). The answer is yes iff every lower-runner race ends, where the gap evolves by d′ = |d − τ(x)|.
- **Known** (Mian–Siddique 2609.22298). Every pair below 10⁸ merges; this is kernel-certified.

## 1. The structure any proof must handle: three 2-adic worlds
Split ℕ into three worlds:
- **O**: the odd numbers;
- **H**: n ≡ 2 (mod 4), "the highway";
- **Z**: n ≡ 0 (mod 4).

| fact | status |
|---|---|
| On H, h(2m) = 2h(m) for odd non-square m. So **H is a copy of O, scaled by 2** | **Known** (Hyp6666 repository); ours: `Highway.lean`, **Formalized** |
| H → Z happens exactly at n = 2s² with s odd, which is when the shadow odd orbit m hits the square s² | ours, `highway_exit`, **Formalized** |
| O → H or Z, and Z → O, happen exactly at squares (τ is odd only on squares) | **Known** (Li Prop 6.1) |
| Z → H happens exactly when τ(n) ≡ 2 (mod 4), i.e. n = p^e·t² with e ≡ 1 (mod 4). These gates are *not* sparse: density about 1/log n, like the primes | elementary; ours, **Observed**: 1032 of 1032 Z→H gates on the orbit of 1 up to 3·10⁸ have this form (`code/race/gates.c`). Lean pending |

**The orbit of 1 up to 3·10⁸** (Observed, `data/race/gates_orbit1_3e8.txt`):
- 13.9·10⁶ steps on H, 2·10⁴ on Z, 1.6·10⁴ on O;
- 1037 exits H → Z (about 1/6 of the available 2s² gates), each followed by a quick return Z → H, about 19 steps on average;
- only 16 true square gates in total (8 entries into O and 8 exits from it).

**Picture:** the orbit of 1 is, almost all the time, twice an odd orbit. Literal squares are rare events.

## 2. What a complete proof must contain
- **(C1) Merging inside a world.** Two orbits that stay in the same world must eventually meet, so a race with even gap must end. This needs exact equations τ(z) = d along the race. **Open.**
- **(C2) Passing the gates.**
  - **Proposition (elementary; ours, **Formalized**: `Worlds.lean`, `necessary_square_hitting`).** If #414 is true, then *every odd orbit hits a square* or *every even orbit hits a square*.
  - *Proof.* An odd orbit that never hits a square stays odd forever, and an even orbit that never hits a square stays even forever (Li 6.1). Such a pair can never meet. ∎
  - So any proof must contain an unconditional theorem of the form "every orbit in a whole class lands exactly on a square". **Open.** This is the core obstruction.
- **(C3) Feeders must exist.** (C2) needs infinitely many squares that can be landed on, i.e. infinitely many n with n + τ(n) = □. Precisely: F(K) := #{(k, j) : τ(k² − j) = j, k ≤ K} → ∞. (Squares with a feeder below k² − 2k + 2 are impossible, since τ(n) ≤ 2√n.)
  - **Status: open, as far as we found.** We did not find a proof or a reference.
  - Every construction we tried reduces either to prime values of an irreducible quadratic (Bunyakovsky), such as s² − 2 or 7u² + 2u − 1, or to "exactly two prime factors" of quadratic values.
  - Sieve theory gives only "at most two": Lemke Oliver, *Almost-primes represented by quadratic polynomials*, Acta Arith. (2012), Thm 1; PDF at lemkeoliver.github.io/papers/04-Quadratic.pdf gives squarefree P₂ values infinitely often, and P₂ cannot tell τ = 2 from τ = 4. That is the **parity barrier**.
  - Heuristically, F(K) ≍ K. For example, the 74 odd squares in [10¹⁰, 10¹⁰ + 3·10⁷] have exactly 74 even-offset feeders between them, a mean of 1.00. This was an exploratory run of `p31.c`.

### Answer to "does the square gate really need primes of X² − 2?"
No. Li's j = 2 is only the simplest offset. Averaging over all offsets j removes any dependence on a single polynomial: the heuristic count of feeders is about 1 per square. **But** every way we found to *prove* even one infinite family of feeders still meets the parity barrier, because τ(m) = j needs an *exact* count of prime factors. Our Track B theorems control inequalities, τ ≥ j, which is the parity-free side. Equality is the parity side.

**Hardest obstruction, in one line:** proving that a deterministic orbit lands *exactly* on a sparse set (squares) needs *lower bounds* for exact divisor equations. That is parity-type information, and current sieve methods cannot supply it.

## 3. An intermediate theorem: "almost all n merge with the orbit of 1"
- **Novelty.** We did not find this, or any density statement about merging, in Li, Mian–Siddique, the erdosproblems.com page or a web search. Tao's almost-all Collatz theorem (arXiv 1909.03562) is the model.
- **Evidence for the key hypothesis (T).** P32 (pre-registered, 400 independent odd orbits at 10¹¹): landing rate on squares = 0.949 ± 0.048 of the renewal prediction 2F(s)/μ_orb (Observed).
- **It does not avoid the gates.** Half of all n are odd, and the orbit of 1 is almost never odd. So almost every odd n must hit a square: an *averaged* gate theorem.
- **What averaging buys (Proved (informal), elementary).** The odd numbers whose odd orbits first reach the odd square s² form disjoint sets B(s), the odd backward trees. So
  "almost all odd n hit a square" ⇔ Σ_s |B(s) ∩ [X, 2X]| ~ X/2.
  Double counting shows that the average backward-tree mass of a point is H/μ, where μ is the mean step. The theorem therefore becomes: **feeders of squares carry typical backward-tree mass.** This is a *renewal theorem for the h-flow, averaged over starting points.*
- **Which tools could reach it.**
  1. Local-law models of τ near squares. P29 and P30 show that these predict divisor statistics near squares to within 0.06 at k ≈ 3·10⁷ (Observed). This supplies the heuristic constant.
  2. Kubilius/Turán–Kubilius for bounded numbers of steps.
  3. For the lower bounds the parity barrier blocks, the most plausible tool is the **entropy-decrement method in logarithmic density** (Tao 2016, two-point log-Chowla; Tao–Teräväinen). The *log-density* version of "almost all" is the realistic first target.
- **The C1 part.** Merging inside a world needs P(τ(z) = d) along races. For a uniformly random starting point this probability is known (Sathe–Selberg for integers). After several steps it needs joint exact values at shifts, which includes twin-prime-type cases. Here too, logarithmic averaging is the known way past the obstruction.

## 4. A ladder of theorems, easiest first
| # | statement | status | role |
|---|---|---|---|
| L0 | race equivalence, gap parity | **Formalized** (Race.lean) | foundation |
| L1 | world structure: H = 2·O, gate shapes, the necessary condition (C2) | Known/ours; **Formalized**: H = 2·O, H→Z at 2s², Z→H criterion (`highway_return_*`), necessary condition (C2) | foundation |
| L2 | F(K) → ∞ (infinitely many n with n + τ(n) = □) | **open**, parity-adjacent | the smallest *necessary* arithmetic statement; publishable on its own |
| L3 | a positive lower log-density of odd n whose orbit hits a square | open | first averaged gate theorem |
| L4 | almost all n, in log density, merge with the orbit of 1 | open | the "Tao-style" intermediate |
| L5 | every odd orbit hits a square, or every even orbit does | open | necessary for #414 |
| L6 | #414 | open | |

## 5. Recommendation
1. Do L1 in Lean now: the gate shapes and the necessary condition.
2. Put L2 and the parity question in front of an analytic number theorist. It is the cleanest open necessary statement we know of. A proof that it is parity-blocked would also be valuable.
3. Start L3/L4 as a *conditional* programme first: state precisely which correlation estimate, a log-averaged two-point exact-value statement, would imply almost-all merging. Then check whether entropy-decrement methods supply it.

Nothing here is a proof of #414. Every "open" above is open as far as we found.
