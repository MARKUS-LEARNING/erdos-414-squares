# Rigidity of disjoint orbits under mixing at square heights

## The result and its hypothesis

For a positive start a and height H ≥ a, let Y(a,H) be the first term **strictly above** H. Call its parity the landing parity. A square at H has already caused a flip if the path visits H.

**SquareCutMix (open).** For each fixed pair a,b there is a threshold K(a,b) such that, for every square H ≥ K(a,b), equal landing parity implies that a and b eventually meet. There is no deadline on meeting. The threshold may depend on both starts.

Under this assumption the following alternatives are exhaustive and mutually exclusive.

1. All positive starts eventually meet.
2. There is a positive odd m whose orbit never visits a square. The paths from m and 2m are disjoint. Every positive start eventually shares a tail with one of these paths. For every t ≥ 0,

       h^[t](2m) = 2 h^[t](m),     h^[t](2m) ≡ 2 (mod 4).

This is rigidity of **eventual tails**. Two arbitrary representatives in different classes need not be doubles at equal time indices. Start each at its own meeting with the representative and allow for a further time shift. The two classes are disjoint because paths meeting a common third path eventually agree.

[SameParity](../lean/E414/SameParity.lean) concerns the parity of the original starts. That condition is equivalent to universal merging. The conditions here are about the current landing parity, which may change. See [the experiment corrections](../corrections/confluence_review.md).

## Proof

1. **Move the cut.** Raising H to H+1 leaves the landing unchanged unless the old landing was H+1. In that case the next landing is h(H+1), whose parity changes only at a square. Induction from a sufficiently late square therefore extends SquareCutMix to all late integer cuts. The converse is restriction. See [cut_mix_iff_square](../lean/E414/SquareCuts.lean).
2. **Exclude a late flip.** Two disjoint paths must have opposite landing parity at every sufficiently late cut. If one visits a large square s, the other skips it, so the latter has the same landing at s−1 and s. The first path flips between those cuts. This contradicts opposite parity on both sides. Both paths therefore eventually avoid all squares.
3. **Find the representatives.** The two tails have opposite parity. Start the odd one at m. For odd u, τ(2u)=2τ(u), so the trajectory of 2m is the exact double forever. Its parity separates it from m.
4. **Exhaust the classes.** Given any other start, choose one cut past both pairwise thresholds with m and 2m. Its landing agrees in parity with exactly one representative, which forces a meeting. Conversely the two disjoint representatives rule out universal merging.

[Lean statements](../lean/E414/Rigidity.lean) include avoiding_tail, two_classes, shadow_split_iff and all_meet_of_cut_mix_recurs. The last result means that one recurrent positive orbit suffices under CutMix. In particular the orbit of 1 would suffice. The theorem does not establish recurrence, SquareCutMix or the existence of a split.

## How the original local conjecture would suffice

The following implication is an informal argument. In the [original experiment](same_parity_confluence.md) the front consists of takeoff points m < B with h(m) ≥ B. Assume the stated local bound holds for every pair on all sufficiently high fronts, up to the first encountered square.

Choose B = k²+k. For large k every step starting below B has size less than k by the divisor bound τ(n) ≪ n^(1/4). Thus the front lies strictly above k². Its takeoff parities agree with the respective landing parities at the cut k² because there is no square in between. Also B + (log B)^C < (k+1)² eventually, so a square cannot interrupt before the deadline. Local confluence would yield SquareCutMix. Only the latter, weaker condition is needed for the rigidity argument.

## A finite test with a stricter deadline

The [annular scanner](../code/orbit/confluence/annular.cpp) checks every root k from 1 through 8,000. For s = k² it lists all distinct h(m) > s with 1 ≤ m ≤ s. These are exactly all possible landings of starts ≤ s. It separates them by landing parity and advances the smallest until all coincide or some term exceeds (k+1)². The maximum divisor count in the sieve is 720. Scanning the final 720 takeoff points is therefore sufficient. A nontrivial group has at least two distinct landings.

| Landing parity | Nontrivial groups | Missed deadline | Last root missing | Largest successful delay from k² |
|---|---:|---:|---:|---:|
| Odd | 7,888 | 0 | None | 771 at k = 5,940 |
| Even | 7,996 | 221 | 2,784 | 10,721 at k = 7,233 |

Both classes meet by the next square throughout 2,785 ≤ k ≤ 8,000. A missed deadline gives no evidence of permanent separation by itself. Even a successful scan at every tested height leaves the infinite quantifier open.

An [independent check](../code/orbit/confluence/annular_check.cpp) uses a linear prime sieve, enumerates takeoffs back to (k−1)² and compares the last term at or below the deadline on each path. The two methods agree on the aggregate counts and extrema.

The [verification workflow](../.github/workflows/ci.yml) compares these counts on every push. Compile locally with `g++ -O3 -std=c++17 code/orbit/confluence/annular.cpp -o /tmp/annular && /tmp/annular`.
