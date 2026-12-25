# Route analysis: the large-prime obstruction in Track B (2026-12-25)

**Status: Heuristic (route analysis).** No new theorem. This records why the remaining log log K losses in Track B are hard to remove, so a later session does not retry the same routes blindly.

## Where the losses come from
Current state (all Proved (informal), candidates): K log K/log log K ≪ Σ|E_k| ≤ Σa_k ≪ K log K·log log K.
- **Lower bounds** (Theorems 5, 3″) see τ(k² − j) only through 2^{X}, with X the simple primes p ≤ z = K^{1/(C log log K)}. The model mass E 2^{X} ≈ log z = log K/(C log log K). The primes in (z, K] would supply the missing factor log K/log z ≈ C log log K, but the comparison with the independent model (Lemma L) needs P(s(k) > K^{1/4}) ≪ (log K)^{−A}. That forces z ≤ K^{1/(C log log K)}: with z = K^{c} at fixed c, that probability is a constant e^{−O(1/c)}, not small.
- **Upper bound** (Theorem 4′) loses log log K from the harmonic sum Σ_{j≤(log K)^{C}} 1/j in the Markov step τ/j.

## Routes tried on paper, and what they give
| Route | Idea | Best outcome | Verdict |
|---|---|---|---|
| R1. Gorodetsky's total-variation Kubilius model (arXiv 2608.14190) | TV distance u^{−θu} at u = log K/log z | z = K^{c log log log K/log log K}: loses log log K/log log log K | Small gain; constants must be checked for κ = 2 uniformly in j |
| R2. Bonferroni over large simple primes | Condition on the exact set of large simple primes in (z, z₂], inclusion–exclusion to depth D ≈ 10 log(log z₂/log z) | The CRT modulus ∏p² over D large primes must stay ≤ K^{1/4}, which forces log z₂ ≤ log K/(40 log log log K): loses about log log log K | Plausible, long, a gain of one iterated log only |
| R3. Rankin with real moments of τ for the upper bound | 1[τ ≥ j] ≤ (τ/j)^r per dyadic j-block, r = r(j) | Σa_k ≪ K log K·√(log log K), given Σ_k τ(k² − j)^r ≪ K(log K)^{2^r−1} uniformly (Henriot / Nair–Tenenbaum type, Known in form, uniformity in j to be checked) | Real gain (√ instead of full log log), but Rankin loses the local-CLT factor, so √(log log K) is its ceiling |
| R4. Sharp local law for τ (not 2^{ω}) on k² − j | Complex moments of τ(k² − j) over the full prime range | Would give Σa_k ≍ K log K | Needs Selberg–Delange-type asymptotics for τ^s on quadratic values, uniform in j ≤ (log K)^{C}; we know of no such result. **Open and hard** |

## Conclusion
Conjecture E (Σ|E_k| ≥ cΣa_k) and the sharp order Σa_k ≍ K log K both need R4-strength information about τ on polynomial values. R1–R3 give at most iterated-logarithm improvements. We stop here on Track B and record it as the natural stopping point for elementary methods.

What would change this assessment: a uniform Selberg–Delange theorem for Σ_{k≤K} τ(k² − j)^s, or a different certification of active j that does not go through small primes.
