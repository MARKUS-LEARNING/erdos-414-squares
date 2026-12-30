# Literature protocol (standing rule, Jordan, 2026-12-26)

**Rule.** Always do the most exhaustive search of existing literature possible, before starting a line of
work and again before any "we did not find it" statement. The aim is twofold: never duplicate work
unknowingly, and always check and build on existing work.

**Why.** On 2026-12-26 we found that our fed-squares theorem, Theorem R and the exit-set theorems were
already claimed in github.com/Hyp6666/erdos-414-spiro (2026-11-28). On 2026-12-20 we had read only that
repository's README. See `corrections/2026-12-26_prior-art-hyp6666.md`.

## Checklist (every item, every time)
1. **arXiv**: listing search and the full text of every hit.
2. **Web search**, in both standard and extended mode, by the mathematical object (for example
   "τ(s² − j)", "first landing points", "square frontiers"), not only by our own wording. Include
   non-English terms when a known source uses them (for example 平方, 前驱).
3. **erdosproblems.com**: the problem page and its forum thread.
4. **OEIS**: the sequence pages and their cross-references.
5. **Zenodo, research blogs, review sites**: erdosproblemaday.com, research.muzz.in, pith.science.
6. **GitHub**: search, then clone and read every known competitor repository **in full**: paper,
   notes (including those in other languages), Lean files and experiments.
7. **Citations**: follow the reference list of every hit one level down, and read the later papers
   of the authors of any method we use.
8. **Log** the search below: date, claim, sources read, outcome. Label prior art as Known (refereed)
   or Known (claimed, unrefereed).
9. **Build on it**: audit what we find, cite it, and extend it.

## Known #414 sources (re-check each time)
Li arXiv 2606.17926 · Mian–Siddique arXiv 2609.22298 · Hyp6666/erdos-414-spiro · Szczupak, Zenodo
10.5281/zenodo.22757690 · research.muzz.in/n-plus-tau · erdosproblemaday.com/report/414 ·
1337isnot1337/solved-conjectures issue 1206 · OEIS A064491, A165494–A165496 · GGPY IMRN 2011
(arXiv 0803.2636) and part II (arXiv 2003.03661).

## Log
| date | claim | sources read | outcome |
|---|---|---|---|
| 2026-12-26 | all main claims | everything in `theory/literature_check_2026-12-26.md` | most analytic claims are prior art (Hyp6666) |
| 2026-12-26 | Pell-near exits, landing, Conjecture A | Hyp6666 notes/exits.md (full), logarithmic-orbits.md headings, square-barriers.md; Szczupak Zenodo; research.muzz.in; OEIS A165494–A165496; web: divisors along Pell/Lucas sequences, n+τ(n) and Pell, equidistribution of s√2 along dynamical sequences | nothing on landings from Pell-near exits; the 2s² exit structure is Known (Szczupak, Hyp6666, OEIS) |
| 2026-12-27 | track audit (all open tracks) | H66 recheck (still commit 1c90a7e; CLOSEOUT.md, notes/README.md in full); GitHub repo search "erdos 414" → new: PatrickGartside/erdos-414 (read in full: orbit of 1 to 10⁹, nothing new), vibemathing/problem-um-ep-414-… (template, no claims); arXiv API (Li v1, Mian–Siddique unchanged; 2610.31832 unrelated); erdosproblemaday report; erdosproblems.com/414 (forum not readable by robots); web, standard + extended | no new prior art for the kept tracks (Σa constant, orbit-of-1 Pell landing); H66's R(N) < 0.742 log N added to the bar. See `docs/AUDIT_2026-12-27_tracks.md` |
| 2026-12-28 | constant C in Σa_k; square-shift term | H66 `paper/frontiers.tex`, `notes/square-frontiers.md` (order only, no constant); web (extended): crossing counts n + d(n) ≥ next square, averages of τ(n² − a) over n and a (Hooley 1963; arXiv 1611.10186, 1806.01404), Selberg–Delange for √τ; Henriot arXiv 1102.1643 (statement of Thm 3 read) | constant not found; square-shift term not found. Henriot Thm 3 used for Proposition S |
| 2026-12-29 | inputs for Conjecture C2 (τ just below squares, averaged over the shift) | web (extended): multiplicative functions in short intervals at squares / sparse points (Matomäki–Radziwiłł, arXiv 1501.04585, 2007.04290, 2607.15574); local laws and large deviations of ω(f(n)) (arXiv 2612.09605: finite-field polynomials only; 2511.15928 LSD for L-function products); averaged Chowla (arXiv 2609.14492) | no result of the strength needed: MR-type theorems are for almost all x, not for x restricted to squares; averaged Chowla/Bateman–Horn results need much longer shift ranges. Recorded as Hypothesis Λ_sq in `theory/C2_reduction.md` |
| 2026-12-29 (2) | parity workaround for k²−j; joint ω laws; explicit constants | web (extended/standard): "Bateman–Horn polynomial Chowla average constant term"; "joint distribution ω(n) ω(n+h) local law"; "divisor function quadratic polynomial averaged over h"; "explicit Shiu / Nair–Tenenbaum constants" | Found: **Pouly, Zenodo 10.5281/zenodo.25441689 (2026-12-20)**, Chowla averages for P(n)+h: cancellation needs H ≥ N^{d−1−o(1)}; trivial for polylog H (record summary read, PDF blocked: zenodo.org not allowed, fetch rate-limited). Browning–Sofos–Teräväinen 2212.10373 and Kravitz–Woo–Xu 2512.03292: all or two coefficients over huge boxes. Andreevski 2610.28328: joint local law Ω(n), Ω(n+1). Bordellès 2402.12333: explicit Shiu for intervals, astronomically large constants. None crosses the polylog-range parity wall. `theory/C2_next_steps_2026-12-29.md` |
| 2026-12-29 (3) | full read of Pouly (zenodo.org now allowed by Jordan) | zenodo.org/records/25441690 PDF: abstract, Thms 1.1–1.4, Cor 1.5, §1.3 | Thm 1.2 needs H ≥ N^{1−o(1)}. **Thm 1.3–1.4: the bound is sharp for pretend-λ signs, even under strong L-function bounds, so multiplicative methods cannot reach H ≤ N^{1−δ}.** A barrier for methods with free weights; not a disproof of I_sq. No mention of τ or #414. |
| 2026-12-29 (4) | recheck for the consolidated status | arXiv API (abs: Erdos AND divisor AND square, newest first); Hyp6666 repo | arXiv: nothing new since Li 2606.17926. **Hyp6666/erdos-414-spiro is gone** (raw/codeload 404); archival copy of commit 1c90a7e kept privately in project files with its SHA-256 |
| 2026-12-30 | issue 49: |U_k| ≤ 2 range, opposite parity, mod-4 mechanism, 0 ∈ U_k rate, odd-part walk exit rate | Li 2606.17926 (Thm 12.2, Cor 5.10, table k ≤ 12, read); Mian–Siddique 2609.22298 §6 + repo ibrahimmian36/hastatus (cloned, commit 8e2afa8; exitsets_k5000.jsonl compared); Hyp6666 archive 1c90a7e (square-frontiers.md, image-dynamics.md, SquareBarriers.lean); erdosproblemaday.com/report/414; arXiv API; web (extended, 2 queries) | |U_k| = 1 set Known to 5000 (M–S). The |U_k| ≤ 2 range beyond 2784, parity and mod-4 counts: not found before issue 49. H66's bounded-step separation does not conflict. See `predictions/RESULT_2026-12-30_p52_issue49.md` |
| 2026-12-30 (2) | parity-breaking methods that could reach k² − j (Λ_sq, I_sq) | web (standard + extended, 9 queries: Sawin–Shusterman polynomial Möbius; Siegel zeros + Chowla/polynomials; λ at polynomial arguments; almost primes near squares; parity breakthroughs 2025–26; Pellet/Conrad–Conrad–Gross; λ·e(α√n) sums; Chowla n²+1 2026; Bharadwaj–Rodgers); arXiv API abstracts: 2008.09905, 1808.04001, 2010.07924 (§1–2 read), 2105.14653, 2109.06291, 2409.10663, 2608.23500, 2310.19357, 2402.11884 (main theorems); Tao blog 2026-10-19 (Siegel-zero sketch) and 2024-08-19 (#385 and parity); github openai/math (codeload tarball, 796 preprint folders listed and grepped by title; read abstract + intro of: Ordinary two-point correlations (09-24), Prime predecessors with an even number of prime factors (09-17), Poisson–Dirichlet law for prime predecessors (09-24), Uniform exclusion of Landau–Siegel zeros (10-01), ERH for Dedekind zeta functions (12-11)) | All new parity results (claimed, unrefereed) are for two linear forms; none reaches a single quadratic. Nothing on #414 or n + τ(n) in the OpenAI titles. Single irreducible quadratic sign changes still open (Teräväinen Conj. 1.2). See `theory/parity_wall_methods_2026-12-30.md` |
| 2026-12-30 (3) | R2: transfer of the 2026 PD method for p − 1 to k² − j; Type II / level for quadratic values | openai/math PD paper (§1–3 in full, §4–8 statements/openings), companion "Weighted dilation graphs…" (outline), μ(p−1) paper intro; web (extended): level of distribution quadratic polynomials beyond 1/2; arXiv abstracts 1703.03197 (de la Bretèche–Drappeau), 2404.04239 (Pascadi: P⁺(n²+1) > n^{1.3}) | No Type II / parity result for a one-variable quadratic. Best beyond-level information reaches prime factors ≈ x^{0.65}. See `theory/R2_transfer_map_2026-12-30.md` |
