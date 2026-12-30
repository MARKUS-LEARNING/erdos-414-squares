# PREREG P52 — independent recheck of GitHub issue 49 (|U_k| data), frozen 2026-12-30 ~01:30Z

Source being checked: issue 49 by Alexios Tsakalis (calmaetvince-tech), "Exhaustive data on
|U_k| ≤ 2 for n + τ(n) up to k = 10^5", with CSV `erdos414_rivers_k3_to_99999.csv`.
Status of the source: AI-assisted, unreviewed (says so itself).

Frozen BEFORE any of our own code below was written or run, and before we looked at the
|U_k| column of our old file `data/annular/annular_depths_1e5.txt` (column 3 = |A_k(E_k)|,
written 2026-12-20 for depth statistics; never inspected for |U_k| > 2 or parity).

## Definitions (Li, arXiv 2606.17926, §4 and Thm 12.2)
T(n) = n + τ(n). I_k = [k², (k+1)² − 1]. E_k = set of first-entry offsets into I_k:
{ τ(k²−j) − j : 1 ≤ j ≤ 2k−1, τ(k²−j) ≥ j }. A_k(r) = offset in I_{k+1} of the first iterate
of T from k²+r that is ≥ (k+1)². U_k = A_k(E_k).

## Predictions (replication of the issue's claims; exact counts are his, not fitted by us)
P52a  #{3 ≤ k ≤ 99999 : |U_k| > 2} = 213, and the largest such k is 2784.
P52b  {3 ≤ k ≤ 99999 : |U_k| = 1} = {3, 5, 315}.
P52c  Every k ≤ 99999 with |U_k| = 2 has elements of opposite parity, except k = 9.
P52d  Our |U_k| agrees with his CSV on every row (if we can download it). If the CSV cannot
      be read here, P52d is reported as NOT RUN, and P52a–c are checked against the issue text.
P52e  0 ∈ U_k for a fraction 6.3% ± 0.3% of k in [30000, 100000); and the rate times ln(k²),
      in blocks of 10^4 from k = 10^4 on, stays in [1.25, 1.55]. Of all k with 0 ∈ U_k,
      ≥ 99% have (k+1)² odd (k even).
P52f  (claim 5, our own heuristic, derived before measuring) For the odd-part walk
      u → u + τ(u)/2 while 4 | τ(u), the exit event is τ(u) ≡ 2 (mod 4), i.e. u = p^e m² with
      e ≡ 1 (mod 4). Counting odd p·m² ≤ X gives a density (π²/8)/ln X among all integers, hence
      π²/(4 ln X) among odd u. Prediction: measured per-step exit rate at X ≈ 1e9 is within
      ±15% of π²/(4 ln X), and flat in run age (ratio of rates for age ≤ 10 vs age > 10 in [0.8, 1.25]).
P52g  (claim 4) With gate = n = (k+1)² − j, τ(n) = j, (k+1)² odd, n ≥ k² (n in I_k),
      "used" = n lies on a walk from E_k, f = #{m : T(m) = n}: about 1/3 of gates have f = 0,
      and the used-frequency for f = 1, 2, 3 lies within ±0.05 of 1 − 0.826^f.
      (Our reading of "used"; if his write-up defines it otherwise we say so.)

## What would change our mind
Any disagreement in P52a–c means one of the two codes has a bug; we then find which by
direct recomputation of that k with a third, naive method (trial-division τ).

## Method (two ways)
C: `code/issue49/u49.c`, derived from `code/annular/ann.c` (same segmented τ sieve).
Python: `code/issue49/u49.py`, independent numpy block sieve of τ, own walk code.
