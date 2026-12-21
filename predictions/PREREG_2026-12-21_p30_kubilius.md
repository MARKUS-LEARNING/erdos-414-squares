# P30 pre-registration: extend the exact local law to p ≤ √k (Kubilius) (2026-12-21)

Frozen before any measurement in the target window. Hash in `predictions/SHA256SUMS`.

## Motivation
P29 (RESULT_2026-12-21_p29.md) found that the non-square part of the model over-predicts, and the gap grows with k: −0.02, +0.10, +0.20 at k ~ 10⁵, 10⁶, 8·10⁶.

The model used the exact local law of v_p(k²−j) only for p ≤ 200. Kubilius's model, as surveyed in Tenenbaum, "Ramanujan and probabilistic number theory" (uploaded by Jordan), says something sharper. Divisibility by primes p ≤ N^{1/u} behaves like independent random variables, with total-variation error ≪ u^{−u}. So for N = k², the biases 1 + χ_j(p) should be carried up to a growing cutoff, not a fixed 200.

**Rule, fixed before this run:** Y = ⌊√k⌋, which is u = 4. Everything else is identical to `p29_model.c`; the code is `code/annular/exitsets/p30_model.c`. With Y = 200 it reproduces P29's output, 24.5563 against 24.5562.

**Expected direction (Heuristic).** Carrying χ_j(p) over more primes widens the spread of the per-j distributions. Averaging tails over a wider spread lowers them, so the non-square prediction should fall.

## Already-seen windows (not a test)
The Y = √k rule was chosen after seeing P29's drift. These windows were all used in P28 or P29:

| window | Y | non-squares, model | non-squares, observed | P29 model (Y = 200) |
|---|---|---|---|---|
| (9·10⁴, 10⁵] | 300 | 16.410 | 16.442 | 16.425 |
| (9.9·10⁵, 10⁶] | 994 | 20.229 | 20.21 (uncertified j cutoff) | 20.307 |
| (8·10⁶, 8.01·10⁶] | 2828 | 23.642 | 23.584 | 23.788 |

Squares change by less than 0.003. At 8·10⁶ the total is 34.366, against 34.315 observed.

## Target window (fresh)
- k ∈ (3·10⁷, 3·10⁷ + 5000], so k² ≈ 9·10¹⁴.
- j ≤ 32768. This is certified, because max τ(n) for n < 10¹⁵ is 26880.

## Predictions
Model files: `data/annular/p30/model_sqrtY_30000000_30005000.txt` (Y = 5477) and `model_Y200_30000000_30005000.txt`.

| id | quantity | prediction | rule |
|---|---|---|---|
| P30a | mean a_k | **37.349** | within ±0.15 |
| P30b | mean active squares | **11.456** | within ±0.10 |
| P30c | mean active non-squares | **25.892** | within ±0.15 |
| P30d | Y = √k beats Y = 200 on non-squares | observed non-squares closer to 25.892 than to 26.042, i.e. < 25.967 | |

For reference, H0 (generic tail) = 35.591.

**What would change my mind.**
- If P30c fails high, with the model still above the data by more than 0.15, the missing correlation is not the χ_j bias at medium primes. The next suspect would be size coupling between the smooth and rough parts.
- If P30d fails, the Kubilius extension does not help at fresh scale, and the improvement on the seen windows was luck.

## Measurement plan
- **Run 1.** `p29_measure 30000000 30005000 32768`, the same C sieve as P29. It was validated against P28.
- **Run 2.** sympy `divisor_count`, using `p29pairs.py` and `p29check.py` with the window changed: 20 000 random τ values and 3 complete recomputations of a_k.
