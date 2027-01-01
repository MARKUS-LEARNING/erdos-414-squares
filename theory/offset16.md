# How far back does a predecessor of an odd square reach?

[Lean proofs](../lean/E414/Offset16.lean) and finite experiments. The missing
step is to force the arithmetic and the incoming path to agree at unbounded
heights. The results below do not settle square recurrence or #414.

## Two tests on the same integer

Fix an odd b > 4, H = b² and n = H − 16. A **direct** predecessor satisfies
h(n) = H. Since b−4 and b+4 are odd and their difference is 8, they are
coprime. Multiplicativity gives the exact test

    h(n) = H  iff  τ(b−4) τ(b+4) = 16.

For b > 5 the only possible ordered pairs are (2,8), (4,4), (8,2).
The middle case includes prime cubes. At b = 61 the factors are
57 = 3·19 and 65 = 5·13. Yet no positive x has h(x) = 3705.
The replay checks every x below 3705, and checks b = 31 similarly.

A **qualified** point passes the [weighted crossing test](edge_loss.md)
through n. Charge odd starts that miss both n and all squares through n
the length of their step inside [L,n). The total must be less than n−L.
This can be evaluated without using τ(n). By `odd_hits_of_offset16`,
unbounded L with both tests passing would imply every odd start hits a
square. This leaves the even case open.

## Distance and number of steps

In a gap containing no square in [L,H), for positive odd L and n < H,
`qualified_chain` forces an actual path of i steps from L to a qualified
n, with iW ≥ n−L whenever W⁴ ≥ 19680 H. This uses the
[divisor bound](short_window.md). It works for either parity when the
test uses the parity of L.

For the scan put W = 12 ceil(√b), L = H−3W and S = H−2W. Keep 2W ≤ b.
Among odd ancestors x of n in (L−W,n], record maximum n−x (span) and
maximum step count (depth) separately. The entire interval lies strictly
between consecutive squares. A span of at least 3W−16 is necessary for
qualification. A zero depth excludes even an immediate predecessor, since
any incoming step has length at most W and must preserve parity here.

**Counterexample to a 64-step test.** At b = 155439, W = 4740 and
n = 24161282705, the start 24161281433 reaches n in 88 steps and h(n) = H.
The path from L jumps from n−20 to n+76. Thus n fails qualification.
The deepest path spans 1272. A different path spans 1378 in 86 steps.
The Python replay independently checks the 88 steps and the bypass by
trial division when the range contains this root.

## A sufficient condition for a hit

Write a = b−1. Assume every odd z in (S,S+W] reaches a common v ≤ n.
Then `seed_iff_ancestor` gives

    a²+1 reaches n  iff  some odd x in (a²,S] reaches n.

Indeed, both the seed and x reach v by the short interval argument.
Strict growth puts v no later than n on any such successful path.
Hence a measured span ≥ 2W−16 suffices under this hypothesis. Conversely,
if the seed hits n, take the last term at or below S. It exceeds S−W
because its next step crosses S. Thus the finite scan includes that term.
This characterizes a seed hit under the hypothesis. Qualification is a
separate, stronger demand in this gap.

To test the hypothesis take the last term ≤ n on the path from S+2.
If a common v exists, every odd start in the window must also visit that
last term. A descending pass tests exactly this condition.

## Finite comparison

For each even j from 2 through 64 apply the two tests at H−j with
the same L. Each cell gives qualified / direct / both.

| Odd roots | 16 | 8 | 64 | 2 |
|---|---:|---:|---:|---:|
| 601–200001 (99701 roots) | 17318 / 21339 / 3701 | 10714 / 29501 / 3140 | 16202 / 11337 / 2036 | 12269 / 16580 / 2077 |
| 200003–300001 (50000 roots) | 7744 / 9718 / 1469 | 4693 / 15304 / 1435 | 7510 / 6734 / 1069 | 5713 / 7340 / 875 |

Offset 16 leads in joint count in both ranges. Offset 8 supplies more
direct predecessors. At offset 16 in the first range 17.34% of direct
predecessors qualify, close to the overall 17.37% qualification rate.
In the second range the rates are 15.12% and 15.49%. These counts give
no independence theorem. There is little sign of a special advantage
for the (4,4) split once direct feeding is given.

| Roots | (2,8) both/direct | (4,4) both/direct | (8,2) both/direct | No previous step among direct | Depth ≥ 64 among direct |
|---|---:|---:|---:|---:|---:|
| First | 833/4749 | 2033/11818 | 835/4772 | 5100 | 3711 |
| Second | 315/2151 | 822/5436 | 332/2131 | 2346 | 1472 |

Among the 31057 direct predecessors at offset 16, the same 5170 passed
each of the three span thresholds kW−16 for k = 1, 2, 3 and the weighted
test. Necessity gives nesting, so equal counts suffice here. All 5170
also passed the common landing test by n. Thus the seed hits n in these
cases. In the remaining direct cases the span falls short even at k = 1,
excluding a seed hit at n. Other offsets can still give a square hit.

The deadline failed at exactly one scanned root, b = 1255, where n is
not direct. Starts 1574163 and 1574559 have different final terms
1575007 and 1575005 through n = 1575009. This disproves an unrestricted
claim over this entire range of eligible roots. Eventual merging by
this deadline and sufficiency of span for qualification remain unproved.

## Replay from the repository root

Use Python 3.10 or later and leave assertions enabled.

```sh
set -eo pipefail
c=code/orbit/confluence
g++ -O3 -std=c++17 -Wall -Wextra -fopenmp "$c/edge_loss.cpp" -o /tmp/loss
export OMP_NUM_THREADS=6
/tmp/loss --offsets 3 200001 | python3 "$c/offset16.py" 3 200001
/tmp/loss --offsets 200003 300001 | python3 "$c/offset16.py" 200003 300001
```

Each row contains b, the qualification and direct masks (bit j/2−1 for
offset j), depth, span and the common landing flag by H−16. The last
three fields concern offset 16 only. The Python script checks the root
list and recomputes both small factor counts with a separate sieve.
Continuous integration replays through 5655. The full scan is external
to Lean.
