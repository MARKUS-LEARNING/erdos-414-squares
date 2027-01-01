# Which odd starts must reach a square?

For even a ≥ 2 set A = a² and b = a+1. Consider the odd integers

    A+1, A+3, …, A+a−1.

Two separate tests concern these a/2 starts.

1. **Local merging.** They all visit some common value at most b².
2. **Single path.** The orbit from A+1 visits b².

When both pass, all these starts reach b². Indeed the common value
must occur on the path from A+1 no later than b², since h increases.
The tests need only pass together for arbitrarily large a.

## Why this interval suffices

An odd orbit avoiding all squares stays odd. Consider its first crossing
above A, with takeoff m < A. Factor pairs of m have a smaller member
below a. Only a/2 odd integers are available there, so τ(m) ≤ a.
Consequently A < h(m) < A+a. This places the path inside the tested
interval, where the two tests force a square hit.

[OddBand.lean](../lean/E414/OddBand.lean) formalizes this argument via
the exact equivalence below. Unbounded simultaneous successes imply
OddHits, meaning every odd start hits a square. Together with the
[open square-cut mixing condition](cut_rigidity.md) this gives #414.
OddHits alone leaves open an eventually even path which misses every
later square. No infinitude or unconditional mixing theorem is claimed.

## What the doubled paths contribute

Write T = 2(A−1) and D = 2b². A landing above T is h(z) with
1 ≤ z ≤ T < h(z). An odd avoider doubled stays congruent to 2 modulo 4.
It suffices to test only those edges where **both** z and h(z) have
that residue. If these landings all reach D, a doubled avoider would
force a square b² on the original path.

[Shifted.lean](../lean/E414/Shifted.lean) proves that these edges
correspond exactly to odd-to-odd crossings of A. For z = 2m with m
odd, h(z) = 2h(m). An odd h(m) above A−1 is above A. The identity
continues until b² is reached or passed because there is no intervening
square. Thus crossing from an even square at A and new landings produced
by takeoffs divisible by four require no control for this implication.
This removes a condition from the [earlier descent test](gate_descent.md).

A separate sufficient condition for **square recurrence on every orbit**
is that at arbitrarily high even cuts all even landings reach one common
square, which can be later than the next square. An even avoider
contradicts this directly. An odd avoider contradicts it after doubling.
Apply the argument to each tail. This stronger test still requires
controlling landings divisible by four.

## Falsification tests

The [interval scan](../code/orbit/confluence/odd_band.cpp) checked
all 50,000 even a from 2 through 100,000. All passed local merging.
Exactly 6,807 passed the single path test. The scan computes the last
term at or below b² for every odd start by descending recursion. Equality
of last terms is equivalent to merging by the deadline. It also checks
that the older seed A−1 lands in the interval and agrees with A+1
when local merging holds.

**One extra odd start can break the result.** At a = 40 all 20 starts
from 1,601 through 1,639 reach 1,681. The next odd start follows
1,641 → 1,645 → 1,653 → 1,661 → 1,665 → 1,677 → 1,685.
This was the only such failure among the 6,807 successes. Requiring
every odd start in the whole gap to hit b² leaves only five successes.
The example rules out a universal one-step extension. It gives no
asymptotic obstruction.

The [shifted scan](../code/orbit/confluence/shifted.cpp) uses a separate
linear sieve for all odd b from 3 through 5,655. For the 525 successful
seeds it found 2,024 distinct landings from the restricted edges and
110 additional residue-two landings across 101 roots. Counts are summed
per root. All 110 also reached D. In each case the successful odd
interval extended at least through the largest halved residue-two
landing, verified separately by backward recursion.

All even landings reached D at 506 of the 525 roots. At 508 roots
they reached h(D), a multiple of four. The 19 misses at D all involved
landings divisible by four. At b = 9, for instance, 136 → 144 → 159 →
163 → 165 → 173 misses D = 162, although it already hit the square 144.
The eight seeds whose D reaches the next even square all passed the
shifted common-square test. These include even roots 8, 28 and 30
where the later adjacent cut fails. Shifting the cut changes which
paths are tested. The original counterexamples stand.

## Reproduction

Run from the repository root with assertions enabled. The automated
checks use 5,655 for the interval scan. The last command repeats the
larger experiment.

```sh
g++ -std=c++17 -Wall -Wextra -O3 code/orbit/confluence/shifted.cpp -o /tmp/shifted
/tmp/shifted
g++ -std=c++17 -Wall -Wextra -O3 -fopenmp code/orbit/confluence/odd_band.cpp -o /tmp/band
OMP_NUM_THREADS=6 /tmp/band 5655
OMP_NUM_THREADS=6 /tmp/band 100001
```
