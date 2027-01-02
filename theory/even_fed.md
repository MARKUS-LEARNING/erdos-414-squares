# A lower bound for direct entries to even squares

**Status.** Written proof, pending independent review. No priority claim.
The [Lean file](../lean/E414/EvenFed.lean) treats the qualitative sieve input
as a hypothesis and checks the arithmetic of every pair. The quantitative
argument is outside Lean.

## Statement and scope

Write h(n)=n+τ(n), where τ counts positive divisors. For all sufficiently
large X, at least c X/(log X)³ distinct positive roots e≤X, for some
absolute c>0, satisfy

    e ≡ 2 (mod 4),    h(e²−d) = e²    for some d in {576,2304}.

Each incoming point is 4 modulo 8. There is no claim about which offset
occurs infinitely often. The result concerns roots up to X, hence square
targets up to X². It gives actual one-step entries from prescribed
distances. It supplies neither an earlier path to the incoming point
nor the prefix coverage of the [Pell sieve](pell_cut_sieve.md).
The lower and upper bounds are for different sets.

## Construction

This adapts the project's [odd-square triple](fed_squares_ggpy.md) to
the multiple-of-four part of the map. Put

    A=154x+13,    B=20790x+1763,    C=270x+23.
    135A=B−8,     77C=B+8.

Say a form succeeds if it is a product of two distinct primes above 100.
Two successful forms are coprime, since any common prime divides 8 or 16.
They are also coprime to all fixed multipliers below.

| Pair | Incoming n | e | τ of fixed multiplier | τ(n)=e²−n |
|---|---:|---:|---:|---:|
| A,B | 4860 AB | 6(B−4) | 36 | 576 |
| B,C | 2772 BC | 6(B+4) | 36 | 576 |
| A,C | 374220 AC | 6B | 144 | 2304 |

The multipliers are 36 times 135, 77 or 135·77. In particular
4860=2²·3⁵·5. The shared factor 3 between 36 and 135 is essential
and is counted only after combining exponents. Each successful form
contributes a further factor 4 to τ. Completing the square proves
the last column. B is odd, giving the asserted residues.
All three root families are disjoint and injective because B increases
by 20790 and the three shifts are −4, 0, 4.

## Source and qualitative conclusion

The external input is D. A. Goldston, S. W. Graham, J. Pintz and
C. Y. Yıldırım, [Small gaps between products of two primes](https://arxiv.org/pdf/math/0609615),
Theorem 2. For an admissible triple two forms simultaneously take
values with exactly two distinct prime factors, both large, infinitely
often. Our forms are primitive. At 2 and 3 take x=0. At any larger
prime at most three residue classes are excluded. Thus Theorem 2
already proves infinitude via the table. In Lean this specialization
is the explicit argument `EvenFed.Sieve`.

## Quantitative extraction

Theorem 2 as stated gives infinitude. The count below uses the positive
weighted asymptotic in its proof and an additional removal of small
prime factors. All equation numbers refer to the linked preprint.

Restrict to x=2310t. The three new forms L_i(t) meet the paper's
Hypothesis A. The slopes have common prime support Q={2,3,5,7,11},
their constants avoid Q, and their pairwise determinants have no prime
factors outside Q by the displayed shifts. Consequently the product F
of the three forms has exactly three roots modulo each p outside Q and
none at primes in Q. Let ν(d) count its roots modulo squarefree d.

On N<t≤2N take the paper's Theorem 2 parameters k=3, B_sieve=4,
η=1/144, P(u)=1+6u and R=N^(1/4)/(log N)^C for a sufficiently large
fixed C. Write w(t)=(Σ_{d|F(t)} λ_d)². By (3.5), Theorems 7 and 8,
and the positive J calculation on page 36,

    Σ_t (Σ_i β(L_i(t)) − 1) w(t) ≫ N (log R)³.                   (1)

Here β is the paper's restricted semiprime indicator. For large N,
β=1 ensures success in the table. We use the positive constant in
(1) only, with no uniformity in the triple required.

For clarity record the coefficient bounds and the removal argument.
Restrict divisors to squarefree integers avoiding Q, and put

    f(p)=p/3,   f₁(p)=(p−3)/3,

extended multiplicatively. Equations (3.10)–(3.14) give

    y_r = μ(r) f₁(r) Σ_{r|d} λ_d/f(d),
    λ_d = μ(d) f(d) Σ_s y_{sd}/f₁(sd)     with (s,d)=1.

Here μ is the Möbius function. The y_r are a fixed constant times
P(log(R/r)/log R) for r<R and zero otherwise. Hence |λ_d|≪(log R)³
by bounding the second sum with the product of 1+3/(p−3) over p≤R
outside Q and not dividing d. The factor f(d)/f₁(d) restores exactly
the omitted factors at p|d. The product bound follows from
[Mertens' estimate](https://mathworld.wolfram.com/MertensSecondTheorem.html)
and convergence of Σ_p 1/p². The same bound applies to Σ_{r<R} 1/f₁(r).

Fix p outside Q. On p|F(t), replace λ_d by λ_d+λ_{pd} on p-free
indices. The new transformed coefficients are y_r−y_{pr} for p∤r,
since f(p)−1=f₁(p). Counting residue classes as in (3.7)–(3.11)
therefore gives

    Σ_{p|F(t)} w(t)
      = (3N/p) Σ_{p∤r} (y_r−y_{pr})²/f₁(r) + O(R² (log R)^10).  (2)

Indeed the main quadratic form uses 1/f(lcm(d,e)), which factors as
Σ_{r|gcd(d,e)} f₁(r)/(f(d)f(e)). The rounding error for each pair
of indices is at most 3ν(d)ν(e), and Σ_{d<R}ν(d)≪R(log R)²
by counting ordered factorizations into three factors.

For p≤R^δ with 0<δ<1/2, indices r<R/p contribute
O((log p/log R)² (log R)³) to the inner sum of (2), by linearity of P.
On the remaining shell use

    Σ_{R/p≤r<R} 1/f₁(r) ≪ (1+log p)(log R)².

To verify this, majorize the squarefree weight by the convolution of
τ₃(n)/n with a nonnegative squarefree-supported multiplicative weight
g having g(ℓ)=9/(ℓ(ℓ−3)) outside Q and zero on Q. The prime coefficients
add to 3/(ℓ−3), and Σ g is finite by its Euler product. For each
convolution index write n=abc. Summing 1/c on an interval of ratio p
costs at most 1+log p, and summing 1/(ab) costs O((log R)²).
Here τ₃ counts ordered triples of positive factors.

Summing (2) over p≤R^δ now removes weight at most

    O(δ N (log R)³) + o(N (log R)³).

We used Σ_{p≤Y}(log p)/p ≪ log Y (also immediate by counting multiples
in log(⌊Y⌋!)), and R^(2+δ)(log R)^10=o(N). The implied constant of
the first term is independent of δ. As the signed multiplier in (1)
is at most 2, choose δ small and fixed so a positive proportion of (1)
remains after removing all such t.

For every remaining t, F(t)≪N³ has only Oδ(1) prime factors counted
with multiplicity. Thus w(t)≪δ(log R)^6. A positive summand needs
at least two successful forms. Dividing the remaining weighted mass
by the individual bound gives ≫ N/(log N)³ distinct t. Taking
N=⌊X/(30·20790·2310)⌋ ensures every resulting e≤X for large X.
Injectivity finishes the count.

## Finite check and the next missing step

Compile from the repository root with assertions enabled.

```sh
g++ -std=c++17 -O3 code/orbit/confluence/even_fed.cpp -o /tmp/even_fed
/tmp/even_fed
```

For the original x=1,…,10000 the pair counts were 316, 472 and 212.
For the first ten entries per pair, exact divisor-pair enumeration
checked the final step and all possible incoming steps to n, using
the [fourth-power bound](short_window.md). Respectively 9, 7 and 9
have an incoming step. The program prints the first two-step example
per pair, then the totals. The sample is selected and small.

For example 76429592728980 → 76429592729028 → 76429592729604.
The last number is 8742402². The positive lower bound above does
not imply infinitely many two-step examples, or membership of any
of these targets in the orbit of 1.
