# Result: orbit of 1 to 10¹² (scores PREREG_2026-12-20.md)

Frozen file: `predictions/PREREG_2026-12-20.md`, SHA-256 `c0544e16…4dbf`. The hash still matches `SHA256SUMS`, so the file has not been edited.

Run: `orb3` from 1 to 10¹² in nine parts, with restarts at the logged `STATE mo=` points (`data/orbit/orb3_states*.txt`). The last part ran `./orb3 1000000000000 exc_1e12.txt 615556055458`, and its log ends `DONE 1000000000000`. Finished 21 Dec 2026, about 01:15 UTC.

## Headline

**Q(10¹²) = 21** squares on the orbit of 1 below 10¹², counting 1 itself (Observed, bound 10¹²). Only one new pair appeared after 1.85·10⁹: roots 676284 and 676289, at 4.57·10¹¹, with s = 478205 and gap 4606. No squares were seen in 4.58·10¹¹ to 10¹².

Squares: `data/orbit/squares_orbit1_to_1e12.txt`. The run prints and flushes every `SQUARE` line, so restarts cannot lose a square. Each restart resumed from a flushed `STATE` point.

## Scores

| # | Prediction | Outcome | Verdict |
|---|---|---|---|
| P1 | Q(10¹²) ≈ 23; 1–3 new pairs in 1.1·10¹⁰ to 10¹² counts as consistent | 21; **1 new pair** | **Consistent by the frozen rule, but at its lower edge.** The point estimate 23 missed by one pair. |
| P3 | each new even hit has k ≡ 0 (mod 4) with probability ≈ 0.75 | k = 676284 ≡ 0 (mod 4) | Consistent (n = 1, almost no information) |
| P4 | gap < 10⁴ for each new hit; at least half have gap ≤ 1500 | gap 4606: < 10⁴ yes, ≤ 1500 **no** (0 of 1) | **Part 2 missed.** The hit is not in `candidates_1e11_1e13.csv`. |
| P5 | ρ_H·ln X in 3.64–3.67 on 10¹⁰–10¹¹ and 10¹¹–10¹² | — | **Not scoreable.** The DECADE counters reset at every restart, so the logged 10¹⁰–10¹¹ value (1.35) covers only part of the decade. Fix: `code/orbit/orb4.c` prints the counters at every STATE line. |
| P6a | N_even/ln X, τ ≡ 3, s in [10⁵, 7·10⁵]: 0.405–0.420 | **0.4268** (n = 16,578) | **Missed (too high)** |
| P6b | the same for τ ≡ 1: 0.385–0.400 | 0.3998 (n = 16,500) | Pass (at the edge) |
| P6c | N_odd-v₂, τ ≡ 3: 43–48 | 43.46 | Pass |
| P7 | in-span hit rate falls with gap | see below | Weakly consistent; small numbers |

### P6 detail (Observed; excursions with no square hit, as in NOTES §5)

| s range | τ mod 4 | n | ln X | N_even | N_even/ln X | N_odd-v₂ | span |
|---|---|---|---|---|---|---|---|
| 3·10⁴–10⁵ | 1 | 2236 | 22.75 | 8.607 | 0.378 | 20.17 | 1573 |
| 3·10⁴–10⁵ | 3 | 2187 | 22.74 | 9.450 | 0.416 | 34.42 | 2403 |
| 10⁵–3·10⁵ | 1 | 5827 | 24.99 | 9.838 | 0.394 | 25.58 | 2120 |
| 10⁵–3·10⁵ | 3 | 5841 | 25.00 | 10.635 | 0.426 | 40.16 | 3034 |
| 3·10⁵–7·10⁵ | 1 | 10673 | 26.88 | 10.832 | 0.403 | 29.72 | 2607 |
| 3·10⁵–7·10⁵ | 3 | 10737 | 26.87 | 11.488 | 0.428 | 45.26 | 3635 |

The 3·10⁴–10⁵ rows match NOTES §5 exactly (8.61, 9.45, 20.2, 34.4, 1573, 2403). That is a regression check on the merged file.

**What the P6a miss means.** The τ ≡ 3 class overshoots 4/π² ≈ 0.405 and is still creeping up (0.416 → 0.426 → 0.428). The τ ≡ 1 class climbs through 0.405. The heuristic "N_even ~ (4/π²) ln X" is therefore not a good description of either class at this scale (Observed). Either the leading constant is wrong, or a positive lower-order term (constant or log log) is large. Jordan's heuristic gave the limit; we added the band. The band was ours, and it was too narrow.

### P7 detail (in-span events, by gap = k² − 2s²; hits/events)

| x range | gap < 500 | 500–2000 | ≥ 2000 |
|---|---|---|---|
| ≤ 1.1·10¹⁰ | 5/44 | 3/31 | 1/22 |
| 1.1·10¹⁰ – 2.137·10¹¹ | 0/9 | 0/13 | 0/15 |
| 2.137·10¹¹ – 10¹² (after freeze) | 0/2 | 0/5 | 1/12 |
| all | 5/55 | 3/49 | 2/49 |

After 1.1·10¹⁰ there were 0/29 hits at gap < 2000 and 1/27 at gap ≥ 2000. The only new hit is in the largest-gap bin, so the trend is not visible in the new data. With 1 hit out of 56 events, the new data can neither confirm nor refute P7. Pooled over all x the decline is still there but mild (9.1% → 6.1% → 4.1%).

Data completeness. `orb3` did not flush the excursion file, so each container kill lost the buffered lines. There are six holes in s at the restart points: 179457–181351, 325627–326923, 479259–480985, 492699–493107, 540195–542253 and 554515–554795. Together they cover about 1.1% of the s-range, which means roughly 400 excursions and an expected 1–2 in-span events, all of them hit-free (no SQUARE line falls in those ranges). `orb4.c` now flushes the excursion file at every STATE.

## Checks (two ways)

- **Two runs.** The excursion files of two separate runs (`exc_run.txt`, to s = 492705, and `exc_1e12.txt`) overlap on 8,580 excursions (s ≤ 131009) and **agree line for line** (0 differences). The merged file is `data/orbit/excursions_merged_to_1e12.txt` (40,278 excursions, s ≤ 707075).
- **Two languages.** The P6 means were computed in Python and again in awk; they agree to 4 decimals.
- **The new pair.** It was re-walked earlier with sympy (commit 514bb77); see NOTES.
- **Missing in-span rows.** The near-miss table from `exc_1e12.txt` alone lacked the s = 478205 hit (it fell in a hole). The merged file has it.

## Commands

```
python3 analysis/near_miss.py data/orbit/excursions_merged_to_1e12.txt data/orbit/near_miss_to_1e12.csv
python3 analysis/score.py exc_1e12.txt orb3*.log
awk '$1>=100000 && $1<700000 && $11==0 {n[$2]++; e[$2]+=$5; o[$2]+=$6; l[$2]+=log(2*$1*$1)} END{for(t in n) print t,n[t],e[t]/l[t],o[t]/n[t]}' data/orbit/excursions_merged_to_1e12.txt
```

## What this changes

- **Conjecture A (Q(X) = Θ(log X)).** Still Conjectured. The data is consistent with it but only weakly: Q went 17, 19, 21 at 1.1·10⁹, 1.1·10¹⁰ and 10¹². Q/ln X is about 0.76, below the heuristic 0.86. Counts this small cannot separate log X from slower growth.
- **P2 (Q(10¹³) = Q(10¹²) + 2 ± 2) stays open.** It needs about nine times the work of this run (the 10¹² run took most of a day across restarts). That is not realistic here without a resumable background host.
