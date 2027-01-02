# Nine consecutive pairs of square visits on the orbit of 1

**Finite lower bound.** Each row below gives two squares visited in succession
among the square terms of the orbit of 1. Other, nonsquare terms occur between
them. The search leaves gaps between rows. Together with the
[23 hits below 10¹³, including 1](orbit1_pell_note.md), these 18 distinct
hits give **at least 41 through 2,426,768,360,172,821,889**. There is no
claim of an exhaustive census above 10¹³ or of infinitely many hits.

[Lean proves the transfer from local windows](../lean/E414/SquareRoute.lean).
[The numerical hypotheses](../code/orbit/confluence/square_route.cpp)
are verified by C++ outside Lean. The proof uses no conjecture about
independence, orbit mixing, prime distribution or asymptotic hit rates.

## Exact overlap

In each row the orbit visits E−j, E, O−k, O in that order, where E=e²
and O=o². The steps of lengths j and k land exactly on the squares.
No other square occurs between E and O. The column s identifies the
earlier visit to 2s² on the way to E. The last column counts the
intervening roots excluded by the local test, including the approach to E.

| e | o | s | j | k | Excluded |
|---:|---:|---:|---:|---:|---:|
| 6252282 | 6252297 | 4421031 | 144 | 32 | 14 |
| 7055346 | 7055347 | 4988883 | 20 | 8 | 5 |
| 11364104 | 11364109 | 8035635 | 96 | 64 | 7 |
| 17189920 | 17189955 | 12155109 | 448 | 64 | 20 |
| 59174750 | 59174751 | 41842867 | 48 | 16 | 22 |
| 123247104 | 123247119 | 87148863 | 128 | 8 | 44 |
| 202102156 | 202102197 | 142907805 | 8 | 8 | 20 |
| 1301346356 | 1301346359 | 920190833 | 160 | 256 | 12 |
| 1557808818 | 1557808833 | 1101537179 | 72 | 8 | 17 |

For the fifth row, o−4 = 271·218357 and o+4 = 5·11834951. All four
factors are distinct primes, giving τ(o²−16) = 16. The window tests
place **3501651155911985 → 3501651155912001** on the actual orbit.
For the last row the visits to 2426768313438557124 and
2426768360172821889 are shared by **every positive start through
2426768248009639929**.

## Why the orbit cannot bypass the certified steps

The [short step bound](short_window.md) gives τ(x)⁴ ≤ 19680 x.
For root r use the cut S = r²−2W, with W⁴ ≥ 19680 S. Any positive
orbit starting through S first crosses S into (S,S+W]. It cannot
jump past that whole window.

1. **Establish the starting parity.** For an odd root f below e, all
   starts in its window reach a common even v in (f²,f²+W]. Consequently
   all positive starts through f²−2W, including 1, reach v. This alone
   says nothing about whether they visited f².
2. **Exclude earlier squares.** Suppose m is the first square reached
   from v. Its parity must be that of v. At its own cut, the crossing
   also has this parity. For each even root strictly between f and e
   we check that no even start in its window reaches its square. This
   contradicts any such first hit. Odd roots require no test here.
3. **Force the even step.** In the window for e every even start
   reaches 2s². Its explicit trajectory ends at E−j and then E. The
   possible earlier squares were excluded, so the actual crossing
   is even. In particular, this certifies a visit to E itself.
4. **Repeat from h(E).** This term is odd and lies strictly below the
   next square. Exclude intervening odd squares, then require every
   odd start in the final window to reach O−k. Verify h(O−k) = O.
   The checker explicitly tests the shared last predecessor. A shared
   endpoint would not by itself identify that predecessor.

The checker requires 3W < 2f, placing the end of each window's search
interval below the next root's cut. It also checks the cut inequalities
and the target and starting parities. The argument tests 161 excluded
roots in total. For the second application the common term h(E) is
already on every orbit from the first crossing window.

For the largest pair, f = 1557808797, W = 473640,
v = 2426768248011060786. Ten earlier even roots and seven earlier odd
roots are excluded. Only a small local interval at each root is needed.

## Verification

Keep assertions enabled. The two modes share the reachability logic.
One counts divisors by segmented prime factorization, the other by
enumerating divisor pairs including each square diagonal once. Both
were run on all nine rows. Continuous integration replays the first mode
on all nine and the second on the first five to limit runtime.

```sh
set -eo pipefail
c=code/orbit/confluence
g++ -O3 -std=c++17 -Wall -Wextra -fopenmp "$c/square_route.cpp" -o /tmp/route
export OMP_NUM_THREADS=5
/tmp/route factor 9 | sort -n > /tmp/factor.out
/tmp/route pairs 9 | sort -n > /tmp/pairs.out
diff -u /tmp/factor.out /tmp/pairs.out
```

Each line gives e, o, v, number of excluded roots, j and k.
The input constants f, e, o, W and s are in the checker.

## How candidates were selected

This exploratory search favors small positive e²−2s². The bounds were
chosen in stages. For each even e take s = floor(e/√2), require odd s,
then follow 2s² until reaching or passing e² or returning to residue
2 modulo 4. For the survivors test for a common landing across the
window at e, then look for nearby odd roots with common landings.
The earlier one supplies v. The later one is only a candidate for o.
The final checker separately requires exact hits and exclusions.

The optional [search](../code/orbit/confluence/search_routes.cpp)
uses the GNU Multiple Precision Arithmetic Library for probable-prime
screening. Neither the screen nor its floating-point estimates enter the
certificates. A missed candidate would affect search coverage only.

```sh
g++ -O3 -std=c++17 -Wall -Wextra -fopenmp "$c/search_routes.cpp" -lgmp -o /tmp/search414
/tmp/search414 3200000 80000000 30000
/tmp/search414 80000002 999999998 45000
/tmp/search414 1000000000 2100000000 60000
```

The screen returned 45, 47 and 15 candidates, respectively. The common
window searches returned 5, 2 and 2 rows. This is a selected sample.
An infinite result still requires proving that suitable local outcomes
occur together at unbounded roots.
