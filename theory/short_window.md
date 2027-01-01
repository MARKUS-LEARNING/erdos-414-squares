# A short interval that every earlier orbit enters

**Finite result.** Every positive start through **1,000,000,029,999,240,225**
reaches **1,000,000,030,000,380,194**. Each odd start in this prefix
therefore hits a square before reaching that value. The argument combines
a general [Lean proof](../lean/E414/ShortWindow.lean) and a
[finite check](../code/orbit/confluence/short_window.cpp) outside Lean.
It establishes neither infinite recurrence nor universal merging.

## Why 380,000 starts suffice

For each prime power p^e, bound (e+1)^4 by C(p) p^e.

| p | 2 | 3 | 5 | 7 | 11 | 13 | ≥ 17 |
|---|---:|---:|---:|---:|---:|---:|---:|
| C(p) | 41 | 10 | 4 | 3 | 2 | 2 | 1 |

Check e = 0 through 5 directly. From e = 5 onward the ratio
((e+2)/(e+1))^4 is at most (7/6)^4 < 2. Multiplying over distinct
prime divisors proves **τ(n)^4 ≤ 19,680 n** for positive n.

Choose a cut S and width W with W^4 ≥ 19,680 S. Every positive
orbit starting at or below S eventually crosses S. Its last step from
m ≤ S has length at most W, so it lands in (S,S+W]. If every integer
there reaches v, then so does every start through S. This works for
both parities. Infinitely high such cuts would prove #414 directly.
For infinite square recurrence it suffices that at unbounded even cuts
all even starts in the window reach a common square. This uses doubling
on any odd path avoiding squares, as in [shifted cuts](shifted.md).

For the finite check set b = 1,000,000,015, U = b², W = 380,000,
S = U−2W and the deadline H = U+W. Here W^4 = 20,851,360,000,000,000,000,000
and 19,680 S = 19,680,000,590,385,047,628,000. The test interval is
(S,S+W]. We checked this root after searching odd roots from 1,000,000,001.
There is no sampling or record claim.

1. Factor (S,H] using primes through b. Since H < (b+1)², any leftover
   factor is prime. In descending order assign each x its last orbit
   value at or below H. All W starts have the same last value v.
2. Independently count divisor pairs (d,x/d) with d² ≤ x and compute
   a Boolean reachability table from v downwards. Every start in the
   interval must be marked. Changing the target to v−1 fails. Reducing
   the width to 370,000 violates the width inequality and is rejected
   before testing trajectories.

The common target is even. A path from an odd start can change parity
only by leaving a square. The proof does not force the same first square
for every odd start and gives no square hit for an arbitrary even start.

## Separating local merging from hitting a square

Write b = a+1 with a positive and even, U = b². Choose S = U−2W
with a²+a ≤ S. Suppose all odd starts in (S,S+W] reach a common
v ≤ U. Every odd start between a² and S crosses S while still odd,
because there is no intervening square. This has two consequences.

* All odd starts in the [earlier band](shifted.md) meet by U.
* The orbit of a²+1 hits U **if and only if** the orbit of v hits U.
  For the last common term at or below U, this simply asks whether v = U.

The actual inputs needed for the shorter test are divisor counts at
offsets j from U, 0 < j < 2W. A step from U−j replaces j by
j−τ(U−j). Zero is a hit and a negative result is an overshoot. With
W = 12⌈√b⌉ the range of offsets grows as √b instead of b. The theorem
does not assume independence of these arithmetic values.

### Numerical comparison

The [scanner](../code/orbit/confluence/odd_band.cpp) shares an exact
divisor table for both calculations. The decision on the shorter interval
reads only the suffix of that table. It is compared against the original
seed and the earlier band. Of 50,000 odd roots from 3 through 100,001,
49,701 met the placement inequality a²+a ≤ S.

| Test on eligible roots | Count |
|---|---:|
| Odd starts in the shorter interval merged by U | 49,701 |
| U had a direct predecessor in [U−W,U) | 31,311 |
| U had exactly one such predecessor | 19,793 |
| The common path actually hit U | 6,722 |

**Failure at b = 603.** Here W = 300. The unique direct predecessor
363,601 reaches 363,609. Yet all odd starts in (363,009,363,309]
reach 363,603 and then 363,611. Even perfect local merging and a unique
direct predecessor can coexist with a missed square.

The unresolved arithmetic question is whether an unbounded sequence of
these short intervals sends its common path to zero deficit. Finding
infinitely many squares with direct predecessors would leave this
additional requirement. For #414 via odd hits, the separate square-cut
mixing hypothesis also remains open.

## Reproduction

Run from the repository root with assertions enabled. The automated
checks run the large witness by both methods and the band scan to 5,655.
The last command repeats the larger comparison.

```sh
g++ -O3 -std=c++17 -Wall -Wextra code/orbit/confluence/short_window.cpp -o /tmp/short
/tmp/short search 1000000001 380000 100
/tmp/short verify 1000000015 380000 1000000030000380194
g++ -O3 -std=c++17 -Wall -Wextra -fopenmp code/orbit/confluence/odd_band.cpp -o /tmp/band
OMP_NUM_THREADS=6 /tmp/band 100001
```
