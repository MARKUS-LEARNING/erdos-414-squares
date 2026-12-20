# Feederless runs of length (log X)^{1/2−ε}, via diagonal kills

**Status: Proved (informal), candidate.** Date 2026-12-20.
- It supersedes B2_quantitative.md (exponent 1/3).
- It rests on the same two analytic inputs as B2: Henriot's erratum, New Theorem 5, and Shiu 1980, Theorem 1 (ledger §1, §4).
- The new kill mechanism is **Formalized**: `kill_diagonal`, `kill_diagonal_block` and `exists_prime_not_dvd_of_prod_gt` in lean/E414/Diagonal.lean.
- Not expert-reviewed. Do not announce.

**Candidate Theorem B2½.** Fix 0 < ε < 1/2. For all large X, some J ∈ [X, 3X] has J², …, (J+m−1)² all feederless, where m = ⌊(log X)^{1/2−ε}⌋.

**Corollary.** d(k) ≥ (log k)^{1/2−ε} for infinitely many k (via `frontier_two_le`).

## 1. The idea (first principles)

At position t = J + i, a square offset d = u² factors the target:

  t² − u² = (t − u)(t + u).

Write u = i + s. Then t − u = J − s, **which does not depend on i**.

So every square offset on the "diagonal" s, meaning the pairs (i, (i+s)²) for i = 0, …, m−1, shares one linear form J − s.

One congruence on J (a prime power q^{ℓ−1} dividing J − s exactly) therefore fixes the q-adic valuation of all m targets on that diagonal at once. The second factor J + 2i + s ≡ 2(i+s) (mod q) is a unit when q > 2|i+s|.

**Why the 1/3 barrier came from squares.** B2q killed each square offset u² at each position i' with its own prime. Its exponent ℓ had to avoid dividing u + k for every |k| < m, which forced ℓ ≍ mL and made log M ≍ m²(log X)^θ.

**The fix.** Give each diagonal several primes q_{s,ℓ}, one for each small odd prime ℓ in a fixed set 𝓛, with exponent ℓ − 1. A pair (i, (i+s)²) survives only if *every* ℓ ∈ 𝓛 divides i + s. Once P := ∏𝓛 exceeds |i + s|, that is impossible (`exists_prime_not_dvd_of_prod_gt`). The exponents are now O(L) and independent of m, so log M ≍ m(log X)^θ.

## 2. Construction

Notation: L = log log X; A = 12; D₁ = (log X)^{12}; y = 48 log₂ log X ≈ 69L; Q = exp((log X)^{1/2}).

- **Non-square offsets.** S_ns is the set of even, y-smooth, non-square d ≤ D₁. As in B2, each pair (i, d) with i < m, d ∈ S_ns gets a Hensel class with a prime q_{i,d} ∈ [Q, 2Q], (d/q) = 1, and exponent ℓ(d) − 1, where ℓ(d) ≤ 25L. There are m·|S_ns| = m(log X)^{o(1)} such primes.
- **Square offsets.**
  - U is the set of even, y-smooth u ≤ √D₁, and Σ = {u − i : u ∈ U, 0 ≤ i < m}, so |Σ| ≤ m·Ψ(√D₁, y) = m(log X)^{o(1)}.
  - 𝓛 is the set of odd primes ≤ z, where z is least with P = ∏𝓛 ≥ (log X)^9. By Chebyshev, z ≤ 19L, which is < y.
  - For each s ∈ Σ and ℓ ∈ 𝓛, take a fresh prime q_{s,ℓ} ∈ [Q, 2Q] with the condition J ≡ s + q^{ℓ−1} (mod q^ℓ). This is linear: no square root and no quadratic-residue condition are needed.
- **The modulus.** M is the product of all prime powers above. J₀ comes from CRT, and J = J₀ + Mt with t ∈ (T, 2T], T = X/M.

**Modulus size.**
log M ≤ [m|S_ns|·25L + |Σ|·Σ_{ℓ≤z} ℓ]·log 2Q = m·(log X)^{1/2+o(1)} = (log X)^{1−ε+o(1)} = o(log X).
So M = X^{o(1)}.

**Number of primes.** K = m|S_ns| + |Σ|·|𝓛| = m(log X)^{o(1)}.

## 3. Regimes

Offsets are even (`feeder_offset_even`).

**R1, smooth d ≤ D₁.**
- Non-square d: killed by the Hensel class (`avoid_data`/`kill_one`, Formalized).
- Square d = u²: s = u − i ∈ Σ, and 0 < u ≤ √D₁ < P. Also q > 2√D₁, so q ∤ 2u. So `kill_diagonal_block` (Formalized) kills it.
- Contribution: 0.

**R2, d ≤ D₁ with a prime factor p > y.** By F2 (Formalized), r^{p−1} | f for some prime r, with b = p − 1 ≥ y.
- r ∤ M: the B2 count applies with an extra factor m. That gives 8m(log X)^{12+6−48} → 0, and rounding X^{o(1)}/T → 0.
- r = q (any CRT prime, exponent ℓ_q ≤ 25L < y ≤ b): n mod q^{ℓ_q} is fixed and uniform mod q^b. Since q ∤ d (q > D₁ ≥ d), x² ≡ d has ≤ 2 roots mod q^b. So the density is ≤ 2q^{ℓ_q − b}.
- Rough squares d = (i+s)² ≤ D₁ are in any case killed by R1's diagonal mechanism whenever s ∈ Σ, since |i+s| ≤ √D₁ < P.

**R3, d > D₁.** Markov plus second moments, as in B2. The content g of f_{i,d}(t) is the only change.
- **D₁ < d < Q^{1/3}.**
  - A non-square-type prime q_{i',d'} dividing g forces, by `coincidence_classification` (Formalized, under I2), either the same pair or d' a square. Both are impossible: d > D₁ ≥ d', and d' is non-square. So these primes never divide g.
  - A diagonal prime q_{s,ℓ} divides g only if q | (J+i)² − d and q | J − s. Then q | (i+s)² − d, and |(i+s)² − d| < q gives d = (i+s)², with |i+s| = √d < Q^{1/6} < q/2.
    - If some ℓ ∈ 𝓛 does not divide i + s, the pair is killed (`kill_diagonal_block`).
    - Otherwise P | i + s. Then τ(g) = ∏_{ℓ∈𝓛} ℓ = P, and the Shiu bound for this square d = w² (w = i + s) carries the factor P².
    - These d contribute ≪ m·(log X)^{15+o(1)}·Σ_{j≥1} P²/(Pj)⁴ ≪ m(log X)^{15+o(1)}/P² ≤ m(log X)^{−3+o(1)} → 0.
    - **This is why P ≥ (log X)^9 is needed, not just P > √D₁.** (With only P > √D₁ = (log X)^6, the bound would be (log X)^{+3}.)
  - Otherwise g = 1. The B2 bounds apply with a factor m: m(log X)^{−6+o(1)} (non-square, Henriot) and m(log X)^{−3+o(1)} (square, Shiu).
- **d ≥ Q^{1/3}.**
  - τ(g)² ≤ τ(M²)² = exp(O(K log L)) = exp((log X)^{1/2−ε+o(1)}).
  - log d ≥ (log X)^{1/2}/3, so τ(g)² = d^{o(1)}.
  - **ε > 0 is used here, and nowhere else.**
  - The sum Σ_{d≥Q^{1/3}} (log X)^{6+o(1)}·d^{−2+o(1)} → 0.

**Ranges.**
- Henriot: ‖f‖ ≤ (M + m)² + d = X^{o(1)} ≤ T^δ.
- Shiu: modulus ≤ M = X^{o(1)} < (MT)^{1−α}.
- Decoupling (I2): 4m²D₁ < Q and (Q^{1/3} + D₁ + m²)² < Q.
- Prime supply: Siegel–Walfisz for the non-square primes. The diagonal primes are any primes in [Q, 2Q], and K = m(log X)^{o(1)} ≪ Q/log Q of them are needed.

So the expected number of feeders in the block is o(1) over t ∈ (T, 2T], and some J = J₀ + Mt ∈ [X, 3X] works. ∎ (informal)

## 4. Where the new barrier is

The two constraints are:
- I8 (content for large d): m(log X)^{o(1)} ≪ (log X)^θ;
- the modulus: m(log X)^θ ≪ log X.

Balancing them gives θ = 1/2. Going past 1/2 needs either a better bound on τ(g) for d ≥ Q^{1/3} than τ(M²), or cheaper kills for non-square offsets (which, unlike squares, share no linear form).

## 5. Checks

- **Lean (Formalized, standard axioms):** `kill_diagonal`, `kill_diagonal_block`, `exists_prime_not_dvd_of_prod_gt`.
- **Second way (Python/sympy, full factorization):** s = 20, m = 10, 𝓛 = {3, 5, 7}, q = 31, 37, 41 (M has 24 digits), 4 random J in the class. All 40 of 40 pairs had v_q = ℓ − 1 exactly for every q and τ ≠ d.
- **Open:** everything inherited from the B2 analytic audit (ledger §1, §4). The informal steps above need the same expert reading.
