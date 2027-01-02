# Infinitely many two-step entries to squares, and arbitrary fixed depth

**Status.** Written proof using Qi-Yang Zheng's preprint, Theorem 2.
The [Lean file](../lean/E414/SquareTrees.lean) checks the deduction from
an explicit arithmetic hypothesis. It does not certify the external sieve.
The [specialized derivation](square_trees_sieve.md) gives a second way
to justify that hypothesis using Zheng's method. No priority claim.

## Two steps

For h(x)=x+τ(x), there are infinitely many distinct even roots e with

    (e−1)² < x < h(x) < h(h(x)) = e²,       e ≡ 2 modulo 4.

Both x and h(x) are 4 modulo 8. In particular the square is genuinely
the first one on this path. There is a single fixed positive integer D
such that the two jumps are 3D and D for all these examples.

### External arithmetic input

Qi-Yang Zheng, [Divisor counts and distinct prime factors on consecutive
integers and linear forms](https://hexagonmath.org/pdf/2612.03710v1),
Theorem 2 and section 8. Use the following consequence. For r primitive
integral linear forms of positive slope with distinct rational roots
there is a common positive multiplier K depending **only on r**.
For any positive integer multipliers u_j there are infinitely many
positive t with τ(L_j(t)) = K u_j simultaneously. We use the theorem
with all its exponent shifts set to zero and ignore its extra control
of the distinct prime counts. All forms here have content one.

The order of the quantifiers matters. A result allowing K to depend on
the coefficients or the requested u_j would not justify this application.

### Construction for two steps

Choose K for four forms. Put R=12K, m=Rt+1 and e=2m. Use

| Form | Prescribed divisor count |
|---|---:|
| m−R | K |
| m+R | 192 K |
| m−2R | K |
| m+2R | 576 K |

All four constants are 1 modulo R, and their roots are distinct.
For i=1,2 the two odd factors m±iR are coprime. Any common prime
would divide 2iR, hence R, yet each factor is 1 modulo R.

Set D=4R²=576K². The square minus i²D equals
4(m−iR)(m+iR). By multiplicativity and τ(4)=3,

    τ(e²−D)  = 3 K · 192 K = D,
    τ(e²−4D) = 3 K · 576 K = 3D.

Consequently e²−4D → e²−D → e². For all sufficiently large t we
have 4D < 2e−1. All starts then lie strictly above the preceding
square. The roots increase with t. This proves the assertion.

## Every finite rooted tree

Label the root 0 and the other vertices 1,…,d so that each parent
p(i) has smaller label than its child. Fix d≥1 before applying the
theorem. Take K for 2d primitive forms. Let F be any fixed multiple
of d!, R=6KF, m=Rt+1, e=2m and D=4R². For i=1,…,d use the pair

    τ(m−Ri) = K,        τ(m+Ri) = K · 48 F² (i²−p(i)²).

The same primitivity check works, and every prime dividing 2Ri
divides R because i divides F. Thus for n_i=e²−D i² we have

    τ(n_i)=144 K² F² (i²−p(i)²)=D (i²−p(i)²),
    h(n_i)=n_{p(i)}.

All n_i are distinct. For large t, Dd² < 2e−1, placing every nonroot
node in the same gap below the target. This realizes every prescribed
edge, with no exclusion of additional preimages outside the chosen set.
Taking p(i)=i−1 gives a chain of any fixed length d. Taking p(i)=0
gives unboundedly many direct predecessors of a single square as d
varies. These are infinitely many targets for each fixed tree.

For fixed d the count version of Zheng's theorem gives at least
c X/(log X)^{k_{2d}} such roots through X for all sufficiently large X.
Indeed t≤(X−2)/(2R) suffices and the map to e is injective.
The constants can be extremely large. No uniform estimate in d is used.

## Verification boundary

* `Prescription` is weaker than the quoted input. It allows a fixed
  M depending on d and only asks for slopes divisible by M. The direct
  application takes M=1. The specialized derivation uses a larger M.
* `position`, `separate` and `step` check the algebra, coprimality and
  divisor calculation. `realize` takes F=M d! and constructs the edges.
  `chains` gives unbounded starts and `two_step` includes the gap bound.
  The direct four-form example above uses F=2. The general Lean argument
  can use a different scale.
* The result leaves the [earlier short-cut obstruction](pell_cut_sieve.md)
  intact. A finite tree of selected points need not capture every
  incoming orbit. In particular the quantifiers give varying starts
  for each depth. They do not give infinitely many hits on the orbit
  of 1, or prove that any two orbits meet.
