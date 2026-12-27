---
name: AUDIT_2026-12-27_tracks
description: Keep/cut/merge audit of every open track against the prior art (steps 1 and 2)
---
# Track audit, 2026-12-27: question the requirement, then delete

Asked by Jordan on 2026-12-27 ("Yes do 1 and 2 first"). This file does steps 1 and 2 of the
five-step engineering order (question the requirement, delete, optimize, accelerate, automate).
It **proposes** cuts. Nothing is deleted. Every file stays in the repository as the record; a cut
track only means "no new work, no new compute".

## Step 1. The requirement, restated

**Old requirement, as we were actually behaving:** add more results about #414 (more theorems,
more predictions, more compute).

**New requirement:** a result counts only if all three hold.

1. **True and checkable.** A proof (informal, labelled), a Lean 4 proof with no `sorry`, or a
   computation run twice by two methods against a frozen prediction that could have failed.
2. **Beyond the prior art.** Not already in the sources of the ledger
   (`theory/literature_check_2026-12-26.md`, plus the two new sources below), checked by the
   protocol in `docs/LITERATURE_PROTOCOL.md`.
3. **It moves a named open question.** Either #414 itself, or an open item that the prior art
   names as open. The best targets now are the ones the strongest prior source lists as its own
   frontier (Hyp6666 `notes/CLOSEOUT.md`, last paragraph; Li's remarks), or a bound it states that
   we could sharpen.

**The bar, concretely.** The strongest prior source, github.com/Hyp6666/erdos-414-spiro ("H66",
2026-11-28, unrefereed, Codex-assisted, unchanged since; rechecked today) already claims:
- Σ_{X<s≤2X}|E_s| ≍ Σa_s ≍ X log X (Li's exit sets; order of magnitude only);
- infinitely many n with n + τ(n) a square (L2), and a positive proportion of odd squares fed;
- long runs of feederless squares, (log X)^γ for every fixed γ < 1;
- R(N) < 0.742 log N for the number of merging classes meeting [1, N] (Li had log N);
- conditional coalescence theorems, and a truncated map T_P whose orbits all merge.

H66 names its own gap: orbits fixed **in advance** (for example the orbit of 1). Typical squares
have many entries, but nobody can show that a given old orbit enters them.

```
          what is known (proved, by someone)          what is open
  ┌──────────────────────────────────────────┐   ┌──────────────────────────┐
  │ order of Σ|E|, Σa  (H66)                 │   │ exact constant in Σa     │ ← we can attack
  │ L2 fed squares     (H66, GGPY method)    │   │ R(N) const 0.741 → less  │ ← H66's own bound
  │ feederless runs    (H66; ours too)       │   │ a FIXED orbit hits       │
  │ R(N) < 0.742 log N (H66)                 │   │   squares infinitely often│ ← data + heuristic only
  │ 2-adic trap, square pairs to 1e9         │   │ #414                     │
  │   (Szczupak, muzz, Gartside, OEIS)       │   └──────────────────────────┘
  └──────────────────────────────────────────┘
```

**What would change this requirement:** an error in H66's frontier proof (then our Track B
theorems are again the best proved bounds), or a refereed version of H66 that extends its claims.

## Literature search for this audit (protocol run, 2026-12-27)

| source | query or file | outcome |
|---|---|---|
| H66 repository | `git clone`, commit 1c90a7e (2026-11-28, still the only commit); read `notes/CLOSEOUT.md`, `notes/README.md` in full; headings and searches of `logarithmic-orbits.md`, `conditional-coalescence.md`, `exits.md`, `windows.md`, `primorial-cuts.md` | Unchanged. New for our ledger: R(N) < 0.742 log N; truncated-map coalescence; conditional theorems; the almost-all/log-density route is already worked there (`logarithmic-orbits.md`). No orbit-of-1 square count, no Pell landing, no constant in Σa. |
| GitHub search | `search/repositories` q = "erdos 414" | Two repositories not in our log: **PatrickGartside/erdos-414** (2026-11-21) and **vibemathing/problem-um-ep-414-…** (2026-09-07). |
| PatrickGartside/erdos-414 | cloned, every file read (README, LOG, REFERENCES, `src/explore.c`, results) | Orbit of 1 to 10⁹: 17 squares (same list as ours), mod-4 trap (credits OEIS), all n < 9.996·10⁸ join. Says itself it reproduces known results. Nothing beyond 10⁹. |
| vibemathing repository | cloned; `research/records/*.jsonl`, `result-library` | Template only. One planned attempt, no claims, no results. |
| arXiv API | id_list 2606.17926, 2609.22298; search for "n+τ(n)", "Erdős 414" | Li still v1 (2026-06-16); Mian–Siddique still 2026-09-14. No new #414 paper found. |
| arXiv 2610.31832 | "Divisor sums with spacing constraints" (2026-10-22), abstract | About max Σ τ over spaced sets. Not about our tracks. |
| erdosproblemaday.com/report/414 | full page (WebFetch) | Coalescence to 10¹⁰; no orbit-of-1 counts, no Pell, no constants. |
| erdosproblems.com/414 | problem page | Open, last edited 2025-11-16. Forum thread page refused automated reading (robots), **not read**. |
| Web search (extended) | "Erdős problem 414 n + τ(n) orbits merge 2026"; "n + τ(n) squares Pell exits orbit …" | Nothing new beyond the sources above. |
| Web search | averages of τ(n² − a) over n and a | The tools for the Σa constant exist: Hooley (Acta Math. 110, 1963), and later work on τ of quadratic values (e.g. arXiv 1611.10186, 1806.01404). None treats the threshold count a_s. |

## Step 2. Every open track: keep, cut or merge

Labels as in the project rules. "Cost" is what continuing would take.

| # | track (where) | status now | verdict | reason |
|---|---|---|---|---|
| 1 | **Track B: exit sets**, Theorems 3, 3′, 3″, 4′, 5 (`exit_sets_*.md`, `active_deficits_*.md`) | Proved (informal); **superseded** by H66 (claimed, audited by us, no gap) | **CUT** | H66 proves the true order X log X; ours have log log losses. No new work. |
| 2 | **Conjecture E** and the multiplicity route, P34–P41 (`conjecture_E_anatomy.md`) | Known (follows from H66) | **CUT** | The conjecture is a corollary of prior art. P38–P41 stay as Observed constants. |
| 3 | **Constant C in Σa_s ~ C·X log X** (NOTES §35, §57; P43: slope ≈ 2.15–2.17) | Heuristic (our "2" looks low) | **KEEP, as the main theorem target** | H66 has only ≍. An asymptotic with an explicit constant would sharpen the strongest prior result on Li's exit sets. Tools exist (Hooley-type asymptotics for τ of quadratic values). First: derive C from local factors without fitting, freeze, test at k ≈ 10⁸. Then try to prove the asymptotic. Would change our mind: C cannot be derived without fitting, or the asymptotic is found in the literature. |
| 4 | **L2 fed squares** and the count M/(log M)^21 (`fed_squares_*.md`, `FedGGPY.lean`) | Known (H66; GGPY method) | **CUT** | Rediscovery; H66's positive proportion supersedes the count. The small-prime lemma for GPY weights is also cut. |
| 5 | **Track A: collapse depth** d(k) ≥ log k·exp(−A logloglog…) (`D_*.md`, `paper/depth.tex`) | Proved (informal); runs Known (H66, fixed γ < 1) | **MERGE** into one short note | What is left is thin: a slightly sharper explicit rate and the link to Li's collapse depth. Finish `paper/depth.tex` only as an "independent proof, credit H66" note if Jordan wants a write-up. No new research. |
| 6 | **Orbit of 1: Pell-near landing and Conjecture A** (Q(X) ≍ log X; P44–P48, `pell_landing.md`) | Heuristic + Observed; not found elsewhere | **KEEP, narrowed** | The only track on H66's named gap (a fixed orbit). Proof is out of reach (needs equidistribution along the orbit's own exits). So: one written note (mechanism, three-factor heuristic, census, frozen tests) rather than more compute. |
| 7 | **P49a: the 3-day run from 10¹³ to 10¹⁴** | Frozen prediction, not run | **CUT** | It cannot fail. Under the model the window holds Poisson(1.19) new pairs: P(0) = 0.30, P(≥ 6) = 0.0014. Any rival model would need about 5× the rate to be noticed. Three days of compute buys almost no information. Keep the frozen file and the resume state, so it can still run if a sharper test needs the data. |
| 8 | **PR 43 / P50** (orbit of 1 to 10¹³, `orbO.c`) | Done, all checks pass | **KEEP: merge PR 43** | Finished work, two methods, frozen tests. Q(10¹³) = 23 is the furthest census we know of (Gartside and muzz stop at 10⁹). |
| 9 | **Residue-chain account of the 5.3% τ excess** (P33, P42) | Observed; may overlap H66 `exits.md` (2-adic spectra) | **CUT** (park) | Does not bear on any open question. Reopen only if track 6's heuristic needs it. |
| 10 | **Z-world GGPY, Layer-2 constructions** (`z_world_route.md`, `layer2_worlds.md`) | Heuristic-blocked | **CUT** | Already dead (NOTES §50). |
| 11 | **Almost-all merging, L3/L4, log-density programme** (`solution_blueprint.md` §3, `almost_all_reduction.md`) | Open; H66 has already worked this route (`logarithmic-orbits.md`, `conditional-coalescence.md`) | **MERGE into H66's frontier** | Any restart must begin from H66's conditional theorems and their exact hypotheses, not from our blueprint. Not active now. |
| 12 | **Track C: lower-runner race** (`orbit_gap_dynamics.md`, `Race.lean`) | Known pieces + exploratory | **CUT** (park) | No live question; H66 (`logarithmic-orbits.md`, `exits.md`) already proves that the gap between two separated orbits keeps growing and shrinking. |
| 13 | **R(N) leading constant** (H66: 0.741…; Li: 1) | Not a track yet | **NEW CANDIDATE, not started** | A clear numeric bar set by the prior art. Lowering 0.741 would be a checkable improvement. Needs a full read of H66 `primorial-cuts.md` first (protocol step 6). Ranked below track 3 until that read is done. |
| 14 | **Positive-proportion numeric test of H66** (NOTES §56 next test) | Not run | **CUT** | Our audit found no gap; a numeric check adds little. |
| 15 | **Lean work** | CI green; many files formalize Known statements | **KEEP CI, no new Lean on cut tracks** | Lean effort goes only to track 3 or 6 results. |
| 16 | **Goldston follow-up email** | Jordan's call (on hold since 12-26) | **Recommend sending** a short note crediting H66 and GGPY | He was asked to review a result that is prior art. Outside message: needs Jordan's OK. |
| 17 | **Cloud machine rental** | Discussed 12-26 | **DEFER** to step 4 | With track 7 cut, no planned job needs it. |
| 18 | Housekeeping: merged `near-log` branch | still on GitHub | Jordan deletes it (our proxy cannot) | |

### After the cut

```
  KEEP  ── 3  constant in Σa  (theorem target: ≍  →  ~ C·X log X)
        ── 6  orbit of 1: Pell landing, written as one note (no more compute)
        ── 8  merge PR 43
  NEW   ── 13 R(N) constant below 0.741 (read H66 primorial-cuts.md first)
  CUT   ── 1, 2, 4, 7, 9, 10, 12, 14        MERGE ── 5, 11
```

## Next falsification test

Track 3: derive the constant C in Σ_{s≤K} a_s ~ C·K log K from a zero-parameter local-factor
model, freeze it with a hash, then compute Σa to K = 10⁸ by two programs. Fail if the measured
slope differs from C by more than 2% (or by more than the model's own stated error, if smaller).
