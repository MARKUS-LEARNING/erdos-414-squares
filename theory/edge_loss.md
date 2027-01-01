# Weighting missed steps and selecting a predecessor

**Open.** We can test whether a point n is forced onto an incoming path
before checking whether its own step lands on a square. The unresolved
question is whether the two tests succeed together at unbounded heights.

## A weighted criterion for #414

Fix integers L < H and a set F of failed starts. Charge each positive x
in F below H the length of the overlap of [x,h(x)) with [L,H).
The total, counting overlaps with multiplicity, is

    loss(F,L,H) = Σ max(0, min(h(x),H) − max(x,L)).

Include steps beginning below L. Suppose failure persists on taking
one step whenever x < H. If a failed orbit starts at or below L, its
successive steps cover [L,H) without gaps. Its contribution alone
is H−L. Thus **loss < H−L excludes every failed start through L**.
Strictness matters. For L = 1, H = 2 and a failed start at 1, equality
already holds.

[EdgeLoss.lean](../lean/E414/EdgeLoss.lean) proves this and three applications.

* For a chosen v, let F contain starts that never visit v. Universal
  merging is equivalent to having arbitrarily large L with some H > L
  and v satisfying the strict inequality. Sufficiency follows by taking
  L above a given pair. Conversely, pairwise merging lets any finite
  prefix reach a common target by induction. Use H = L+1 and loss zero.
  This direction gives no bound on v. The test is finite for fixed v
  because an increasing orbit can stop once it reaches or exceeds v.
* For parity p, charge starts of parity p with no square visit at or
  below H. Failure persists below H because such a step preserves parity.
  The inequality forces a square visit through H for every start of
  parity p through L. The square can vary with the start.
* Success at arbitrarily large L for p = 0 implies infinitely many
  square hits on **every** positive orbit. An odd orbit avoiding all
  squares would double to an even one staying 2 modulo 4. Apply this
  argument to every tail. The odd-only result does not imply recurrence.

This permits isolated failed starts inside the interval. It does not
assert that a small unweighted fraction of failures suffices.

## Which predecessor matters?

For a candidate n > L use the interval [L,n). Charge odd starts that
reach neither n nor a square through n. Call n **qualified** if this
loss is less than n−L. This depends only on steps from points below n.
If [L,H) contains no square and L is odd, every qualified n < H lies
on the orbit of L. At most one such n can satisfy h(n) ≥ H, since
the orbit has only one first crossing. [Predecessor.lean](../lean/E414/Predecessor.lean)
proves this uniqueness, the forcing implication, and odd square hitting
from qualifying exact feeders at unbounded lower cuts.

For H = b², the final arithmetic test at deficit j is

    n = b²−j,   n qualified,   τ(n) = j.

Qualification precedes reading τ(n). The exit test h(n) ≥ H and the
equality test both use τ(n). There is no claim of statistical independence.

## Experiments

Take odd b, w = 12⌈√b⌉, H = b² and L = H−kw, with k = 2 or 3 and
2w < b. No earlier square lies in (L−w,H). By the
[step bound](short_window.md), steps from x ≤ L−w contribute zero.
For an odd start in this region the only possible square through H is H
itself. All possible exact predecessors lie in [H−w,H).

The [scanner](../code/orbit/confluence/edge_loss.cpp) factors the local
interval and computes two tables. Backward recursion marks starts that
reach H and, separately, those reaching the last term v of the H orbit
at or below H+w. A forward sweep integrates the number of odd edges
covering each unit interval. At n, subtract the accumulated weight of
edges whose paths reach n to obtain the qualification loss. Propagate
this incoming weight plus the clipped length of the outgoing edge to
h(n). The two calculations must agree on odd loss at H. Each selected
exit is checked by a walk starting at L.

| Roots b | k | Eligible | Qualified exits | Exact exits | Odd loss passes | Common v passes |
|---|---:|---:|---:|---:|---:|---:|
| 3–100,001 | 2 | 49,701 | 49,700 | 6,721 | 6,721 | 4,572 |
| 3–100,001 | 3 | 49,701 | 49,701 | 6,722 | 6,722 | 4,813 |
| 100,003–200,001 | 3 | 50,000 | 50,000 | 6,075 | 6,075 | 5,144 |

All common-target passes here have positive loss. Counting failures by
their lengths allows certification even when some starts inside the
interval fail. The 9,957 passes at k = 3 are overlapping prefix claims,
not independent confirmations of #414.

At b = 2,967 the odd loss is 1,410. Width 1,320 fails the test despite
a square hit. Width 1,980 works. We widened the interval after seeing
this miss, then kept k = 3 for the second range. That range was checked
locally, without walking the entire earlier square gap. At k = 3, 3,633
and 3,209 exact exits respectively occurred with competing direct
predecessors. A single direct predecessor is not necessary.

## The three linear forms

The [existing construction](fed_squares_ggpy.md) uses the theorem of
Goldston, Graham, Pintz and Yıldırım on products of two primes. We
tested each pair of the three linear forms for x = 1 through 10,000.
Each eligible form is a product of two distinct primes greater than
100. One x can contribute several pairs. For the specified predecessor
we checked the step equality directly, then compared it with the
qualified exit using k = 3.

| Pair | Constructed gap | Pairs tested | Constructed step used | Different step hit | Miss |
|---|---:|---:|---:|---:|---:|
| 1,2 | 64 | 295 | 38 | 20 | 237 |
| 1,3 | 64 | 324 | 30 | 30 | 264 |
| 2,3 | 256 | 143 | 25 | 8 | 110 |
| Total | | 762 | 93 | 58 | 611 |

Here “hit” tests the odd starts in (H−2w,H−w] against H, with a
qualified exact exit. None of the 762 cases had a local hit without
such an exit. The sample is exploratory. It does not establish a
positive asymptotic proportion.

**Two contrasting triples.** At x = 629 the three forms are
281·5171, 157·617 and 113·167. All three constructed steps work,
but all three paths from (b−1)²+1 skip b². In pair order the paths
arrive at deficits 114, 22 and 16 and take steps 128, 24 and 32.
At x = 3,121 all three paths use the constructed steps exactly.
The [independent check](../code/orbit/confluence/check_triples.cpp)
counts divisor pairs over all odd numbers in each of the six full gaps
and walks forward from the first odd start. It does not use the loss test.

Thus even simultaneous success of all three arithmetic constructions
does not force a single hit in that triple. For a fixed gap j, the next target is a lower
bound on the count of roots b for which b²−j qualifies and τ(b²−j) = j.
Unboundedly many such roots suffice for odd square hitting. Passing
from odd square hitting to #414 still needs another argument, such as
[square-cut mixing](cut_rigidity.md). The common-target loss test is a
separate route to #414.

## Reproduction

Run at the repository root with assertions enabled. Automated checks
use roots through 5,655 for the interval tests and the full triples sample.

```sh
c=code/orbit/confluence
g++ -std=c++17 -O3 -Wall -Wextra -fopenmp "$c/edge_loss.cpp" -o /tmp/loss
g++ -std=c++17 -O3 -Wall -Wextra "$c/check_triples.cpp" -o /tmp/triples
export OMP_NUM_THREADS=6
/tmp/loss 3 100001 2
/tmp/loss 3 100001 3
/tmp/loss 100003 200001 3
/tmp/loss --pairs 10000 | sort -nk1,1 -nk2,2 > /tmp/pairs.txt
awk '{print $2,$5}' /tmp/pairs.txt | sort | uniq -c
/tmp/triples
```

Pair columns give x, pair, b, gap, outcome and qualifying exit (0 if
absent). Outcomes 0 through 3 denote a miss, a different qualified hit,
the constructed qualified hit, and a local hit without a qualified hit.
