---
name: literature_check_2026-12-26
description: Ledger of our main #414 claims against the literature found on 2026-12-26
---
# Literature check of our results (2026-12-26)

**Bottom line.** Most of our analytic "candidate" theorems were already claimed, in equal or stronger
form, by the public repository **Hyp6666/erdos-414-spiro** (single commit dated 2026-11-28, preprint
`paper/main.tex` "November 28, 2026", notes in Chinese under `notes/`). Our earlier novelty checks read
only its README table and some Lean files, and missed `paper/frontiers.tex`, `notes/square-frontiers.md`
and `notes/square-barriers.md`. That was our error. The method behind our fed-squares theorem is also
Known from Goldston–Graham–Pintz–Yıldırım (IMRN 2011). The Hyp6666 work is unrefereed and states that
OpenAI Codex helped develop it, with "internal review" only. We have not audited its proofs line by line.

Label used below for their results: **Known (claimed, unrefereed)**, with the file. This is weaker than
"Known (refereed)" and stronger than "not found".

## Sources read (all fetched 2026-12-26)

| short name | source | date | what it contains |
|---|---|---|---|
| H66 | github.com/Hyp6666/erdos-414-spiro, commit 1c90a7e: `paper/main.tex`, `paper/frontiers.tex`, `notes/square-frontiers.md`, `notes/square-barriers.md`, `notes/CLOSEOUT.md`, `Spiro/SquareEntries.lean` | 2026-11-28 | Theorem "Square frontiers"; fed squares with τ ∈ {64, 256}; long runs of feederless squares; positive proportion of odd squares fed; R(N) < 0.742 log N |
| GGPY11 | Goldston, Graham, Pintz, Yıldırım, *Small gaps between almost primes, the parity problem, and some conjectures of Erdős on consecutive integers*, IMRN 2011 no. 7, 1439–1450; arXiv 0803.2636 | 2008/2011 | "Basic Theorem" for any admissible triple a_ix + b_i; relations + fixed multipliers give d(x) = d(x+1) = 24 |
| GGPPSY | Goldston, Graham, Panidapu, Pintz, Schettler, Yıldırım, part II, arXiv 2003.03661 (J. Number Theory 2020) | 2020 | "Adjoining primes" theorem: multiply relation coefficients by coprime integers, admissibility kept |
| Thorne | F. Thorne, *Bounded gaps between products of primes with applications to ideal class groups and elliptic curves*, IMRN 2008 | 2008 | E_r version of GGPY for admissible tuples |
| Szcz | E. Szczupak, Zenodo 10.5281/zenodo.22757690 | 2026-09-14 | mod-4 trap, h(2m) = 2g(m), exits at 2m²; merging to 10¹⁶; trajectory bound log Y + 2γ + o(1) |
| Muzz | research.muzz.in/n-plus-tau (draft) | 2026-11-01 | orbit census to 10⁹: odd-square and 2k² exits; orbit of 1 changes parity 10 times in [10⁴, 10⁹], always even square then odd square |
| EPAD | erdosproblemaday.com/report/414 | 2026-07 | all pairs ≤ 10¹⁰ coalesce; square-frontier lemma |
| OEIS | A165494–A165496 (H. van der Sanden) | 2009 | iterating from 2(2n−1)²; which exits start odd runs |
| Li | arXiv 2606.17926 v1 (only version) | 2026-06-16 | unchanged since our last check |
| Bouderbala | arXiv 2602.20808 | 2026 | Σ D(n + s(n)) with s(n) = distance to next square; not about our questions |

## Claim-by-claim ledger

| our claim (where) | our label before | what the literature says | label now |
|---|---|---|---|
| **L2: infinitely many n with n + τ(n) = □**, τ(n) ∈ {64, 256}, via GGPY on 2310x+61, 154x+3, 30x+1 (`fed_squares_note.md`, `FedGGPY.lean`) | Proved (informal), "not found" | H66 `notes/square-frontiers.md` §"无穷多个在两步内变偶的奇数起点" proves the same statement with the same τ values, triple 250t+59, 6750t+1609, 54t+13 with multipliers 27, 1, 125, and Lean file `Spiro/SquareEntries.lean` with GGPY as a hypothesis. Example t = 2: n = 228040137 = 3³·13·29·43·521, τ(n) = 64, n + 64 = 15101² (we rechecked with sympy). The multiplier method is GGPY11 / GGPPSY. | **Known (claimed, unrefereed: H66)**; method Known (GGPY11). Our version is an independent rediscovery. |
| Count of fed squares ≫ M/(log M)^21 (`fed_squares_note.md`) | Proved (informal), crude | H66 `square-frontiers.md` §"正比例的奇平方有一步前驱": a positive proportion (≥ cX) of odd roots S ∈ (X, 2X] have an odd non-square feeder. Much stronger. Agrees with our P37 data (mean feeder count ≈ 0.97 per random odd root). | Superseded (H66 claim, unrefereed) |
| **Theorem R / Corollary D**: runs of (log X)^{1−ε} consecutive feederless squares, so collapse depth d(k) ≥ (log k)^{1−ε} i.o. (`D_full_proof.md`, 2026-12-20) | Proved (informal), "not found" | H66 `notes/square-barriers.md` §"连续平方可以全部没有任何一步前驱": for 0 ≤ γ < θ < 1, at least X·exp(−(log X)^θ) odd s ∈ (X, 2X] have (s+i)² ∉ h(ℕ) for all i < (log X)^γ. Same strength, with a count. | **Known (claimed, unrefereed: H66)**; ours is independent. The link to Li's collapse depth (`frontier_two_le`) we did not see stated in H66. |
| **Theorem 5**: Σa_k ≫ K log K/log log K; **Theorem 4′**: Σa_k ≪ K log K log log K; **Theorem 3″**: Σ\|E_k\| ≫ K log K/log log K (`exit_sets_kubilius.md`, `exit_sets_reviewer_note.md`) | Proved (informal), candidates | H66 Theorem "Square frontiers" (`paper/main.tex`, proof in `paper/frontiers.tex`), with the same a_s and E_s as Li: X log X ≪ Σ_{X<s≤2X}\|E_s\| ≤ Σ a_s ≪ X log X, and ≥ c′X roots have \|E_s\| ≥ c log X. Tools: Tenenbaum's local upper bound for polynomial values (one and two polynomials), Tao–Teräväinen fundamental lemma, a large-sieve bound on quadratic character sums. | All three **superseded** (H66 claim, unrefereed). Our answer to Li Rem 8.25 is prior art. |
| **Conjecture E**: Σ\|E_k\| ≍ Σa_k (`conjecture_E_anatomy.md`, P34–P41) | Conjectured | Follows from the H66 Square-frontiers theorem (both sides ≍ X log X on dyadic ranges). Our pair-bound route asked for exactly the two-polynomial Tenenbaum bound that H66 uses. | **Known (claimed, unrefereed: H66)**. P38–P41 remain valid observations of the constants. |
| Σa_k ≈ 2K log K + (2γ − 2)K (NOTES §35) | Heuristic | H66 gives only the order. The constant 2 is not stated there. | Heuristic, still ours (not found elsewhere) |
| Highway H = {n ≡ 2 mod 4}, h(2m) = 2h(m), exits only at 2s² (`Highway.lean`) | Formalized; idea Known (H66) | Also Szcz (2026-09) and OEIS A165494–A165496 (2009). | Known; our Lean proof stands |
| Orbit of 1 hits squares in pairs (even square, then odd square) | Observed | Szcz lists the pairs below 10⁷; Muzz to 10⁹ (5 parity changes to odd in [10⁴, 10⁹]). | Known to 10⁹. Our census to 10¹² (21 squares) extends it: Observed, not found beyond 10⁹ |
| Pell-near exits: only exits with k² − 2s² small reach a square (NOTES F8) | Observed, "possibly new" | Muzz counts 2k² exits but does not mention √2 or Pell. H66 uses Pell counts only as an error-term tool. | Observed; we did not find it |
| Layer-2 worlds: odd squares are fed only from O; H feeds squares only via 2s² (`layer2_worlds.md`) | Proved (informal), elementary | Muzz: every odd-square exit, doubled, is an exit of the 2 mod 4 pool (1810/1810). Szcz: conjugacy h(2m) = 2g(m). | Elementary consequence of Known facts |
| Orbit τ excess 5.3% at 10¹³, residue-chain explanation (P34/P42) | Observed | H66 `notes/exits.md` studies the slow eigenvalues of a 2-adic transfer operator on old orbits; we did not compare it in detail. | Observed; possibly overlapping, not compared |
| Feeding.lean: #414 ⇒ infinitely many fed squares | Formalized | H66 has related Lean reductions (`Dilations.lean`, `EvenSquares.lean`); this exact implication we did not see. | Formalized; elementary |

## What this changes

1. **The Goldston email.** Our 2026-12-26 request asked Goldston to check a result that H66 already
   states, with a method from his own 2011 paper. A short, honest follow-up crediting H66 and GGPY11
   would be right. That is an outside message, so it needs Jordan's go-ahead.
2. **Track B (exit sets) is closed as a source of new theorems** unless H66 contains an error. The useful
   next step there is an audit of `paper/frontiers.tex` (the two places to check first: Lemma "char",
   the e^{AM(j)} moment, and the use of Tenenbaum's Theorem 1 with polylog coefficients and k ≤ RL).
   A found gap would be a real contribution; a confirmation is still useful to Li and the forum.
3. **L2 and Theorem R are rediscoveries.** They stay in the repository as independent proofs and Lean
   checks, labelled as such.
4. **What is left that we did not find elsewhere:** the orbit-of-1 square census beyond 10⁹ (to 10¹²),
   the Pell-near structure of square-reaching exits, the leading constant 2 in Σa_k, the
   zero-parameter independence model for overshoot collisions (P41), and the residue-chain account of
   the orbit τ excess. All are Observed or Heuristic, not theorems.
5. **Process lesson.** Read the full text of every known competitor repository, including notes in
   other languages, before any novelty statement. Our 2026-12-20 check of H66 read only the README.

## What would change our mind
- H66's frontier proof has a gap that cannot be repaired: then Theorems 5, 4′, 3″ regain their status
  as the best proved bounds (still unreviewed).
- A dated earlier source for the Pell-near exit structure or the 10¹² census: then those are Known too.
