# Pre-registration P24: how fast N_even grows (frozen 21 Dec 2026, about 01:40 UTC)

**Background.** In RESULT_2026-12-21_orbit1e12.md, P6a missed: N_even/ln X for τ ≡ 3 came out at 0.427, above 4/π² ≈ 0.405. Jordan's heuristic says N_even ≈ (4/π²) ln X. Here N_even is the number of steps with even 2-adic valuation v₂ ≥ 2 in the excursion that starts at x = 2s² (s odd).

**Step 1 (done before freezing; data in `data/orbit/neven/all_*.txt`).**

- *The excursion depends only on s.* The orbit leaves the highway (n ≡ 2 mod 4) exactly at 2s², so the excursion from 2s² is fixed by s alone. `code/orbit/exsamp.c` computes it without running the orbit. It reproduced 3,000 of 3,000 sampled `orb3` excursion lines exactly.
- *Selection bias is small.* Over all odd s in [10⁵, 7·10⁵], the orbit visits 11.0% of them. For τ ≡ 3, N_even/ln X is 0.4268 on the visited s and 0.4253 on the rest. For τ ≡ 1 it is 0.3998 and 0.3925.
- *The slope looks higher than the heuristic (Observed).* Over all odd s in [3·10⁴, 7·10⁵], with 4 bins, a least-squares fit gives a slope of N_even against ln X of **0.492 for τ ≡ 1 and 0.504 for τ ≡ 3**. The heuristic says 4/π² ≈ 0.405.

**Two models, both fitted only on s in [3·10⁴, 7·10⁵] (4 bins).** Each is evaluated at the observed mean ln(2s²) of the selected excursions in each test bin.

- **M1 (linear, fitted slope).** N_even = 0.49170·ln X − 2.58466 for τ ≡ 1, and N_even = 0.50421·ln X − 2.06890 for τ ≡ 3.
- **M2 (heuristic slope 4/π², fitted intercept).** N_even = 0.405285·ln X − 0.41947 for τ ≡ 1, and N_even = 0.405285·ln X + 0.40968 for τ ≡ 3.

**Test samples.** Odd s were drawn with Python `random.seed(2026122101)`. The files were fixed before any data was computed for them:

| file | s range | n | SHA-256 | M1 τ≡1 | M2 τ≡1 | M1 τ≡3 | M2 τ≡3 |
|---|---|---|---|---|---|---|---|
| `data/orbit/neven/sample_700001_2000000.txt` | [7·10⁵, 2·10⁶) | 94,299 | c75722…d6f1d7 | 11.597 | 11.270 | 12.473 | 12.099 |
| `data/orbit/neven/sample_2000001_10000000.txt` | [2·10⁶, 10⁷) | 20,000 | eb30f2…2439c9 | 13.006 | 12.431 | 13.918 | 13.260 |
| `data/orbit/neven/sample_10000001_30000000.txt` | [10⁷, 3·10⁷) | 10,000 | aa8a6f…af0a7e | 14.239 | 13.447 | 15.183 | 14.277 |

The numbers in the table use each file's overall mean ln X. The rule below uses each class's own mean, which differs only in the third decimal.

**Rule.**

- Use excursions with no square hit (column 11 = 0), as in NOTES §5.
- For each bin and τ class, z = (observed mean N_even − model prediction) / (standard error of the mean).
- A model **survives** if |z| ≤ 3 in all six (bin, τ) cells. It **fails** if |z| > 3 in any cell of the two largest bins.
- If both models fail, write "neither", and give the realized local slope between bins 1 and 3.

**What would change my mind.** If M2 survives and M1 fails, the 4/π² heuristic stands, and the 0.50 slope was a small-s artifact. If M1 survives and M2 fails, the heuristic's leading constant is wrong (Observed up to s = 3·10⁷, x ≈ 1.8·10¹⁵). Then Jordan's Q(X) constant has to be rederived.

**Command (run after this file is committed and pushed):**
`./exsamp 30000000 < sample_X.txt > out_X.txt`. As the second method, a Python/sympy re-walk of 200 random s from each bin must agree line for line.
