# Parallel orbit segments inside a single square gap

31 December 2026. No priority claim. Write x₀ = a > 0 and xᵢ₊₁ = xᵢ + τ(xᵢ), where τ counts positive divisors.

## Statement

For every length L and every starting index T, there are indices i ≥ T and j > i + L, and positive integers d and N, such that

    N² < xᵢ ≤ xᵢ₊ₜ < xⱼ₊ₜ ≤ xⱼ₊ₗ < N² + N,
    xⱼ₊ₜ = xᵢ₊ₜ + d²                  (0 ≤ t ≤ L).

Here the last index in the inequality is j + L. Each segment has L steps and L + 1 terms. The two segments stay the same distance apart. They can be taken arbitrarily late. The claim allows N and d to depend on L, T and a.

**Why localization matters.** Every intervening term lies strictly between N² and (N+1)². Also N² + N ≤ 2N², so even the last term is less than twice the first. Thus neither a square hit nor a pair m, 2m can occur anywhere in this entire span. This rules out a local inference on the actual orbit, including the orbit of 1. It leaves open implications involving many windows or the whole tail.

## Proof

Use two results from [OpenAI math at a2bbc6fd79](https://github.com/openai/math/tree/a2bbc6fd79ca59f967fa6599169d1e688ca75185).

1. [Square-difference bound](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/lean/OAI/Combinatorics/SquareDifference/Main.lean). A subset of {0,…,N−1} with no positive square difference has at most C N^(1−c) elements for absolute c > 0 and C.
2. [Divisor growth](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/lean/OAI/NumberTheory/Ostmann/Arithmetic/DivisorGrowth.lean). For every ε > 0, τ(n) ≤ B(ε)n^ε for n > 0.

Fix q with qc > 2L + 4 and put ε = 1/(3(q+3)). Choose an integer D greater than B(ε), C and x_T + L + 3. Put M = D^q and N = D^(q+3). Below N³ every increment is strictly less than D².

Take the first index u with xᵤ > N². Strict growth ensures existence and u > T. The preceding increment gives xᵤ ≤ N² + D². For the next M(L+1) steps the orbit stays below N² + N by induction, since

    (1 + M(L+1))D² ≤ (L+2) M D² < N,     N² + N ≤ N³.

Sample M starting indices u + r(L+1), 0 ≤ r < M. Color each by its next L increments. There are at most D^(2L) colors. Translate every sampled value down by N². The translated values are distinct in {0,…,N−1}. If no two of the same color differ by a positive square, the total count satisfies

    M ≤ D^(2L) C N^(1−c) < D^q = M.

The strict inequality follows from C < D and 2L + 1 + (q+3)(1−c) < q. The contradiction gives two starts. Equality of the next L increments propagates their square difference. Sampling at stride L+1 ensures disjointness.

## Where the arithmetic is missing

A square displacement with **odd** root has endpoints of opposite parity. Thus a square must occur at some index from i through j−1. Arbitrarily late such pairs suffice for recurrence, even without any matched steps. See [recurs_of_late_odd_gaps](../lean/E414/ParallelOrbit.lean). This is a sufficient condition. No converse is assumed.

All the localized witnesses above have **even** root. More generally a class confined to one parity can have density 1/2 while avoiding odd square differences. Even a much stronger bound on sets avoiding all square differences cannot by itself force an odd square displacement. A strategy that presupposes both parities occur arbitrarily late is circular, since this already implies recurrence.

## Exhaustive finite check

[parallel.cpp](../code/orbit/parallel.cpp) computes τ by a divisor sieve and follows the orbit of 1 through 2,000,000. For each starting term a it tests every b = a + r² in range with positive integer r for orbit membership. For matches it counts equal displacements until the first mismatch, overlap or cutoff. The local row restricts the entire span to the open interval (N², N² + N). It is a subset of the even row. Counts are of starting pairs, with no independence assumption.

| Root or restriction | Pairs | Longest observed segment in terms | Starts | Root at maximum |
|---|---:|---:|---|---:|
| Even | 13,927,226 | 12 | 1,816,834 and 1,860,934 | 210 |
| Odd | 125,191 | 7 | 35,978 and 135,203 | 315 |
| Local | 138,163 | 8 | 1,346,190 and 1,346,514 | 18 |

For the local example N = 1160. The last term is 1,346,670, strictly below 1,346,760. The seven increments on each side are 32, 4, 48, 32, 16, 16, 8. The count of parity changes between every pair is checked against the parity of r. This is exploratory and does not bound future waiting times.

```sh
g++ -O3 -std=c++17 -Wall -Wextra code/orbit/parallel.cpp -o /tmp/parallel
/tmp/parallel
```

## Verification boundary

The [common argument](../lean/E414/Parallel.lean) takes the two estimates explicitly. [ParallelOrbit](../lean/E414/ParallelOrbit.lean) applies it to the project's h and proves the window exclusion and odd-gap implication. The [separate build](../.github/workflows/parallel.yml) compiles the upstream modules under their own toolchain, recompiles the same argument and supplies both estimates to [spiro_segments](../lean/bridge/Bridge.lean) for the literal map n ↦ n + n.divisors.card. The two builds use different Lean versions. No compiled objects cross between them.
