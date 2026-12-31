# Square recurrence and doubling on a fixed orbit

31 December 2026. All proofs use only elementary facts about the map and the existing parity and doubling identities. No priority claim. See [OrbitTail.lean](../lean/E414/OrbitTail.lean).

Write xᵢ = h^[i](a), a positive start. SquareRecurs means that for every N there is i ≥ N with xᵢ a square. Strict increase makes this equivalent to infinitely many distinct square values.

## Universal coalescence

An odd start m that misses every square stays odd. Its doubled start follows 2h^[i](m) forever because h(2u) = 2h(u) for odd u. Their orbits are disjoint. In particular universal merging forces every odd start to hit a square. This strengthens the disjunction in Worlds.lean.

Every odd start hits a square if and only if every positive start reaches a multiple of four. Indeed a path starting at 2m for m odd first reaches 0 modulo 4 one step after the first square on the odd path. An odd start becomes even upon leaving its first square, and an even start either is already divisible by four or has this doubled form. Conversely apply the multiple-of-four property to 2m.

Thus universal merging is equivalent to the conjunction of odd square hitting and merging for all positive starts divisible by four. The latter concerns full trajectories, which may leave that residue class. Apply the two conditions to reach a pair of multiples of four and then merge them.

## The orbit of 1

For any positive start, recurrence holds exactly when arbitrarily late odd terms m have a doubled orbit that reaches a multiple of four. In the forward direction any square in a tail gives an odd term at that step or the next, and a later square exists. Conversely the doubled trajectory reaches a multiple of four only if m reaches a square.

Consequently, under odd square hitting, recurrence is equivalent to arbitrarily late odd terms. If recurrence fails under universal merging, every trajectory is eventually even and visits multiples of four arbitrarily late. Universal merging alone has not been shown to rule that out.

## A sufficient condition that can be counted

Call an odd value m paired if m and 2m both occur on the given orbit. If xᵢ=m and xⱼ=2m then j>i. The path from i to j must contain a first square y before j. All values from m to y inclusive are odd and reappear doubled starting at j. In particular y is itself paired and m ≤ y < 2m. The theorem paired_square_of_pair verifies this endpoint implication. Unbounded paired odd values therefore imply square recurrence. No converse is assumed.

A quantitative consequence is that pairs at m in [X,2X) force an odd square in [X,4X). Restricting to X = 4^r makes these witness windows disjoint. Counting occupied windows avoids treating the many copies in one odd stretch as independent evidence.

## Replay of the P50 census (exploratory)

The [program](../code/orbit/shadow_overlap.cpp) and [output](../data/orbit/shadow/overlap.csv) use the archived orbit-1 exits and square events below 10¹³. For each even square k² followed by an odd square r² we check whether r occurs as an exit root, meaning 2r² is on the orbit. Let s be the preceding exit root and w its recorded excursion span. The first odd path starts at h(k²). The second starts at s²+w/2, half of the first term back in the class 2 modulo 4. We sieve the odd arguments directly, merge the two sorted walks and check the common endpoint and recorded odd length.

All 11 odd squares after 1 have their doubles recorded. Across the 11 stretches, 11,176,751 of 11,176,773 odd terms lie in common suffixes. The unmatched prefix lengths are 1, 1, 0, 1, 9, 2, 0, 2, 2, 0, 4. Except for the first stretch the second walk starts no later than the first, so an unmatched term cannot have appeared doubled before this block. In the first stretch 14 is skipped by 12 → 18. The last stretch alone contributes 10,696,779 matches. These are dependent events, conditional on the archived paths and selected after observing the hits. There is no lower bound here for the number of future stretches.

This phenomenon is not automatic. Starting at 49, the trajectory passes from 90 to 102 and misses 98. Even starting at an even square does not suffice. Starting at 400 the next odd square is 441 and the orbit crosses 882 without landing on it.

Reproduce from the repository root with assertions enabled.

```sh
g++ -std=c++17 -O3 -Wall -Wextra code/orbit/shadow_overlap.cpp -o /tmp/overlap
gzip -dc data/orbit/p50/excursions_orbit1_to_1e13.txt.gz | /tmp/overlap | cmp - data/orbit/shadow/overlap.csv
```
