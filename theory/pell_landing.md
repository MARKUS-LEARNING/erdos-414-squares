---
name: pell_landing
description: Why the orbit of 1 should hit about C·log X squares: Pell-near exits, Z-walk reach, landing rate
---
# Pell-near exits: reach and landing (2026-12-26)

## Setting (Known, elementary)
The orbit of 1 lives in H = {n ≡ 2 mod 4}. It leaves H only at n = 2s², s odd (Highway.lean;
also Szczupak 2026, Hyp6666 `Exits.lean`). From 2s² it moves in Z = {n ≡ 0 mod 4}. Inside Z it can
hit only even squares. The first candidate is k², k the next even integer above s√2, at gap
g = k² − 2s². It returns to H at the first n ∈ Z with τ(n) ≡ 2 (mod 4), which forces n = p·t² with
one prime p to an exponent ≡ 1 (mod 4) (Hyp6666 `notes/exits.md`, §"有多少个不同的起点").

## Three factors (status of each)
1. **Landing, once k² is reached: the generic rate 2F/μ.** Observed: P44a PASS (48 hits vs 45.4
   predicted, s ∈ [9·10⁷, 1.2·10⁹], fresh, pre-registered). Earlier P32 and P37 found the same for odd
   squares.
2. **Reach: P(the Z-walk gets to k²) ≈ exp(−g/Λ(s)).** Exploratory: Λ ≈ 7·10³ at s ≈ 5·10⁷ and
   ≈ 10⁴ at s ≥ 5·10⁸. Heuristic: each Z-step leaves Z with probability ≍ 1/log n (the density of
   p·t²), and the mean Z-step is μ ≍ log n. So Λ ≍ μ·log n ≍ (log s)². The ratio
   (20.5/17.7)² = 1.34 vs the observed 1.43 is consistent. P44b's failure is this growth.
3. **Exits: which s are exits of the orbit of 1.** By h(2m) = 2h(m), the exits 2s² of an H-segment
   are the odd squares s² hit by the conjugate odd orbit. Observed earlier: rate ≈ 3.6/ln(2s²) per
   odd s (NOTES, ρ_H).

**Update (P45, pre-registered, PASS):** from s ≈ 10⁸ to s ≈ 2.5·10⁹ the mean reach grew by 1.496 ± 0.054,
against 1.368 predicted by (log s)². The rivals "no growth" and "∝ log s" are rejected. The data lean
slightly faster, like L^{2.6±0.2} with L = ln(2s²) (exploratory).

## Consequence (Heuristic)
Pell pairs with 0 < g ≤ G and s ≤ S number about (G/(8√2))·ln S, so per unit of ln s there are
≈ Λ/(8√2) ≍ (log s)² exits that can reach their square. Each lands with probability ≍ 1/log s, and is
an exit of the orbit with probability ≍ 1/log s. The product is constant per unit of ln s, so
**Q(X) ≍ log X**, which is Conjecture A. The order matches; the constant needs all three factors
measured on one scale. The weakest link is factor 3: it assumes the orbit's exits are not biased in the
fractional part of s√2 (the "Open item: selection bias" in NOTES §11).

## What would change our mind
- Λ(s) growing faster than (log s)^{2+δ} would make Q grow faster than log X, unless the landing or exit factors shrink to compensate. Λ bounded would make Q ≍ log log X (now rejected by P45).
- A fresh failure of factor 1 for orbit-selected exits (not independent walks).

## Next falsification test
Pre-register Λ(s) at s ≈ 10¹⁰ from the zero-parameter formula Λ = μ_Z/p_exit, both measured on
independent Z-walks at s ≈ 10⁹, scaled by (log s)².
