# Pre-registration P22: averaged content in random-prime classes (B2₁ §3)

Frozen 2026-12-20, before any P22 data. (A 30-class exploratory run at smaller scale gave mean 1.066 and max 1.111. That run is the motivation and is excluded from this test.)

**Set-up.**
- m = 8.
- Non-square offsets S_ns = {6, 10, 12, 14, 18, 20, 22, 24, 26, 28, 30, 34}. Each pair (i, d) gets a Hensel class with a random prime q ∈ [5000, 10000], (d/q) = 1, and exponent ℓ(d) − 1, where ℓ(d) is the least prime ∤ d.
- Square offsets u² for u ∈ {2, 4, 6, 8, 10, 12}. Diagonals Σ = {u − i}. Each diagonal gets the primes for ℓ ∈ {3, 5, 7} (P = 105 > 12 + 8), each a random prime in [5000, 10000], with J ≡ s + q^{ℓ−1} (mod q^ℓ).
- All primes are distinct, and J₀ comes from CRT.
- Content: g_{i,d} = gcd(M², 2M(J₀+i), (J₀+i)² − d). Computed prime by prime as v_q(g) = min(2ℓ_q, v_q((J₀+i)² − d)).
- Statistic per class: R = Σ_{i<8} Σ_{50<d<10⁵, (i,d) not killed by construction} τ(g)²/d², divided by the same sum with τ(g) ≡ 1. Pairs killed by construction are excluded: d ∈ S_ns at every i, and d = (i+s)² on built diagonals.
- 30 classes, seed 2212.

**Prediction P22.** Mean R ≤ 1.25 and max R ≤ 2.

**What would change our mind.**
- Mean R > 1.25 or max R > 2 means content concentrates more than the d^{η} averaging bound allows at this scale. That would make B2₁'s averaging step suspect.
- The worst-case alternative is τ(M²)², which is astronomically larger. Any R near that scale falsifies B2₁'s mechanism.

**Second way.** For 3 classes, recompute 200 random g_{i,d} with a direct big-integer gcd and compare to the prime-by-prime τ(g).
