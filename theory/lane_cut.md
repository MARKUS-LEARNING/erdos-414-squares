# Three ways to miss an even square

[Lean proofs](../lean/E414/LaneCut.lean) give the classification.
The [154 numerical cases](../data/orbit/confluence/lane_cut.txt) and the
separate fixed-offset experiments use C++ outside Lean.

## Exact stopping rule

Let H be a square, D=2b² < H ≤ 2(b+1)², and suppose D reaches H.
Start at an even x with 2(b−1)² < x < H and no square in [x,H).
Stop at the first u ≥ H or u ≡ 2 modulo 4. Until then every term is
divisible by four. The stopping rule terminates by strict growth.
Landing exactly at H succeeds. All misses fall into three disjoint cases.

1. **Early entry.** u < D and the odd path from u/2 misses b².
2. **Late entry.** D < u < H. This always fails.
3. **Overshoot.** u > H. The takeoff and all earlier terms are multiples of four.

An entry at D succeeds by hypothesis. For an entry u < H at residue two,
a later square requires passage through a doubled odd square. Only D is
possible. Doubling commutes with the map until the smaller path reaches
or passes b². Thus even a single early entry can be decided without
any assumption of merging. The proof uses the generalized
[double_gap](../lean/E414/SplitGate.lean). It does require the arithmetic
continuation D to H. Outside the specified gap other doubled squares
may intervene.

## What determines the boundary?

Using the [same windows and selected pairs](reverse_cut.md), classify
the farthest miss below H in (A,H). The numbers count rows, not starts.

| Outcome | Early | Late | Overshoot |
|---|---:|---:|---:|
| Boundary certified inside window | 6 | 5 | 2 |
| Misses extend into first W positions | 141 | 0 | 0 |

In all 141 truncated cases the very first odd start A/2+2 misses b²,
so A+4 alone witnesses failure. This is a one-sided rejection test.
The positive rows demonstrate why a bound on the odd failures alone
cannot determine the sharp cutoff. For e=1557808818 the largest odd
miss distance is 2042. Adding twice this to H−D gives 5126, short of
the actual 6660. An initial segment divisible by four changes the
answer. The farthest even failure travels 3222 before entering residue
two. Its entry need not maximize the odd miss distance.

## Can a single short offset decide the odd test?

For each original row, compare odd starts b²−j to the incoming odd
answer. On a success the last disagreement is the farthest odd miss.
On a failure it is the farthest odd hit from the
[split table](../data/orbit/confluence/split_gate.txt). Across the sample
the largest disagreement is at j=2042. This motivated trying 2044.

For a separate odd root b put w=12 ceil(√b), U=b² and S=U−2w.
Compute whether each odd start in (S,U] reaches U. Verify agreement
on (S,S+w] in every row. By short landing and parity preservation,
this is the answer for every odd start in ((b−1)²,S] as well.
The probe predicts that answer using just U−2044.

| Odd roots inclusive | Roots | Incoming hits | False hits | False misses | Farthest disagreement |
|---|---:|---:|---:|---:|---:|
| 10001 to 500001 | 245001 | 28711 | 0 | 0 | 1720 |
| 9930001 to 9999999 | 35000 | 3090 | 2 | 2 | 2586 |

The higher range was explored looking for failures. These are finite
counterexamples, with no frequency inference. For b=9965041 the probe
hits in 91 steps while the incoming path goes from U−6 to U+6.
For b=9983201 the probe goes from U−4 to U+28 while the incoming
path hits. For b=9972579 a different start U−2586 hits after **144
steps**, yet the incoming path crosses from U−30 to U+2. These tests
concern odd roots alone, without imposing a continuation to an even square.

Every even j from 2 through 2044 has a counterexample in the higher
range. Five roots suffice to witness all 1022 failures. They are
9934199, 9961373, 9965041, 9980307 and 9983201. The example mode
rechecks all five by divisor-pair enumeration and asserts coverage of
every offset. This rules out each such single fixed offset as an exact test.
It leaves larger offsets, multiple probes and height-dependent bounds open.

## Replay

From the repository root with assertions enabled, run

```sh
c=code/orbit/confluence
export OMP_NUM_THREADS=4
g++ -std=c++17 -O3 -fopenmp "$c/split_gate.cpp" -o /tmp/split
awk '{print $1,$2,$4,$5}' data/orbit/confluence/split_gate.txt |
  /tmp/split 2 --lanes | sort -n | diff -u data/orbit/confluence/lane_cut.txt -
g++ -std=c++17 -O3 -fopenmp "$c/odd_probe.cpp" -o /tmp/probe
/tmp/probe 10001 500001 2044
/tmp/probe 9930001 9999999 2044
/tmp/probe --examples
```

Lane columns are e, farthest odd miss distance from b² in (A/2,b²],
three farthest distances from H in the order above, three counts in
that order, then distance to the first residue-two entry from the
farthest early failure. Zero represents an empty class or zero distance.
Distances on truncated rows are limited to the inspected interval.

Probe columns are lower and upper root, probe, incoming hits, false
hits, false misses, first discrepancy root (zero if absent), maximum
disagreement distance, first root attaining it, then the smallest
unrefuted even offset through the probe (probe+2 if none).
The example mode counts divisor pairs separately and prints b, w,
starting distance, final deficit, steps to hit or cross and overshoot.
