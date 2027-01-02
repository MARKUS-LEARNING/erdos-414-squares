# Reverse cuts for square recurrence

**Result.** A finite test for every positive even start through L to
visit some square by height H. Different paths can hit different squares.
There is no hypothesis about merging or escape from a residue class.
The [Lean file](../lean/E414/ReverseCut.lean) proves the general implications.
The [numerical cases](../data/orbit/confluence/reverse_cut.txt) use C++.

## Exact test

Take L ≤ H with H square and W⁴ ≥ 19680 L. Mark some values B above L
through H. For each positive even nonsquare x with x < H and x+W > L,
check the following one-step rule.

* If h(x) > H or h(x) is marked above L, then x must itself be marked
  above L. A required mark at or below L is a failure of the test.

A valid marking exists **if and only if** the stated coverage holds
(`exact_cut`). Any path missing all squares by H eventually jumps
over H. It stays even until then. The rule propagates marks back along
that path. No x with x+W ≤ L could cross above L, by the
[divisor bound](short_window.md). Conversely, under coverage one can
mark exactly those even starts through H that fail. The least marking
is computed in descending order. Only marks in (L,H] matter.

If 2x ≤ L with x odd, coverage forces a square on the orbit of x
**strictly below H/2** (`odd_covered`). Doubling follows the odd path
until its first square. While x stays odd, twice its current value is
2 modulo 4 and cannot be square. Lean also proves the strict comparison
of the step indices (`odd_before`).

Arbitrarily high L admitting this test are equivalent to square recurrence
for every positive start (`recurrence_iff`). Apply coverage to every tail
or its double. Conversely take the maximum of finitely many hit heights
and enlarge to a square. This converse gives no short bound on H−L.
The open step is to construct tests with unbounded L. The equivalence
alone does not imply coalescence.

## Sharp boundary and a bypass

Use the [154 selected pairs](split_gate.md), with H=e², D=2b² and
A=D−6W. Since A>(e−1)² there is no square in (A,H). For T=H or D
trace even starts in (A,T) that miss T. If the farthest miss has
distance R and R+W<T−A, set L=T−R−2. Then L−W≥A and all even
starts in (L−W,L] hit T. For H this gives the reverse cut. For D
it guarantees passage through D for even paths starting through L
without a previous square, because each step either stays at or below L
or lands on a good point. Indeed the first crossing starts above L−W, where the takeoff itself is good. The first miss is L+2 when R>0.

Both targets pass in the same 13 rows. The 141 other rows have misses
in the first W positions. The distances there are truncated by the
scan, so they give no global boundary. Among the 13 successes, the
direct H cutoff exceeds the D cutoff in 11 cases and equals it in two.
A start missing D at the first D failure still reaches H in those 11.
This is consistent with the [earlier necessity result](split_gate.md),
which requires entry at residue 2 modulo 4 within a specific range.

For e=1557808818 the independent divisor-pair check gives

| Quantity | Value |
|---|---:|
| H | 2426768313438557124 |
| Largest even L covered through H | 2426768313438550462 |
| First failing even start | 2426768313438550464 |
| Odd starts covered through | 1213384156719275231 |
| Strict upper bound on their first square | 1213384156719278562 |

The first failing start steps to H+14 after 83 iterations. It could
hit a later square. The even start 2426768313438545328 crosses D at
D+6 and still reaches H. These claims measure coverage by H. They
do not increase the [known count on the orbit of 1](square_route.md).

## Replay and columns

From the repository root, with assertions enabled, run

```sh
c=code/orbit/confluence
g++ -std=c++17 -O3 -fopenmp "$c/split_gate.cpp" -o /tmp/split
export OMP_NUM_THREADS=2
awk '{print $1,$2,$4,$5}' data/orbit/confluence/split_gate.txt |
  /tmp/split 2 --reverse | sort -n | diff -u data/orbit/confluence/reverse_cut.txt -
g++ -std=c++17 -O3 "$c/reverse_pairs.cpp" -o /tmp/revp
/tmp/revp
```

Columns 1–3 are e, W and H−D. Columns 4–8 for H, then 9–13 for D,
give pass flag, maximum miss distance, number of misses, direct
overshooting steps and maximum steps to overshoot among misses.
The two scans use the same segmented divisor table. The last program
enumerates divisor pairs independently over (L−W,H] and prints H, L,
first failure, miss count, steps from first failure, overshoot above H
and the bypass overshoot above D.
