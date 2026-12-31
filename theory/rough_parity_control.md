# A rough-parity control at offset four

31 December 2026. This is a secondary check on a proposed statistic, separate from [parallel segments](parallel_segments.md). Informal deduction using the [joint Dickman theorem](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/lean/OAI/NumberTheory/JointDickman/PaperMain.lean) from OpenAI math, family 012. The parallel-segment build does not compile this result.

## Fixed cutoff in a genuine shift block

Take k = 4n + 2, k ≤ K, n ≥ 1. The shift j = 4 belongs to the block 2 < j ≤ 4 and

    k² − 4 = 16 n(n+1).

Set X = K². Retain prime factors strictly greater than X^(3/8) = K^(3/4), with multiplicity. Let b be their product and λ(b) = (−1)^Ω(b). Then along this progression the ordinary mean of λ(b) tends to

    (1 − 2 log(4/3))² = 0.1803156094… .

Indeed each of n and n+1 has at most one retained factor, since two would have product exceeding K^(3/2). The factor 16 contributes none for large K. If U and V indicate the two largest prime factors being at most the threshold, the sign is (2U−1)(2V−1).

To use the moving-threshold theorem, restrict to ηK ≤ n ≤ (K−2)/4 for fixed 0 < η < 1/4. For every sufficiently small δ > 0 and large K the common cutoff lies between n^(3/4−δ) and n^(3/4+δ) throughout this range. Subtract the natural-density counts at the two endpoints. Squeeze by the joint law and its marginal laws, then send δ and η to zero. The marginals tend to ρ(4/3) and the joint mean tends to ρ(4/3)². Here ρ is the Dickman function, with ρ(u) = 1 − log u on [1,2]. Expanding the product gives the displayed mean.

## Interpretation

This supplies a concrete arithmetic check on the [existing correction](../corrections/2026-12-31_review.md). Independence can coexist with a nonzero rough-part parity mean. A test program that expects this progression to approach zero would be miscalibrated.

The progression is only a subset of one shift. It has a reducible polynomial and a particular fixed cutoff. The other residue classes and j = 3 can contribute different signs. This proves neither a bias for the complete block nor an obstruction for irreducible quadratics at small cutoffs. The crossing-count constant and orbit recurrence remain open.
