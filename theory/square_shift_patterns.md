# Square shifts via exact prime patterns

**Candidate replacement for Proposition S⁻.** Informal analytic argument superseding §1 of C2_next_steps_2026-12-29.md. No claim of priority.

For integer X tending to infinity let S_k count positive c with c² ≤ 2k−2 and τ(k²−c²) ≥ c². The proposed bound is

    ∑_{X<k≤2X} S_k ≫ X (log X)^{2√2−2}.

This would remove the lower bound's log log X loss. The upper bound in sigma_a_constant.md still has such a loss. Neither estimate determines the leading constant for all shifts or the fate of an individual orbit.

## 1. Certificates

Fix a large absolute B > 3. Let z = X^δ with δ > 0 sufficiently small and fixed. Write P for the primes B < p ≤ z. For each pair (k,c) record exactly the set

    s(k,c) = {p ∈ P : p divides k²−c² and p does not divide c}.

Index patterns by their squarefree product d, including d = 1. Put r = ω(d). Retain d ≤ X^{1/4} with ∑_{p|d} 1/p ≤ 1/4. Take 1 ≤ c ≤ floor(2^{r/2}) coprime to d. For each such c and X < k ≤ 2X having that pattern,

    c² ≤ 2^r ≤ d ≤ X^{1/4} ≤ 2k−2,     τ(k²−c²) ≥ 2^r.

The last inequality counts squarefree divisors supported on the pattern. Each pair has a unique pattern even when p divides both k and c. The sieve below deliberately ignores every prime dividing c.

## 2. Lower sieve with explicit remainder

For fixed d,c let N(d,c) count those k. First impose d | k²−c². Sieve out the primes in P not dividing cd. For any squarefree e supported on these remaining primes the count imposing de | k²−c² is

    X 2^r/d · 2^{ω(e)}/e + R_e,    |R_e| ≤ 2^r 2^{ω(e)}.

Each prime has exactly two distinct roots ±c. Combine by the Chinese remainder theorem and count the resulting classes in an interval of length X. The sequence k²−c² is positive and strictly increasing here.

Use the [fundamental lemma of the combinatorial sieve, conditions C1 and C2 and theorem on page 1](https://websites.umich.edu/~lagarias/675notes/Estimate5-2015.pdf). The main parameter is X 2^r/d. The local density is 2/p on eligible primes and zero elsewhere. For 2 ≤ w ≤ y the reciprocal product over eligible primes in [w,y] is bounded by

    (log y / log w)^2 (1 + O(1/log w)).

This follows from Mertens' product theorem and the convergent correction ∏(1−1/p)^2/(1−2/p) over p > B, whose tail from w is 1 + O(1/w). Omitting primes can only decrease the reciprocal product. Choose u = 1/(4δ) large enough that the relative sieve error is below 1/2 uniformly. Put D = z^u = X^{1/4}. Hence

    N(d,c) ≥ (X 2^r / (2d)) ∏_{p∈P, p∤cd}(1−2/p) − O(2^r D log(2D)).

Here ∑_{e≤D} 2^{ω(e)} ≤ ∑_{e≤D} τ(e) ≤ D(1+log D). The product is ≫ 1/(log z)^2 by comparison with the full product. The relative remainder is O(X^{−1/2} (log X)^3) uniformly. Thus N(d,c) ≫ X 2^r/(d (log z)^2).

## 3. Retained mass

Of H = floor(2^{r/2}) possible shifts, at most ∑_{p|d} floor(H/p) ≤ H/4 fail coprimality. Since H ≥ 2^{r/2}/2, adding the disjoint counts gives

    ∑ S_k ≫ X/(log z)^2 ∑_{retained d} (2√2)^{ω(d)}/d.

Set w(p) = 2√2/p and g(p) = 4 log p/log X + 4/p on P, and zero elsewhere. The total weight over all subsets is Z = ∏_{p∈P}(1+w(p)) ≍ (log z)^{2√2} by Mertens' theorem. Normalize by Z to get an exact probability measure on patterns with inclusion probabilities w(p)/(1+w(p)). No independence assumption about integer residues is involved.

The expected sum of costs g is bounded by ∑ w(p)g(p) ≤ 8√2 δ + O(1/log X) + 8√2 ∑_{n>B} n^{−2}. Choose B large and then δ small enough that this is at most 1/2 for large X. By Markov's inequality at least half the weight satisfies ∑ g(p) ≤ 1. This implies both truncations in §1. Substitution yields the claimed exponent since log z = δ log X.

## 4. Finite verification boundary

For each retained pattern use H as above and L the floor of the lower bound c₀ X 2^r/(d (log z)^2) in §2 for a uniform c₀ > 0. This tends to infinity uniformly, so rounding loses at most a factor of two. Thus H² ≤ 2X and (H − ∑ floor(H/p)) L ≥ A ∏_{p|d} w(p) with A = 3c₀ X/(16 (log z)^2).

The finite reduction uses i = c−1. It takes the individual sieve column bounds, the cost bound and the numerical rate inequalities as hypotheses. The lower sieve, justifications of these numerical hypotheses and Euler product asymptotics remain informal.
