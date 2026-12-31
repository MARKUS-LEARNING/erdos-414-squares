# Squares on the orbit of 1 under n ↦ n + τ(n) (Erdős Problem 414)

Spiro's map is h(n) = n + τ(n), where τ(n) is the number of divisors of n. [Erdős Problem 414](https://www.erdosproblems.com/414) asks whether any two orbits eventually meet. A key open step, the "square-hitting" question, asks whether the orbit of 1 (OEIS A064491) lands on infinitely many perfect squares. τ(n) is odd only when n is a square, so the orbit's parity can change only at squares.

**Current status, 31 December 2026.** Universal merging, infinitely many squares on the orbit of 1 and the leading constant 2 for active deficits remain open here. The orbit census records 23 squares below 10¹³. The [consolidated assessment](docs/STATUS_2026-12-29_414.md) gives the prior-art comparison, including the stronger first-moment claims of Hyp6666.

**Orbit-specific progress.** See [square recurrence and doubling](theory/orbit_tail.md) for the strengthened necessary condition for universal merging, the paired-square criterion and an exploratory replay of all 11 completed odd stretches following even squares. The remaining question is whether the orbit produces unboundedly many such pairs or hits squares in another way.

**Corrections.** The original square-shift lower proof is withdrawn. The [exact-pattern candidate](theory/square_shift_patterns.md) proposes a lower bound of X(log X)^{2√2−2}. Its finite counting lemmas are in [SquareShift.lean](lean/E414/SquareShift.lean). The sieve and asymptotic estimates remain informal. See the [review ledger](corrections/2026-12-31_review.md) for the depth repairs and the limits of the parity and P53 conclusions.

The results table below is a historical record. Current corrections and priority assessments above take precedence.

Reading order: [`theory/README.md`](theory/README.md). Track B in one file: [`theory/exit_sets_note.md`](theory/exit_sets_note.md). Program guide: [`code/README.md`](code/README.md).

Every claim carries one status label:
- **Known**: in the literature. The source is cited.
- **Formalized**: checked by Lean 4 with Mathlib, no `sorry`, standard axioms only.
- **Proved (informal)**: a written argument, not machine-checked.
- **Observed**: seen in computed data up to the stated bound.
- **Conjectured**: a precise statement that fits the data.
- **Heuristic**: a model-based estimate, not a consequence of the data.

## Historical results through December 22

| Claim | Status |
|---|---|
| For odd m, h(2m) = 2h(m). The class n ≡ 2 (mod 4) (the "highway" H) is closed under h, except at n = 2s² with s odd. | Known ([Hyp6666/erdos-414-spiro](https://github.com/Hyp6666/erdos-414-spiro)); independently **Formalized** here |
| `highway_exit`: if an orbit term is ≡ 2 (mod 4) and a later term is a square, some term in between equals 2s² with s odd. | **Formalized** (`lean/E414/Highway.lean`) |
| The orbit of 1 hits exactly 21 squares below 10¹² (none in 4.58·10¹¹–10¹²). Their roots are 1, 2, 3, 8, 9, 28, 39, 172, 185, 364, 369, 2236, 2253, 3936, 3943, 17320, 17323, 43002, 43005, 676284, 676289. After 1 they come in pairs, an even square and then an odd one. The newest pair exits at 2s² with s = 478205 and gap 4606. | Observed (orb3). The newest pair's local path was re-walked with sympy, and 241 random checkpoint segments were re-walked by factorization; the full prefix is not yet independently re-walked |
| The orbit sits almost entirely on H, with visit density ρ_H ≈ c/ln X, c ≈ 3.6 (10⁷–10¹⁰). | Observed |
| An even square k² is reachable only on a short excursion that starts at 2s², so k² − 2s² must be small (≥ 6 and ≡ 2 mod 4), which forces k/s ≈ √2. Of 1,887 excursions below 1.1·10⁹, 63 had an even square in range and 8 hit it. | Observed. We found no earlier source (see "Novelty") |
| **Conjecture A.** If Q(X) is the number of squares on the orbit of 1 below X, then Q(X) = Θ(log X), with heuristic constant 12/(π²√2) ≈ 0.86 (uniform 2-adic weights). | Conjectured. Evidence is weak: Q = 17, 19, 21 at 1.1·10⁹, 1.1·10¹⁰, 10¹² (Q/ln X ≈ 0.76). Pre-registered P24 refuted one ingredient of the heuristic: the even-step count grows with slope ≈ 0.50 in ln X, not 4/π² (`predictions/RESULT_2026-12-21_p24.md`). The constant 0.86 is therefore only a heuristic |
| Exact return criterion. For n = 2ᵃu (a ≥ 2, u odd), h(n) ≡ 2 (mod 4) iff (a+1)τ(u) ≡ 2 (mod 4). So: a ≡ 3 (mod 4) means return is impossible; a ≡ 1 (mod 4) (a ≥ 5) means return iff u is a square (e.g. 32 → 38); a even means return iff τ(u) ≡ 2 (mod 4). | **Formalized** (`highway_return_iff`, `_a3`, `_a1`, `_even`) |
| A 2-adic trap: excursions entering at 0 (mod 8) (τ(s²) ≡ 3 mod 4) run longer, because they spend many steps at odd v₂(n), where return to H is impossible (a ≡ 3 mod 4) or needs a square odd part (a ≡ 1 mod 4). A 3-adic bias: 38.9% of highway halves are ≡ 0 (mod 3). | Observed; heuristic model by Jordan |
| *Correction (20 Dec 2026):* an earlier version said steps at odd v₂ "cannot return to H". That is false: 18 → 24 → 32 → 38 returns from a = 5. Thanks to Jordan for the counterexample. | — |

### Annular track (Li's framework: collapse depth d(k))

| Claim | Status |
|---|---|
| Parity freeze: in a window with no feeders of squares, orbits keep their parity, and orbits of opposite parity never meet. | **Formalized** (`lean/E414/Collapse.lean`) |
| Bridge: if k², …, (k+m−1)² have no feeders, then Li's frontier satisfies \|W_{k,s}\| ≥ 2 for s < m, so d(k) ≥ m. | **Formalized** (`frontier_two_le`, `lean/E414/AnnularDynamics.lean`) |
| Every feeder offset d = τ(n) of a square is even. | **Formalized** (`feeder_offset_even`, `lean/E414/Feeders.lean`) |
| Kill lemma: if v_q(N) = ℓ − 1 and ℓ ∤ d, then τ(N) ≠ d. | **Formalized** (`lean/E414/Kill.lean`) |
| B2 elementary core (Hensel + CRT finite-offset avoidance) and B2 ⇒ D, with the Henriot/Shiu moment bound as the named hypothesis `TailHyp`. | **Formalized** modulo `TailHyp` (`lean/E414/Avoidance.lean`); `TailHyp` itself is Proved (informal), audit open |
| Exceptional-square kill, coincidence classification (decoupling), Regime 2 prime-power lemma. | **Formalized** (`lean/E414/Exceptional.lean`); analytic inputs listed in `theory/B2_ledger.md` |
| Diagonal kills: runs of (log X)^{1/2−ε} feederless squares (B2½), so d(k) ≥ (log k)^{1/2−ε} infinitely often. | Kill mechanism **Formalized** (`lean/E414/Diagonal.lean`); theorem **Proved (informal), candidate** (`theory/B2_half.md`), same analytic inputs as B2 |
| Averaging over CRT-prime choices removes the 1/2 barrier: runs of (log X)^{1−ε} (B2₁), so d(k) ≥ (log k)^{1−ε} infinitely often. | **Proved (informal), candidate** (`theory/B2_one.md`); same analytic inputs |
| **Near-log depth (candidate main result):** d(k) ≥ log k·exp(−A·log log k/log log log k) for infinitely many k, i.e. (log k)^{1−o(1)}. It does **not** give d(k) ≍ log k and does not solve Erdős #414. | **Proved (informal), candidate. Not expert-reviewed.** Proof: `theory/D_proof_v2.md` + `theory/D_near_log.md` + `theory/D_endpoint_chain.md` (endpoint chain, uniform Lemma P′); LaTeX draft `paper/depth.tex`. Corrections: `corrections/2026-12-2*` |
| — its counting, root, divisor, averaging and kill lemmas (F1–F13, class-refined count, `rhoClass_mul_le`) | **Formalized** (`lean/E414/*.lean`, CI checks no `sorry` and axioms) |
| — its analytic assembly (layer-cake sums, Mertens/Chebyshev/Stirling, Lemma P′, Lemma S, modulus size, the 2-adic root bound) | **Proved (informal) only**; expert checklist in `theory/D_proof_v2.md` §8 and `theory/D_endpoint_chain.md` |
| **Theorem B2 (candidate):** for every m, infinitely many runs of m consecutive feederless squares exist; hence limsup d(k) = ∞. | **Proved (informal), under audit.** See `theory/B2_feederless_runs.md` and `theory/B2_quantitative.md` (merged via PR #1, 2026-12-20). It relied on Li Prop 8.4 (erratum-corrected Henriot) and Shiu 1980; superseded by the elementary near-log proof above. **Not expert-reviewed** |
| **Li's exit sets grow:** \|E_k\| → ∞ for almost all k, so Σ_{k≤K}\|E_k\| ≠ O(K) (Li 2606.17926 Remark 8.25 left the linear bound open); quantitatively Σ\|E_k\| ≥ K(log K)^{log 2−o(1)} (exponent superseded by the next row). | Core 2-adic lemmas **Formalized** (`lean/E414/ExitSets.lean`); theorems **Proved (informal)** (`theory/exit_sets_grow.md`). Qualitative version was outlined first in [trureturing#25602](https://github.com/the-omega-institute/trureturing/issues/25602) (2 Nov 2026). Not expert-reviewed |
| **Exit sets at Li's K log K scale (candidate):** Σ_{k≤K}\|E_k\| ≥ K(log K)^{1−o(1)}, via an exponentially tilted large-deviation bound for the number of simple prime factors of k²−j. | Counting core **Formalized** (`lean/E414/SimpleDiv.lean`); theorem **Proved (informal)** (`theory/exit_sets_large_deviation.md`; T2 endpoint corrected in `corrections/2026-12-21_T2-endpoint.md`, found by Jordan); tilted moments **Observed** to match the model (K=2·10⁶). Pre-registered P25 (mechanism at k ~ 10⁶): V = 3, 4 passed, V = 5 failed in the predicted direction (independence overstates the variance of ω*; the proof uses only small primes and is unaffected). We did not find it elsewhere. Not expert-reviewed |
| **Upper bound at the same scale (candidate):** Σ_{k≤K}a_k ≪_δ K(log K)^{1+δ}, so Σ\|E_k\| = K(log K)^{1+o(1)} and Σa_k = K(log K)^{1+o(1)} (Li proved (log K)³ unconditionally and (log K)² conditionally). | **Proved (informal), candidate** (`theory/active_deficits_upper.md`); elementary inputs plus Siegel–Walfisz. We did not find it elsewhere. Not expert-reviewed |
| **Explicit lower bounds (candidate, 2026-12-22):** Σa_k ≫ K log K/log log K and Σ\|E_k\| ≫ K log K/(log log K)^{3/2}; with Theorem 4′ the order of Σa_k is fixed up to (log log K)². | **Proved (informal), candidate** (`theory/exit_sets_kubilius.md`); method credited to the Kubilius model (Gorodetsky arXiv 2608.14190). Pre-registered P34 passed 3 of 4. Not expert-reviewed |
| **Sharper upper bound (candidate):** Σa_k ≪ K log K·log log K (Theorem 4′). | **Proved (informal), candidate** (`theory/active_deficits_loglog.md`); averages L(1,χ_j) over j (Pólya–Vinogradov) instead of using a pointwise bound. Not expert-reviewed |
| **Mean of a_k, square shifts:** a no-fit model (k²−s² as two independent numbers of size k, exact local law at p ≤ 200) predicts the mean number of active square shifts. | **Observed** (P29, fresh window k ∈ (8·10⁶, 8.01·10⁶]: 10.724 predicted, 10.730 observed). The non-square part of the same model fails by 0.20, a gap that grows with k (`predictions/RESULT_2026-12-21_p29.md`) |
| **Mean of a_k, full model:** exact local law for p ≤ √k (Kubilius), generic beyond; square shifts as two factors. | **Observed** (P30, fresh window k ≈ 3·10⁷: predicted 37.349, observed 37.290; all four predictions pass) |
| **Track C, the orbit-gap race:** d′ = \|d − τ(x)\|; the race ends iff the orbits meet. | **Known** (Li §9, Lemma 9.1); **Formalized** in `lean/E414/Race.lean`. See `theory/orbit_gap_dynamics.md` |
| About 34% of squares have no feeder; runs of feederless squares look geometric (ratio about ⅓), longest run 11 for j ≤ 10⁶; feeder counts depend strongly on j mod 120. | Observed (pre-registered P8–P12 passed; two independent programs) |
| 99.77% of feeder offsets are 5-smooth. | Observed (j ∈ [5·10⁵, 5.4·10⁵]) |
| Collapse depth to k ≤ 2·10⁵: mean 16.98 on (10⁵, 2·10⁵]; max 141. | Observed (pre-registered P14–P17 passed) |

Pre-registered test (20 Dec 2026, before the run passed 1.5·10¹⁰): **Q(10¹²) ≈ 23.** Result: Q(10¹²) = 21, consistent only at the lower edge of the frozen rule; P4 and P6a missed (`predictions/RESULT_2026-12-21_orbit1e12.md`).

Full notes, tables and caveats: [NOTES.md](NOTES.md).

## Historical novelty search

We searched Li ([arXiv:2606.17926](https://arxiv.org/abs/2606.17926)), Mian–Siddique ([arXiv:2609.22298](https://arxiv.org/abs/2609.22298)), [Hyp6666/erdos-414-spiro](https://github.com/Hyp6666/erdos-414-spiro) (papers and Lean files), the erdosproblems.com page and forum, and general web search. None of them contains the √2 / 2s² excursion mechanism, the count of squares on the orbit of 1, Conjecture A, or the 2-adic and 3-adic statistics. That only means we did not find it.

For Tracks A and B we also read Li's §7–8 (Remarks 8.15, 8.25), Mian–Siddique's exit-set tables, Erdős–Hall 1980, Erdős–Sárközy–Pomerance 1985, Hildebrand–Tenenbaum, and searched GitHub issues. We found one overlap: the *qualitative* statement |E_k| → ∞ was outlined in [trureturing#25602](https://github.com/the-omega-institute/trureturing/issues/25602) (2 Nov 2026), and it is credited. We did not find the quantitative exponents (log 2, then 1 − o(1)) or the near-log depth bound elsewhere. No expert has reviewed this work. Corrections are welcome.

## Repository map

| Path | What it holds |
|---|---|
| `README.md` | This overview and the status of every claim |
| `NOTES.md` | The full research log, with tables, caveats and every correction |
| `MANIFEST.md` | How each data file was produced: exact command, bound, runtime, cross-check |
| `theory/` | Manuscripts. `theory/README.md` gives the reading order and lists which files are superseded |
| `lean/` | Lean 4 project (`lake build`). See `lean/README.md` for the theorem list |
| `predictions/` | **Frozen** pre-registrations plus `SHA256SUMS`. Never edited; they keep the file paths in use at freezing time (see `docs/PATHS.md`) |
| `corrections/` | Dated correction notes. Each points to what it corrects |
| `code/orbit/` | Orbit of 1: `orb3.c` (resumable sieve runner), `orb2.c`, `e414.c` (all-starts merge check), excursion tools, `verify.py`, `walk_check.py` |
| `code/feeders/` | Feeder counts: `feed2.c`, `feed3.c` (two independent sieves), `pycheck.py` (sympy cross-check), scoring and residue scripts, `taumax_cert.py` (divisor-record certificate) |
| `code/annular/` | `ann.c` (Li's frontier and collapse depth d(k)); `exitsets/` (exit sets, tilted-moment and P25 checks) |
| `code/regime3/` | Moment tests (P18–P22) and divisor-inequality checks behind Track A |
| `code/verification/` | `chainver.c`: re-walks orb3 checkpoints using factorization |
| `analysis/` | Scoring and near-miss scripts for the orbit pre-registration |
| `data/{orbit,feeders,annular,regime3,verification}/` | Outputs, one folder per track. Every file is listed in `MANIFEST.md` |
| `docs/` | `PATHS.md` (old to new paths), `archive/` (superseded bundles) |

## Reproduce and verify

- **C:** `gcc -O3 -fopenmp file.c -lm -lpthread`. Exact commands for every data file are in `MANIFEST.md`.
- **Lean:** toolchain `leanprover/lean4:v4.38.0-rc2`, Mathlib pinned to commit `cea72d4f`. Run `cd lean && lake exe cache get && lake build`. CI runs this on every push and checks that there is no `sorry`.
- **Pre-registrations:** `sha256sum -c predictions/SHA256SUMS`, run from the repository root. CI checks this too.
- **Excursion file format** (`data/orbit/excursions_*.txt`): one excursion per line, with columns `s, τ(s²) mod 4, entry mod 8, steps, N_even, N_odd-v2, N_odd-number, span, in-span, k mod 4, square hits`.

## Credits

Jordan ([MARKUS-LEARNING](https://github.com/MARKUS-LEARNING)) directed the project. Jordan derived the heuristic constant 12/(π²√2) and the 2-adic trap, 3-adic bias and v₂-contamination analyses, and corrected the target window and the Lean statement. Claude (Anthropic) wrote the computations, the novelty searches, the informal proofs and the Lean proofs.
