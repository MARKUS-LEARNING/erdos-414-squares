# P35 pre-registration: ratio |E_k| / a_k near k = 9·10⁴ (2026-12-25)

Frozen before the window is computed. Do not edit; corrections go in a new dated file.

## Question
Is Σ|E_k| of the same order as Σa_k (Conjectured in `theory/exit_sets_kubilius.md`, self-audit item 4)? If |E_k|/a_k stays bounded below, then Σ|E_k| ≍ K log K up to the same (log log K)-factors as Σa_k. The Lemma-B mechanism alone only reaches K log K/√(log log K), so a ratio that fell like 1/√(log log k) would make that ceiling the truth.

## Quantity
R = Σ_{k∈W}|E_k| / Σ_{k∈W}a_k over the fresh window W = (90000, 92000], with Li's definitions (all 1 ≤ j ≤ 2k − 2; only j ≤ 2304 can be active since max τ(n) = 2304 for n < 10¹⁰, certified by `code/feeders/taumax_cert.py`).

## Fit (from existing data only, `data/annular/exitsets_k20000.txt`)
Window ratios in dyadic-√2 bins for k from 1449 to 16384: 0.8217, 0.8251, 0.8237, 0.8278, 0.8247, 0.8307, 0.8293, 0.8306. A least-squares line in log₂k has slope +0.0024 per doubling (residual sd 0.0018). Extrapolated to k = 91000: **0.8369**. This is a fit, not a test of any theory.

## Predictions
- **P35a:** R ∈ [0.828, 0.846] (fit ± about 3 sd, including extrapolation).
- **P35b:** R > 0.8306 (the ratio has not started to fall).

## Method (fixed now)
- **Run 1.** `code/annular/exitsets/p35/p35_exit.c` (P28 sieve extended to record distinct overshoots): `./p35 90000 92000 out.txt`. Checked before freezing on (16000, 16384] against the independent `exitset.c` data: ratio 0.83516 in both.
- **Run 2.** sympy `divisor_count` on 5 values of k (seed 35) from W, all j ≤ 2304: a_k and |E_k| must match Run 1 exactly.

## What would change our mind
R < 0.82, or a clear fall from the k ~ 1.6·10⁴ level, would support the √(log log K) ceiling being real for |E_k|. R inside P35a supports Σ|E_k| ≍ Σa_k at this scale (it cannot prove it).
