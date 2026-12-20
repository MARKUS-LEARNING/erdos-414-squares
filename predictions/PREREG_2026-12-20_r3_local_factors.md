# Pre-registration: Regime 3 moment, does the leading coefficient act only through local factors?

Frozen 2026-12-20, before any data was computed. Corrections go in a new dated file.

## Why
Ledger row L1 (theory/B2_ledger.md) asks whether Henriot/Li's bound for Σ_t τ(f(t))² depends on the polynomial f(t) = (c + Mt)² − d only through its local root counts ρ(p^ν). In particular, the large leading coefficient M² must not enter in any other way.

We cannot reach Henriot's range ‖f‖ ≤ T^δ numerically. We can, however, test the Euler-product heuristic behind it at fixed value size. The heuristic says that two progressions n ≡ c (mod M) and n ≡ s (mod P0), in the same n-window, have mean τ(n² − d)² in the ratio of their local factors at the primes dividing the moduli.

## Set-up
- n-window: [2·10⁹, 4·10⁹).
- Values n² − d < 1.6·10¹⁹. τ is computed exactly: sieve by primes ≤ 2.6·10⁶, then classify the cofactor as 1, a prime, the square of a prime, or a product of two primes.
- Offsets: d ∈ {38, 62, 94, 142, 206}. All are even non-squares.
- Test classes (GoodClass for d0 = 2, e = 2): M = q³ for q ∈ {7, 17, 23}. c is the least root of c² ≡ 2 + q² (mod q³), giving c = 59, 2267, 3547.
- Baseline: n ≡ 1 (mod P0 = 4999).
- Local factor: E_p(f) = E[(v_p(f)+1)²].
  - Generic n mod p^∞, p ∤ 2d: E_gen = 1 + ρ(2x/(1−x)² + x/(1−x)), where ρ = 1 + (d/p) and x = 1/p.
  - On the class: E = (v+1)², with v = v_q(c² − d) < 3, which is constant on the class.

**Predicted ratio** R_pred = mean τ² (class) / mean τ² (baseline) = [E_q(class)/E_q,gen] · [E_P0,gen/1].

| q | d | v | R_pred |
|---|---|---|---|
| 7 | 38 | 0 | 1.00120 |
| 7 | 62 | 0 | 1 |
| 7 | 94 | 0 | 1 |
| 7 | 142 | 1 | 1.89474 |
| 7 | 206 | 0 | 1 |
| 17 | 38 | 0 | 0.71996 |
| 17 | 62 | 0 | 1 |
| 17 | 94 | 0 | 0.71910 |
| 17 | 142 | 0 | 1 |
| 17 | 206 | 1 | 2.87640 |
| 23 | 38 | 0 | 1.00120 |
| 23 | 62 | 0 | 0.78065 |
| 23 | 94 | 1 | 3.12258 |
| 23 | 142 | 0 | 0.78065 |
| 23 | 206 | 0 | 1 |

## Prediction (P18)
For all 15 rows, R_obs / R_pred ∈ [0.85, 1.18].

## What would change our mind
- **P18 fails in a pattern that grows with M or with v.** That is evidence that the leading coefficient or the content enters beyond local factors. L1's uniformity would then be suspect, and Regime 3 would need rework.
- **P18 fails randomly.** Then the tolerance was too tight for the τ² tail, and we would report that plainly.

## Second way
A Python/sympy `divisor_count` check on ≥ 2000 random sampled n per class must agree exactly with the C τ.
