# Feederless runs of length (log X)^{1−ε}: averaging over the choice of CRT primes

**Status: Proved (informal), candidate.** Date 2026-12-20.
- It extends B2_half.md.
- It rests on the same analytic inputs: Henriot's erratum, New Theorem 5, and Shiu Theorem 1 (ledger §1, §4). It also uses Siegel–Walfisz, which is standard.
- Not expert-reviewed. Do not announce.

**Candidate Theorem B2₁.** Fix 0 < ε < 1. For all large X, some J ∈ [X, 3X] has J², …, (J+m−1)² all feederless, with m = ⌊(log X)^{1−ε}⌋.

**Corollary.** d(k) ≥ (log k)^{1−ε} for infinitely many k.

**Heuristic comparison** (Heuristic, not a test). Observed feederless runs are geometric with ratio about 1/3 (Observed, k ≤ 10⁵). That predicts the longest run up to K to be about log K/log 3. So, if B2₁ holds, the exponent 1 is the right order: the loss is only (log X)^{ε}.

## 1. What blocked 1/2

B2½ had two constraints:
- I8: τ(M²) ≤ d^{o(1)} for every d ≥ Q^{1/3}, which forces m(log X)^{o(1)} ≪ log Q;
- the modulus: m·log Q ≪ log X.

I8 is a **pointwise** bound. It asks that no single offset d have many CRT primes in its content g_d. But the content of f_{i,d} only matters in the **weighted sum** Σ_d τ(g_{i,d})²·d^{−2}. The CRT primes are ours to choose, from many eligible primes. A prime divides a given nonzero integer W with probability about ω(W)/(number of eligible primes), which is tiny. So on average over our choices the content costs only d^{o(1)}. Then I8 is no longer needed, and Q can be as small as exp((log X)^{ε/2}).

## 2. Construction (changes from B2½)

- Q = exp((log X)^{ε/2}). Siegel–Walfisz still applies, because the moduli 4d ≤ 4D₁ = 4(log X)^{12} ≤ (log Q)^{24/ε+1}.
- Every other parameter is as in B2½: A = 12, D₁, y, S_ns, U, Σ, 𝓛 (odd primes ≤ z, ∏𝓛 = P ≥ (log X)^9), exponents ℓ(d) ≤ 25L and ℓ ≤ 19L.
- **Random primes.** For each kill π, choose q_π independently and uniformly from its eligible set E_π, where:
  - for a non-square pair, E_π = primes in [Q, 2Q] with (d'/q) = 1;
  - for a diagonal prime, E_π = all primes in [Q, 2Q].
  Then condition on all q_π being distinct.
  - By Siegel–Walfisz, |E_π| ≥ Q/(8D₁ log Q) for X large.
  - There are K = m(log X)^{o(1)} kills, so the collision probability is ≤ K²·8D₁ log Q/Q → 0, and conditioning at most doubles any expectation.
- **Modulus.** log M ≤ K·25L·log 2Q = m(log X)^{ε/2+o(1)} = (log X)^{1−ε/2+o(1)} = o(log X). So M = X^{o(1)} for **every** choice.

## 3. Regimes

R1 and R2 are unchanged from B2½ and hold for **every** choice of primes. All of the following hold whatever primes are chosen:
- the kills (`avoid_data`, `kill_diagonal_block`, Formalized);
- the R2 counts, with the extra m factor 8m(log X)^{−30};
- the CRT-prime terms K·mD₁·Q^{−(y−25L)};
- the rounding term X^{o(1)}/T.

**R3 (d > D₁), with content averaged.** For a target (i, d), the content g = g_{i,d} divides M². Each CRT prime q_π that divides g contributes at most 2ℓ_π + 1 ≤ 51L to τ(g). A prime q_π can divide g only if q_π | W_π(i, d), where:
- for a non-square pair π = (i', d'), k = i − i': W_π = 4k²d' − (d − d' − k²)². This is nonzero unless k = 0 and d = d' (the same pair, which is killed), because d' is not a square.
- for a diagonal prime π = (s, ℓ): W_π = (i+s)² − d. This is nonzero unless d = (i+s)², the diagonal pair itself. Such a pair is killed if some ℓ ∤ i+s. Otherwise P | i+s, and this case is handled deterministically exactly as in B2½: contribution m(log X)^{15}P^{−2} ≤ m(log X)^{−3}.

For nonzero W, |W| ≤ 4(d + D₁ + m²)²·m² ≤ d³ for d > D₁ and X large. The number of primes in [Q, 2Q] dividing W is ≤ log|W|/log Q ≤ 3 log d/log Q. Hence

P(q_π | W_π) ≤ (3 log d/log Q)/|E_π| ≤ 24·D₁·log d/Q.

By independence, before conditioning on distinctness,

E[τ(g_{i,d})²] ≤ ∏_π (1 + (51L)²·P(q_π | W_π)) ≤ exp(K(51L)²·24D₁·log d/Q) = d^{η},

with η = 24K(51L)²D₁/Q = exp(−(log X)^{ε/2}(1 + o(1))) → 0. (Only non-exceptional W enter here; exceptional pairs are handled deterministically above.)

The R3 bounds (Henriot for non-square d, Shiu for square d) are uniform in the residue class J₀ (ledger §4). So

E_choice[Σ_{i<m} Σ_{d>D₁} P_t(τ(f_{i,d}) = d)] ≤ 2m·[Σ_{d>D₁} (log X)^{6+o(1)}·d^{−2+η+o(1)} + Σ_{u>√D₁} (log X)^{15+o(1)}·u^{−4+2η}] + m(log X)^{−3+o(1)}
 = m·(log X)^{−3+o(1)} → 0 for m ≤ (log X)^{1−ε}.

So some choice of primes makes the total o(1), together with the choice-free R1 and R2 bounds. For that choice, some t ∈ (T, 2T] gives a feederless block. ∎ (informal)

## 4. Which constraints remain

- **Modulus:** log M = m·(log X)^{ε/2+o(1)} ≪ log X, which forces m ≤ (log X)^{1−ε}.
- **Regime 3 sums:** m(log X)^{−3}, harmless.
- The I8 and decoupling inequalities of B2/B2½ are **no longer used**. The decoupling identity is still used, but only to show that W_π ≠ 0 off the killed pairs.

Getting m ≍ log X (the heuristic order) would need |S| = Ψ(D₁, y) to be polyloglog, not (log X)^{o(1)}. Equivalently, it would need cheaper ways to kill smooth non-square offsets.

## 5. Self-audit: where this could fail

1. **The averaging argument.**
   - Independence holds before conditioning.
   - The bound E[∏] ≤ ∏ E uses independence of the q_π across π. That is valid because each factor depends only on its own q_π, and W_π does not depend on the choice.
   - Conditioning on distinctness multiplies expectations by at most 1/P(distinct) ≤ 2.
2. **Content factor per prime.** v_q(g) ≤ v_q(M²) = 2ℓ_q, so τ-contribution ≤ 2ℓ_q + 1. ✓
3. **Henriot/Shiu uniformity in J₀:** ledger §4. These remain the analytic inputs to be checked by an expert.
4. **Siegel–Walfisz** with Q = exp((log X)^{ε/2}) and modulus ≤ 4(log X)^{12} = 4(log Q)^{24/ε}: within its range for fixed ε. Its constant is ineffective, which is harmless here.
5. **R2 at r = q with q ≥ Q:** q > D₁ still holds, since Q = exp((log X)^{ε/2}) ≫ (log X)^{12}. So q ∤ d and x² ≡ d has ≤ 2 roots mod q^b. ✓
6. **Kill conditions** q ∤ 2u, q ∤ 2(i+s): q > 2(√D₁ + m). ✓ (m ≤ (log X)^{1−ε} ≪ Q.)

**Exploratory sanity check** (not pre-registered; Observed). Setting: m = 5, non-square offsets S = {6, 10, 12, 14, 18, 20, 22, 24}, primes q drawn at random from [1000, 2000] with (d/q) = 1, and Hensel classes as in R1. Over 30 random prime choices, the content-weighted sum Σ_{i<m} Σ_{50<d<2·10⁴, d∉S} τ(g_{i,d})²/d², divided by its content-free value m·Σ 1/d², had mean 1.066 and maximum 1.111. So content costs about 7% at this scale, consistent with a d^{η} factor and far from the pointwise worst case τ(M²)². A pre-registered version (P22) at larger scale is still to do.
