# Sieve details for the square-tree construction

This is a specialized derivation of `Prescription` in
[SquareTrees.lean](../lean/E414/SquareTrees.lean). The direct citation
of Zheng's Theorem 2 in [the main proof](square_trees.md) suffices.
Here we spell out the dependence of the constants. The covering and
dilation device is **Qi-Yang Zheng's**, sections 3–7 of
[Divisor counts and distinct prime factors on consecutive integers and
linear forms](https://hexagonmath.org/pdf/2612.03710v1).
We can omit the separate control of the number of distinct prime
factors and normalize τ with just one extra prime per vertex.
This is a check of the same method, not independent peer review.

## Input and goal

Use the consequence of D. R. Heath-Brown,
[Almost-prime k-tuples](https://doi.org/10.1112/S0025579300012584),
Theorem 1, specified by Zheng in section 3. For an admissible system
of k≥2 fixed integral linear forms with positive slopes and distinct
roots, infinitely many positive arguments give positive values with
squarefree product and between 1 and

    B(k) = ceil(log₂((3k²+4k+4)/2))

distinct prime divisors per value. Admissible means that at every
prime some input avoids the zeros of all forms. Only infinitude is
needed below.

For r=2d take the distinct shifts s_j=±1,…,±d in any order.
We want constants M,K depending on r alone such that for every
positive R divisible by M and any positive targets u_j we have

    τ(1+R(t+s_j)) = K u_j

simultaneously at arbitrarily large t. Use u_j=1 at negative shifts
to recover the Lean hypothesis.

## A finite choice of labels

Take m>2r large, E=m^r, k=r m^(r−1), b=B(k) and w=B(E).
Choose m so that m>r b^r log b, possible since b=O_r(log m).
A word e is a list of r digits from 0 to m−1. Deleting its jth
digit gives a vertex v(e,j) in layer j. Every vertex belongs to
m words. We can label every incidence (e,j) by h(e,j) in [0,b−1]
so that for every assignment c(v) in [1,b] some word satisfies

    h(e,j)+c(v(e,j))=b   for every j.

Indeed, independent uniform labels fail for any assignment with
probability at most b^k exp(−E/b^r)<1 by the union bound.
Fix such labels and M the product of primes through 2E.

## Overlapping copies of the shifts

Fix R divisible by M. Put q_j=R s_j. Take a large integer base Z and
define, numbering layers from 0,

    w_e = R Σ_l e_l Z^l,      a_e = −R Σ_l q_l e_l Z^l,
    D_e = P + w_e,            x_{v(e,j)} = a_e + q_j D_e.

The last expression is q_j P plus an integer independent of the deleted
digit. Within each layer those integers are distinct for sufficiently
large Z, since unequal digit lists give unequal polynomials. Different
layers are separated for sufficiently large P. All x_v are multiples
of R. The w_e are distinct.

Choose Y larger than 2E, the prime divisors of R, the absolute nonzero
differences of the q_j, of the w_e, and of the constant parts of x_v
within each layer. Require P=1 modulo R. For p≤Y not dividing R,
avoid P=−w_e modulo p for all words, possible since p>2E. Thus every
D_e has prime factors above Y. They are pairwise coprime. For p|D_e,
precisely the r selected vertices have x_v=a_e modulo p, by comparison
within each layer.

## Local factors

Set J=r(b+w). For each word reserve b+w distinct primes above Y per
layer, all reserves disjoint. Prescribe D_e=p² modulo p³ for its
reserved primes. Combining all conditions by the Chinese remainder
theorem gives P=P₀+Qy with Q the product of the specified coprime
moduli. Divide each D_e by the product of its reserved prime squares.
The resulting E linear forms are units at primes dividing Q by exact
valuation and separation. Other primes exceed E and exclude at most E
classes. Their roots are distinct. Apply Heath-Brown and fix a large P.
Each D_e now has J reserved primes of exponent two and z_e≤w other
primes of exponent one.

We next choose T=1 modulo R. For each word designate h(e,j)+z_e of
its reserved primes in layer j as active there. This fits the reserve.
At such a prime impose T+x_{v(e,j)}=p⁵ modulo p⁶. At all other
vertices of the same word the valuation is then exactly two, since
the difference is D_e times a nonzero shift difference prime to p.
At a reserved prime active nowhere require T+a_e=p²c modulo p³
with c avoiding the r residues that would raise a valuation. At an
ordinary prime of D_e require T+a_e=pc modulo p² in the same way.
These choices are possible since p>r. Nonmembers of the word are
units at all these primes.

Let A_v be the part of T+x_v supported on primes of all D_e. For a
selected vertex v=v(e,j), D_e divides A_v. In τ(A_v) division by
D_e changes each ordinary contribution by 1/2, each inactive one by
1/3 and each active one by 4/6. Altogether

    τ(A_v/D_e) = τ(A_v) 2^h(e,j) / 3^J.

Moreover τ(A_v)=3^(mJ) 2^a(v), where 0≤a(v)≤m(J+w). In fact each
incident word contributes J factors of 3, one extra factor of 2 per
active reserve at v and one per ordinary prime.

## Final normalization

Put C=m(J+w)+1. At each vertex of layer j choose a distinct fresh
prime p_v greater than every absolute vertex difference and impose
valuation 2^(C−a(v)) u_j − 1 at that vertex, using a congruence to
one power higher. It is a unit at the other vertices. Write U_v
for this prime power. Now τ(A_v U_v)=3^(mJ) 2^C u_j.

Combine all requirements as T=T₀+Q'ξ. The k integer forms
(T+x_v)/(A_v U_v) have distinct roots and positive slopes. They
are units at primes dividing Q' by the exact valuations, and every
other prime exceeds 2E>k. Apply Heath-Brown again. Write c(v) for
the number of prime factors of the resulting squarefree value at v.
Choose the word promised by the labels. Since D_e divides each
selected T+x_v, N=(T+a_e)/D_e is integral and N=1 modulo R.
Set t=(N−1)/R. At layer j, 1+R(t+s_j)=(T+x_v)/D_e, and its count is

    3^((m−1)J) 2^(C+h(e,j)+c(v)) u_j = K u_j,
    K = 3^((m−1)J) 2^(C+b).

This K was independent of R and of the targets. There are only finitely
many words, so t tends to infinity with ξ even when the word varies.
This proves the required specialization using the stated analytic input.
