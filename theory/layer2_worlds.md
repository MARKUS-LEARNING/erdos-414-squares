# Li's second layer, seen through the parity worlds (2026-12-26)

Worlds (blueprint §2): O = odd, H = 2·O (n ≡ 2 mod 4), Z = 0 mod 4. A square-free-of-squares orbit keeps its parity (Formalized: `orbit_parity_const`).

## 1. Who can feed which square (Proved (informal), elementary; the H case is the gate shape already Formalized as `highway_exit` / L1)
Let n + τ(n) = m², with n not a square.
- n odd. Then τ(n) is even, so m² is odd. **Odd squares are fed only from O.** The GGPY squares (theory/fed_squares_ggpy.md) are of this kind.
- n ≡ 2 (mod 4), n = 2u with u odd. Then τ(n) = 2τ(u). If τ(u) is even, m² ≡ 2 (mod 4), which is impossible. So τ(u) is odd, u = s² is a square, and **n = 2s².** H feeds a square only through the Pell-type equation m² − 2s² = 2τ(s²).
- n ≡ 0 (mod 4). Even squares are fed from Z with no shape restriction. A GGPY-style triple can be built here too, with the power of 2 carried as a fixed factor; we have not done it.

## 2. Consequences for Layer 2
- **Odd orbits.** P37 (Observed, 559 independent walks at S ∈ [5·10¹², 3.4·10¹⁴]) shows odd orbits land on GGPY squares at the generic rate 2F/μ_orb.
  - There are about M/(log M)² GGPY squares with root ≤ M, and μ ≈ log M. So under (T) the expected number of GGPY landings by an odd orbit that stays odd diverges, like Σ 1/(log m)³.
  - Heuristic: odd orbits meet infinitely many fed squares *if they stay odd*. They usually don't: hitting any odd square sends the orbit to H.
- **The orbit of 1** lives in H, so it reaches squares only in two ways:
  - directly through n = 2s² with m² − 2s² = 2τ(s²);
  - or by an excursion into Z from an exit at 2s² that lands on an even square nearby.
  
  Our data agree: 1887 exits at 2s² on the orbit of 1 below 1.1·10⁹, of which 8 led to a square, all with k² − 2s² small (NOTES §1–§12).
  
  So Layer 2 for the orbit of 1 is our Conjecture A: it hits infinitely many squares, driven by Pell-near pairs (k, s). The odd GGPY squares are not on its path.
- **Direct H-feeding is sparse.** For each fixed d = τ(s²), the solutions of m² − 2s² = 2d with s ≤ X form O_d(log X) Pell orbits that grow like (1 + √2)^k. Infinitely many would need τ(s_k²) = d along an exponential sequence, a Mersenne-prime-type problem; d = 3 means s_k is prime. This is beyond current methods (Heuristic). The Z-excursion route is the realistic one.

## 3. What would change our mind
- An orbit-of-1 square reached neither directly from 2s² nor from a Z excursion started at an exit 2s² would contradict §1. That is impossible by the case split, so any such data point would mean a bug.
- If the Z-world GGPY analogue placed fed squares at k² with k² − 2s² small for infinitely many s, that would connect GGPY to Conjecture A. We have not found such a construction.
