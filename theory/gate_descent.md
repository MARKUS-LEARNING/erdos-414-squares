# Does capture force a smaller odd gate?

Yes, for the square cuts below. The converse fails. This is a necessary
condition on the [even gates](even_gates.md) used in the recurrence argument.

Take even r ≥ 4 and odd b with S = (r−1)² < 2b² < r². Write a = b−1 and A = a².
A landing at X is h(m) for some positive m ≤ X < h(m).

* **Capture** means every landing congruent to 2 modulo 4 at S reaches 2b².
* **Odd gate** means every odd landing at A reaches b².

Capture implies the odd gate, even without a path from 2b² to r².
[GateDescent.lean](../lean/E414/GateDescent.lean) proves this under
2h(A) ≤ S and formalizes a counterexample to the converse. The removal
of that spacing assumption uses the following separate paper argument
and [finite verification](../code/orbit/confluence/descent.py).

## What doubling transfers

An odd y in (A,b²) stays odd until it reaches or passes b². In that
interval h(2y) = 2h(y). If 2y ≤ S, follow the double through S. Its
landing is 2 modulo 4, hence captured. Halving the path gives a hit at b².

Now take an odd landing y = h(m) at A with 2y > S. If m is odd, 2m ≤ S
and 2y itself is a landing at S. Again apply capture and halve. An even m
producing an odd landing must be square. Any earlier even square is at most
(a−2)², hence its step cannot cross A by the divisor bound τ(m) ≤ 2√m.
The remaining possibility m = A is excluded by 2h(A) ≤ S.

## Removing the spacing assumption

Here a is positive and even. Since r > √2(a+1),

    S > (√2 a + √2 − 1)² > 2a² + a.

Failure of the spacing inequality therefore forces τ(a²)/a > 1/2.
For p^e exactly dividing a, its factor in this ratio is (2e+1)/p^e.
The factor decreases for e ≥ 1. Only p = 2 can exceed 1, and its maximum
is 3/2. Every odd prime factor must therefore contribute more than 1/3.
This excludes primes ≥ 11 and limits the exponents of 3, 5, 7 to 2, 1, 1.
The exponent of 2 is at most 4 since 11/32 < 1/2.

The resulting 48 tuples give only two spacing failures after checking
r = ⌊√(2b²)⌋ + 1 and its parity. Both contradict capture.

| (r,b) | 2b² | Takeoff and path past the target |
|---|---:|---|
| (10,7) | 98 | 81 → 86 → 90 → 102 |
| (44,31) | 1,922 | 1,846 → 1,854 → 1,866 → 1,874 → 1,878 → 1,886 → 1,894 → 1,898 → 1,906 → 1,910 → 1,918 → 1,926 |

Thus the implication holds for every pair in scope. This does not prove
that qualifying pairs exist arbitrarily high.

## Why descent cannot simply be reversed

At r = 8 and b = 5 the odd landings above 16 are 19 and 21. Both hit
25, and 50 → 56 → 64. Yet h(48) = 58 has already passed 50.

At r = 322 and b = 227 the odd gate holds, and the largest landing
congruent to 2 modulo 4 at S equals 103,058. But 103,038 → 103,054 →
103,070 misses. The takeoff is twice 51,519, already beyond A = 51,076
on the smaller scale. A gate only controls paths inherited from its cut.

At r = 650 and b = 459 every such landing is strictly below 421,362.
The largest is 421,350, yet 421,200 → 421,350 → 421,386 misses.

Across all 1,414 geometric candidates through r = 8,000, 268 have the
odd gate and 260 have capture. The eight differences occur at r = 8,
240, 322, 650, 664, 882, 4180 and 6768. Requiring the additional path
from 2b² to r² leaves seven odd gates and six captures. Only r = 8
separates these last two sets.

To advance in the reverse direction, isolate the landings at S whose
halves never appear on any incoming odd path from A before b². Proving
capture requires controlling these additional paths as well. Neither r = 322
nor r = 650 satisfies the extra path from 2b² to r², so it leaves open
whether that path plus the odd gate and no initial overshoot suffice.

## Stronger test

An [independent window scan](../code/orbit/confluence/descent_scan.cpp)
through r = 400,000 imposes the path from 2b² to r² first. For each odd b
there is only one possible r, namely ⌊√(2b²)⌋ + 1. The scan enumerates
all these pairs with even r, counts divisor pairs in each relevant window,
and uses the same takeoff bound as the [prefix check](even_gates.md).

Of 63 pairs with the path, nine have the smaller odd gate. Eight have
capture. The sole failure is still r = 8. Only eight cases test the
conjecture after excluding initial overshoot, so this is weak evidence.
The scan checks residue 2 only. Residue 0 can still defeat a full gate at
r = 30.

## Reproduction

Run from the repository root with assertions enabled.

```sh
python3 code/orbit/confluence/descent.py
g++ -std=c++17 -O3 -Wall -Wextra code/orbit/confluence/gates.cpp -o /tmp/gates
/tmp/gates
g++ -std=c++17 -O3 -fopenmp code/orbit/confluence/descent_scan.cpp -o /tmp/descent_scan
OMP_NUM_THREADS=6 /tmp/descent_scan 400000 | sort -n
```

Rows from the final command give r, b, capture (0/1), initial overshoot
(0/1) and the last failing takeoff (zero if none).
