# Two routes from finite comparisons to universal merging

The statements here concern Spiro's map h(n) = n + τ(n) on positive integers. A landing at H means the first orbit term **strictly above** H, reached in a step from a value at most H. In particular a square at the takeoff point has already flipped parity. The [cut argument](cut_rigidity.md) explains how this convention works.

## One fixed comparison orbit

Fix any a > 0, for example 1. The [anchor theorem](../lean/E414/Anchor.lean) gives the equivalence

    AllMeet ↔ AnchorMix(a) ∧ FourReturns(a).

- **AnchorMix(a).** For each b > 0 there is a threshold K(a,b). At every square H ≥ K(a,b), matching landing parities for a and b imply their orbits eventually meet.
- **FourReturns(a).** The orbit of a visits multiples of four at arbitrarily late indices.

The forward direction uses the fact that universal merging forces every odd start to hit a square. Consequently every positive tail reaches a multiple of four. Both conditions remain open. In particular a large finite count of visits does not give recurrence.

For the reverse direction, first compare only landings that are 0 modulo 4 on a and 2 modulo 4 on a competitor, at sufficiently late integer cuts. Call this condition CrossFour(a). Moving the cut across a nonsquare preserves landing parity, so AnchorMix(a) implies CrossFour(a). If odd m avoided all squares, its doubled path would remain 2 modulo 4. A late return on a forces a meeting with that doubled path. Their common tail cannot have another multiple of four, a contradiction. Thus **under CrossFour(a), FourReturns(a) is equivalent to every odd start hitting a square**.

Now consider a competitor disjoint from a. At late cuts their landing parities must be opposite. On either trajectory, visiting a square flips exactly one of these parities since the other path cannot visit the same square. Hence both eventually avoid all squares. Both must then be even, since every odd start hits a square. This contradicts opposite parity.

## A local sufficient condition

[Gate definitions and proofs](../lean/E414/Gates.lean) use just two consecutive intervals. For even k let s = k², u = (k+1)² and v = (k+2)².

1. **OddGate(k).** Every odd landing at s reaches u exactly.
2. **EvenJoin(u,v,w).** Every even landing at u reaches the same w ≤ v.

Together these imply **every positive start through s reaches w**. Indeed, odd landings reach u and flip to even when leaving it. Even landings stay even through the gap, because its interior has no square and u is odd. Thus every path in the prefix has an even landing at u. The second test joins all of them.

Unboundedly many odd gates alone would give square hitting from every odd start. Unboundedly many successful pairs of tests would prove universal merging. The tests do not have to succeed at every large root. No converse is claimed. A finite certificate can be checked independently of any hypothesis about mixing rates. This is a sufficient condition within the existing annular framework. See also [annular dynamics](../lean/E414/AnnularDynamics.lean) for the original frontier convention.

## Finite checks

The [gate scan](../code/orbit/confluence/gates.cpp) enumerates the 4,000 even roots from 2 through 8,000. It bounds the lookback by the measured maximum divisor count over the complete sieve. There were 717 odd gates, of which 684 passed the even test. The largest success used k = 7,996. All 63,936,016 starts through k² reached 63,953,642. The program checks this last statement separately by downward recursion from that target. The [streaming checker](../code/orbit/e414.c) independently reported no pending starts at the same bound. These numerical statements are computational checks. Lean proves the general implications without assuming the scans are correct.

The [extended scan](../code/orbit/confluence/annular_check.cpp) classifies all 221 even deadline misses in the [earlier experiment](cut_rigidity.md). In 208 the landing of 1 was itself even. All 221 started with both even residue classes present. Restricting to landings initially 2 modulo 4 left 12 misses, the last at k = 386. This subset need not stay 2 modulo 4.

| Distinct last terms at or below the deadline, grouped by residue modulo 4 | Groups |
|---|---:|
| One 0 and one 2 | 177 |
| Two 2 | 33 |
| Two 0 and one 2 | 5 |
| One 0 and two 2 | 4 |
| Two 0 | 2 |

All missed groups eventually joined in the sieve. The largest excess was 13,106 at k = 931. From the last terms to the first common term, counting each distinct square departure once, 192 groups had none, 28 had two and one had four. Crossing a square can delay merging, but cannot explain every miss.

The [archive tally](../code/orbit/confluence/returns.py) sums columns five and six of the [P50 excursion records](../data/orbit/p50/excursions_orbit1_to_1e13.txt.gz). The [runner](../code/orbit/orbO.c) omits both endpoints in residue 2 modulo 4, so all even terms counted inside excursions are multiples of four. The tally gives 8,352 visits through 64,000,000, agreeing with the direct walk, and 6,046,467 across 117,648 excursions below 10¹³. These are visits, not independent trials.

## Reproduction from the root

```sh
for p in annular_check gates; do
  g++ -std=c++17 -O3 -Wall -Wextra "code/orbit/confluence/$p.cpp" -o "/tmp/$p"
  "/tmp/$p"
done
/tmp/annular_check --detail > /tmp/misses.csv
/tmp/gates --detail > /tmp/gates.csv
python3 code/orbit/confluence/returns.py
gcc -O3 code/orbit/e414.c -lm -o /tmp/e414
/tmp/e414 63936016 63953642
```
