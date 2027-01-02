# A sieve bound for even squares with short reverse cuts

**Status.** Candidate unconditional theorem with a written proof. No claim
of priority or independent review. [PellCut.lean](../lean/E414/PellCut.lean)
covers the local arithmetic implications. The Lucas sequence and sieve
arguments below are outside Lean.

## Statement

Let h(x)=x+τ(x) on positive integers, with τ the number of positive divisors.
Write C(L,H) if every positive even start at most L visits some square
of height at most H, including a possible visit at time zero. The square
may depend on the start. This is the predicate [Covered](reverse_cut.md).

All logs are natural. Fix

    0 < β < log(2)/(1+log(2)) = 0.40938…

For large X put N=⌈2 log X⌉, r=⌊(log N)^β⌋ and G=⌊exp(r)⌋.
Count positive even roots e ≤ X for which there exists an integer
0 ≤ L ≤ e² with e²−L ≤ G and C(L,e²). For some c=c(β)>0 the count is

    Oβ( N exp(−c r log log N) ).                                  (1)

In particular it is o(log X / (log log X)^A) for every fixed A>0.
The same bound holds if the allowed width is fixed, or if G is
replaced by any smaller nonnegative width. Even with this growing
width these very sharp boundaries are sparse among O(log X) indices
of a single fixed positive Pell family. The estimate is absolute across
all eligible families combined.

This concerns the distance **H−L** from the target to the covered
prefix. The width W used to certify a reverse cut by bounding τ is
a different quantity. An individual orbit need not cover a prefix.
The theorem supplies no upper bound of this strength on hits by the
orbit of 1, and does not exclude infinitely many short cuts.

## 1. A nearby doubled square

Discard e ≤ exp(20r), contributing at most exp(20r) roots. Hence L≥4.
Choose the largest x≤L congruent to 2 modulo 4. Then L−3≤x≤L.
To reach a square from x, the orbit must first visit 2b² for some odd b.
Indeed h(2m)=2h(m) for odd m, and h(m) stays odd until m is a square.
Since steps are positive,

    L−3 ≤ 2b² < e²,        1 ≤ g=e²−2b² ≤ G+3.

This is the Lean theorem `PellCut.near`. No common target for the even
starts was assumed.

## 2. Uniform parametrization

Put α=3+2√2. Repeatedly multiply e+b√2 by α⁻¹ as long as 3b−2e≥0.
The new coordinates are 3e−4b and 3b−2e. The first is positive and
strictly smaller since 2/3≤b/e<1/√2 at each such step. The norm g and
parities are preserved. At termination the seed f+s√2 satisfies
0≤s<2f/3, hence f²≤9g. There are O(G+3) possible integer pairs across
all g, by bounding both coordinates by 3√(G+3).

For a seed write

    e_i + b_i√2 = (f+s√2) α^i,           i≥0.

All e_i are even, positive and strictly increasing. We have
α^i/2 ≤ e_i ≤ 6√(G+3) α^i by positivity of both real embeddings
of the seed. For e=e_n≤X, n≤N. For each i=r,…,2r−1 and large X,

    G ≤ e_i² ≤ exp(10r) < 2e−1,          i<n.                    (2)

Indeed 2 log α>1 and 1+4 log α<10. All constants here are uniform
in the seed. Small discarded roots are accounted for at the end.

## 3. Many simultaneous divisor restrictions

Fix such i and put m=n−i and x=e_n²−e_i². By (2), x is even,
(e_n−1)²<x<e_n², and x≤L. Starting at x, the only possible square by
the deadline is e_n². Even the first step must therefore satisfy

    τ(x) ≤ e_i².                                                   (3)

Write α^m=A_m+B_m√2. Then A_m²=1+2B_m² and

    e_n=A_m e_i+2B_m b_i,
    x=B_m (2B_m e_i²+4A_m e_i b_i+4B_m b_i²).

In particular τ(B_m)≤τ(x). The Lean theorem `shifted_bound` proves
this inequality combined with (3) from the displayed norm, multiplication,
parity and size hypotheses.

Here the classical input is [Carmichael's primitive divisor theorem,
as stated in Yabuta, Theorem 1](https://www.fq.math.ca/Scanned/39-5/yabuta.pdf).
The sequence U_m=B_m/2=(α^m−α^(−m))/(α−α⁻¹) is the real Lucas
sequence with parameters (6,1), coprime with real distinct roots.
For d>12 there is a prime dividing U_d and no earlier positive term.
For d dividing m, U_d divides U_m by the geometric sum formula
(the quotient is an algebraic integer fixed by conjugation, hence an
integer). Primitive primes for different d are distinct.

For any k distinct primes >12 dividing m, each of their 2^k−1
nonempty subset products gives such a divisor d>12 of m. Thus

    2^(2^k−1) ≤ τ(B_m) ≤ exp(10r),
    k ≤ log(1+10r/log 2)/log 2 = (β/log 2 + o(1)) log log N.       (4)

This is the source of the gain. It applies simultaneously to r consecutive
index differences. The earlier coordinates used in (2) may grow with X.

## 4. A truncated sieve with explicit error

Set T=r log log N, J=2⌈10T⌉ and z=N^(1/(4J)). For primes r<p≤z
(take r>12), let I_p(n) indicate that p divides one of n−i for
r≤i<2r. There are exactly r distinct residue classes modulo p and at
most one affected shift for each p. Write S(n)=Σ I_p(n). By (4) each
eligible index satisfies

    S(n) ≤ (β/log 2 + o(1)) T.

On the other hand let λ=Σ r/p over these primes. By
[Mertens' reciprocal prime estimate](https://mathworld.wolfram.com/MertensSecondTheorem.html),

    λ = r(log log z − log log r + O(1)) = (1−β+o(1)) T.

Here log log z = log log N − log(4J), log J=(β+o(1))log log N,
and log log r=o(log log N). In particular z>r for large N.

Choose β/log 2 < a < 1−β and then a small constant t>0 so that
q=1−exp(−t) satisfies q(1−β)>ta. We can take t<1.
We detail the averaging because the number of shifts grows.
Taylor's formula for (1−q)^S at q=0, through even degree J, gives
an upper bound (the next derivative is nonpositive, or the polynomial
is exact). For a j-element prime set P the Chinese remainder theorem
gives exactly r^j residue classes modulo the product. On 1≤n≤N the
average of the product of the I_p over P differs from ∏(r/p) by
at most r^j/N. Summing the absolute errors through degree J costs at most

    (J+1)(rz)^J/N ≤ (J+1) N^(−1/2),

since r≤z. Extending the resulting truncated main sum to the full
product costs at most Σ_{j>J} (qλ)^j/j! ≤ exp(−10T) for large N,
using j!≥(j/exp(1))^j, λ≤2T and J≥20T. Consequently

    (1/N) Σ_{n=1}^N exp(−t S(n))
      ≤ ∏(1−qr/p) + exp(−10T) + (J+1)N^(−1/2)
      ≤ exp(−qλ) + exp(−10T) + (J+1)N^(−1/2).

Multiply by exp(taT) to bound the fraction with S(n)≤aT.
Since T=o(log N), this is Oβ(exp(−c₁T)) for some c₁>0.
No independence of divisor counts or of orbit points is used.

## 5. Summation and limits

There are O(exp(r)) seeds. For each, the eligible indices are a subset
of the same exceptional set bounded in section 4. Even counting all
representations, the total is

    Oβ( exp(20r) + exp(r) N exp(−c₁T) ).

Since r=o(T) and T=o(log N), this proves (1) with a smaller c.
In contrast, just enumerating Pell families gives O(exp(r) N).
The estimate (1) still grows without bound. A different argument is
needed for existence or for widths comparable to a power of log X.

## 6. Consecutive obstructions on every fixed family

There is also a deterministic result on the size of exceptionally
bad blocks. It uses the same difference identity and Carmichael's
theorem, with no averaging.

Fix any positive seed f+s√2 with f even, s odd positive and f²>2s².
For **each** fixed integer d≥2 let M be the product of d distinct
primes, m=M^k, and R=⌊k^d/32⌋. For every sufficiently large k and
every integer R≤i<2R set n=m+i, H=e_n². Then the positive even start

    x=H−e_i²

lies strictly between (e_n−1)² and H and jumps strictly over H in one
step. In particular C(L,H) fails for every L≥x. The miss distances
e_i² are at least exp(c k^d) for an absolute c>0 and all sufficiently
large k. Since log log H = k log M + O(1), this gives consecutive
blocks of order (log log H)^d **in the family index**, with failure
distances exceeding every fixed power of log H. The constants in this
comparison may depend on M and the seed. These are sparse subsequences.

Indeed m has (k+1)^d divisors. All but at most 12 supply distinct
primitive primes to B_m. By the factorization in section 3,

    log τ(x) ≥ ((k+1)^d−12) log 2,
    log(e_i²) ≤ 4R log α + O_seed(1).

Since (log α)/8 < log 2, the first bound exceeds the second for
large k. Also e_i² ≥ α^(2R)/4 and e_i² < 2e_n−1 eventually because
m grows exponentially in k. The same m works simultaneously for the
entire block. This proves the claim. A single forced miss at each
target suffices. The argument does not say that all starts miss.

## Arithmetic check

The [finite checker](../code/orbit/confluence/pell_cut.py) verifies
the factorization, divisibility and a concrete family of forced
overshoots with arbitrary-precision integers. It is independent of the
asymptotic proof.


Run `python3 code/orbit/confluence/pell_cut.py` from the repository
root. For seed (4,1), m=1296 and i=0,…,4 it extracts 25 pairwise
coprime factors greater than one from B_m. Each divides every tested
difference. Their subset products certify at least 33554432 divisors
without invoking the primitive divisor theorem. The offsets are
16, 256, 8464, 287296 and 9759376. This small demonstration uses
its own five indices, independently of the asymptotic choice of R.
