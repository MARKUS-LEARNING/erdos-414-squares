# A direct predecessor can require arbitrarily long incoming jumps

For h(x) = x + τ(x), call an integer n with h(n) = H a direct predecessor
of H. A direct predecessor need not have a short incoming step, even when
H is an odd square and the final step is bounded.

## Statement

There exists a **single** j in {64, 256} with this property. For every
K ≥ 0 there are arbitrarily large odd roots b such that, writing H = b²,

* h(H−j) = H, and
* h(H−d) > H for every 1 ≤ d ≤ K+256 other than j.

Consequently **every** two-step path x → h(x) → H has at least one step
longer than K. If its last step comes from H−j, the preceding step must
start strictly below H−K−256. Otherwise the final step alone exceeds K.
This argument also covers the case of no two-step paths at all.

The proof uses the published admissible-triple theorem of Goldston,
Graham, Pintz and Yıldırım, restated as [Theorem 1 here](https://arxiv.org/abs/2003.03661).
The Lean proof takes this sieve result explicitly as
[TripleSieve](../lean/E414/AdmissibleTriple.lean), specialized to the affine
substitutions used below. The original [three-form input](fed_squares_ggpy.md)
at a single progression would be insufficient. No uniform estimate in
the modulus is needed. The argument fixes K before using the sieve.

**Scope.** This rules out a uniform bound for the last two steps at
every directly fed odd square. It leaves open the possibility that a
different infinite subfamily has short entries. It gives no counterexample
to orbit merging, no exclusion of long jumps, and no infinitude result
for the particular offset 16. It does not decide which j works.

## Construction

Set J = 2310x. Use the forms

    U = J+61,   V = 154x+3,   W = 30x+1.

The three values J+45, J+61, J+77 equal 15V, U, 77W respectively.
When two forms are each a product of two distinct primes exceeding
100, [the existing factorization argument](../lean/E414/FedGGPY.lean)
gives these exact steps.

| Successful forms | b | j | b²−j |
|---|---|---:|---|
| U, V | J+53 | 64 | (J+45)(J+61) |
| U, W | J+69 | 64 | (J+61)(J+77) |
| V, W | J+61 | 256 | (J+45)(J+77) |

We must prepare all three possibilities before knowing which pair
the sieve supplies. For each row with b = J+i and every other deficit
d from 1 through D = K+256, force

    τ((J+i)²−d) ≥ D+1.

**Selecting a prime.** Choose a fresh prime q > d+2310 for which d is
a nonzero quadratic residue. For example, take P divisible by 2d, all
previous primes and (d+2310)!, and take any prime divisor of dP²−1.
Then (dP)² ≡ d modulo q. Write r for that root.

**Choosing a sign matters.** We need J ≡ ±r−i modulo q without forcing
any J+t to vanish for t in {45,61,77}. If both signs fail, there are
t,u in this set with t+u ≡ 2i and d ≡ (i−t)² modulo q. Our bound on q
makes both equalities literal. The only options are the prescribed
deficit in the table or the zero deficit at i=t=u=61. Both are excluded.
For example, when i=53 and d=576, choosing J+53 ≡ −24 kills J+77.
The other sign works.

**Combining the constraints.** Lift the safe root to a square root of d
modulo q^(D+1) by Hensel lifting. This is possible because q does not
divide twice the root. Impose the lifted congruence on J+i. The
Chinese remainder theorem gives one class J ≡ R modulo M for all the
constraints, using a different prime for each. For sufficiently large J
the forced positive numbers each have at least D+1 divisors, since they
are divisible by q^(D+1). The [progression proof](../lean/E414/Isolated.lean)
is independent of the sieve.

**Admissibility after restriction.** All primes dividing M exceed 2310.
Solve 2310A ≡ R modulo M and put x = A+Mt. A prime dividing M divides
none of the three forms by the sign choice. For a prime outside M the
substitution runs through every residue. The products UVW at x=0 and
x=1 are coprime, so at least one of them is nonzero modulo that prime.
Thus every prime has an allowed residue. The forms remain distinct,
nonproportional and of positive slope. Apply the admissible-triple theorem
to get arbitrarily large x with a successful pair. This proves the
statement with j initially allowed to vary.

**Fixing j.** If 64 fails for some length and lower bound, request at
least that length and bound in every subsequent application. Only 256
can work. Shortening an interval preserves the property.

## Separate finite test at offset 16

For all odd b from 601 through 300001, independently count divisors
by trial division to find the smallest k > 0 with h(b²−16−k) = b²−16
when h(b²−16) = b². Test even k only. The fourth-power bound gives
k⁴ ≤ 19680(b²−16), which confines the search strictly between consecutive
squares, where parity is preserved. A reported zero means no predecessor.
The [qualification test](offset16.md) is computed separately.

| Group | Direct | No incoming step | Minimum k > 16 | k > 64 | k > 256 |
|---|---:|---:|---:|---:|---:|
| Qualified | 5170 | 0 | 454 | 78 | 7 |
| Other | 25887 | 7446 | 2015 | 333 | 13 |

The threshold columns count only cases with an incoming step. The largest
minimum k was 384. Among qualified cases the roots were 152935, 183805,
199505, 210769, 217055, 233255 and 286445. Here k+16 = 400, so the
earlier start equals (b−20)(b+20). Six of the seven roots are divisible
by 5. In these cases the two factors share 5, so simply multiplying
their divisor counts would be wrong. At b = 152935 the product has
factorization 3³·5²·7·11·17·103·257 and divisor count 4·3·2⁵ = 384.

### Replay from the repository root

```sh
set -eo pipefail
c=code/orbit/confluence
g++ -O3 -std=c++17 -Wall -Wextra -fopenmp "$c/edge_loss.cpp" -o /tmp/loss
g++ -O3 -std=c++17 -Wall -Wextra "$c/entry.cpp" -o /tmp/entry
OMP_NUM_THREADS=6 /tmp/loss --offsets 3 300001 | /tmp/entry > /tmp/entries
awk '{n[$2]++; z[$2]+=($3==0); a[$2]+=($3>16); b[$2]+=($3>64); c[$2]+=($3>256)}
     END {for(i=0;i<2;i++) print i,n[i],z[i],a[i],b[i],c[i]}' /tmp/entries
awk '$2 && $3>256' /tmp/entries | sort -n
```

The columns are root, qualification flag and minimum incoming step.
The finite experiment is external to Lean.
