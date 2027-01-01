# Odd roots above 2.1 billion

**Finite result.** Every positive start through **4,410,007,446,603,142,952**
visits **4,410,007,446,603,693,294**. The very next start misses this
specific target. It could still merge later. Neither this certificate nor
the scan establishes that the orbit of 1 visits the nearby square.

## Arithmetic and incoming paths

Scan all 1,001 odd roots from 2,100,000,001 through 2,100,002,001.
Put H = b², n = H−16, W = 12 ceil(√b) = 549912, S = H−2W and L = H−3W.
Only the 107 roots with τ(b−4) τ(b+4) = 16 receive the path tests.
The [offset identity](offset16.md) makes this filter exact.

| Test among those 107 roots | Count |
|---|---:|
| No positive predecessor of n | 25 |
| All odd starts in (S,S+W] merge by n | 107 |
| An odd ancestor of n in (L−W,S] | 8 |
| Qualified at n with lower endpoint L | 8 |
| Odd weighted loss through H below H−L | 11 |
| Both-parity weighted loss for the chosen target below H−L | 11 |

The same eight roots passed the ancestor and qualification tests.
They were 2100000607, 2100000999, 2100001077, 2100001337, 2100001359,
2100001409, 2100001763 and 2100001773. For each one a separate divisor-pair
count checked that every odd start in (S,S+W] visits n and that all
starts in that window reach a common target. The other three weighted
successes at 2100000651, 2100001323 and 2100001935 reached H from L via
another predecessor. Their measured ancestor spans at n were 160, 1752
and 0, too short to include L. No independence or density estimate is assumed.

## From a local path to every odd landing

[odd_gate_of_offset16](../lean/E414/Offset16.lean) uses a weaker deadline
than the experiment. Write a = b−1. Assume 19680 S ≤ W⁴, a²+W ≤ S < H
and that odd starts in (S,S+W] merge by H. If any odd x in (a²,S]
reaches n and the arithmetic filter passes, every odd first landing
across a² hits H. The proof uses strict growth to transfer the hit
through the common point. The step bound puts all these landings at or
below S. No weighted inequality is required. Unbounded such gates would
imply every odd start hits a square by [odd_hits_of_gates](../lean/E414/Gates.lean).
The unbounded existence step remains open.

## Exact boundary for the largest successful root

For b = 2100001773 the two factors are 127·397·41651 and the prime
2100001777, with divisor counts 8 and 2. Let v be the last term of
the orbit of H through H+W. The first start after S missing v is
m = H−576 = 4410007446603142953. It exceeds S+W. Every positive start
through S crosses into (S,S+W], hence reaches v. Every start strictly
between S and m was checked directly. By
[first_miss_of_window](../lean/E414/Offset16.lean), m also has no
positive predecessor. Any predecessor would be smaller than m and so
would reach v, impossible since its first step is m < v.

The implications are in Lean. The numerical hypotheses are checked
outside Lean by segmented prime factorization and by counting divisor
pairs independently. Both use descending reachability in the increasing
graph. The numerical bound concerns this particular v only.

## Replay

Run from the repository root with assertions enabled. The large scan
stores primes up to the last selected root. Reduce the thread count
for machines with limited memory.

```sh
set -eo pipefail
c=code/orbit/confluence
g++ -O3 -std=c++17 -Wall -Wextra -fopenmp "$c/edge_loss.cpp" -o /tmp/loss
g++ -O3 -std=c++17 -Wall -Wextra "$c/short_window.cpp" -o /tmp/short
OMP_NUM_THREADS=5 /tmp/loss --large 2100000001 2100002001 | sort -n > /tmp/roots
awk '$3 {print $1,$2,$9}' /tmp/roots | xargs -n 3 /tmp/short verify16
/tmp/short verify16 2100001773 549912 4410007446603693294
```

Columns are b, W, qualification flag, ancestor span, depth, merge flag
by n, odd loss, both-parity loss, v, and first miss after S (v+1 if
none through v). A first miss after S is certified global only when
the full crossing window succeeds. For the loss definitions see
[weighted crossing tests](edge_loss.md). Continuous integration checks
the largest witness by divisor pairs and tests the scan on a small range.
