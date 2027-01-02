# Odd ancestors and even square entry

For 154 selected pairs the arithmetic continuation from D = 2b² to H = e²
works. Only 13 pass the earlier test at b². Here b is odd and e is even.
The [data](../data/orbit/confluence/split_gate.txt) are exploratory.
The [Lean proofs](../lean/E414/SplitGate.lean) are general implications.
The numerical premises are checked separately in C++.

## A gap in possible ancestor distances

Write W = 12 ceil(√e), S = b² − 2W and A = D − 6W.
All rows have A > (e−1)², A > 2(b−1)², D < H ≤ 2(b+1)²
and W⁴ ≥ 19680 H. Two additional tests hold in every row.

1. All odd starts in (S,S+W] visit a common value v ≤ b².
2. Each multiple of four in (A,A+W] reaches residue 2 modulo 4
   by height 2(S+W).

By the [short step bound](short_window.md), every odd start in
((b−1)²,S] enters the odd window. Parity cannot change earlier.
Thus **every odd x in ((b−1)²,S+W] hits b² if and only if S+2 does**
(`odd_iff`). This part uses only the odd window and its size conditions.

Define R as the greatest b²−x over odd x in (A/2,b²] whose orbit visits b²,
allowing x=b². Since A/2=b²−3W is odd, the earliest possible x is A/2+2.
If any ancestor reaches distance W, its start is at most S+W, so the
earliest possible x also hits. Consequently **R < W or R = 3W−2**.
The second case is equivalent to success of the odd seed. This gap follows
from the merge hypothesis. It cannot be used as independent evidence for it.

## Why this decides the even window

An even start in (A,A+W] reaches a point 2m with m odd and
(b−1)² < m ≤ S+W. To reach H from 2m, it must pass through a doubled
odd square. Only D fits. Doubling commutes with h on odd inputs, so
the two remaining tests are exactly S+2 reaching b² and D reaching H
(`double_test`, `window_iff`). If either fails, **all positive starts
through A miss H**. Their first crossing lands in the even window or
has odd parity, which cannot change before H (`exclude_prefix`).

Success guarantees capture of the even entries. On the orbit of 1 the
13 successes are independently known from the [earlier census](../data/orbit/p50/squares_orbit1_to_1e13.txt)
and [nine pairs](square_route.md). The lower bound remains 41.
Arbitrarily high successful configurations would force square recurrence
for every positive start (`recurrence`). Existence at unbounded heights
and full coalescence remain open here.

## Where candidates fail

| Test | Smaller roots | Larger roots | Total |
|---|---:|---:|---:|
| D reaches H | 47 | 107 | 154 |
| Both local tests pass | 47 | 107 | 154 |
| b² has a direct predecessor | 31 | 63 | 94 |
| Incoming odd seed hits b² | 4 | 9 | 13 |

For e = 471976400, b = 333737713, a chain of 50 steps covers distance
810 into b². The odd seed's last term below b² is b²−2. All 130356 even
starts miss H. This defeats a 50-step sufficiency test even with a
successful continuation. Across all rows 8881104 of 9623922 even starts
miss H. The direct check uses a separate recurrence on the same divisor table.

Requiring escape by 2S would reject 12 smaller rows. Using the whole odd
window recovers all 12. Moving A up to D−5W instead leaves two late
starts for e = 16992, although all 786 even starts still miss H.
The deadline is sufficient for the reduction and can fail even with
a unanimous answer.

The arithmetic target is now to force an odd ancestor at distance at least
W within the tested interval for unboundedly many compatible pairs.
A fixed number of backwards steps offers no such distance guarantee.

## Replay

From the repository root, with assertions enabled, run

```sh
c=code/orbit/confluence
g++ -std=c++17 -O3 -fopenmp "$c/split_gate.cpp" -o /tmp/split
export OMP_NUM_THREADS=2
rows=data/orbit/confluence/split_gate.txt
awk '{print $1,$2,$4,$5}' "$rows" | /tmp/split 2 | sort -n | diff -u "$rows" -
echo '16992 12015 7614 159' | /tmp/split 1
```

Argument k sets A = D−(4+k)W. Columns in order are

1. e, b, W, H−D, steps from D to H (columns 1–5).
2. Deficit b² minus the seed's last term at or below b², number of
   odd window starts with a different last term, number missing b² (6–8).
3. Counts of multiples of four late at 2S and 2(S+W), maximum recorded
   height above A at escape or first overshoot of the latter limit (9–11).
4. Even window misses of H, direct predecessors of b², maximum chain
   length and maximum distance R in the odd interval (12–15).
   These maxima are taken separately.

Optional discovery uses floating point and probable primes. The replay
refactors the full interval exactly. No completeness or density estimate
is inferred from the screen. The first call covers the smaller roots.

```sh
g++ -std=c++17 -O3 -fopenmp "$c/search_routes.cpp" -lgmp -o /tmp/findroutes
/tmp/findroutes 10000 3199998 10000 --candidates
/tmp/findroutes 3200000 80000000 30000 --candidates
/tmp/findroutes 80000002 999999998 45000 --candidates
/tmp/findroutes 1000000000 2100000000 60000 --candidates
```
