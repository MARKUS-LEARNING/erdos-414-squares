# P54 preregistration: the parity-only window for the constant in C2 (frozen 2026-12-31 before any computation)

## Setup (route R4, `theory/parity_wall_methods_2026-12-30.md` §3)
C2 says Σ_{k≤K} a_k ~ C·K log K with C = 2. For n = k² − j, Σ_k a_k = Σ_j #{k : τ(k² − j) ≥ j}.
A sieve argument sees only congruence sums A_d = Σ_{d∣n} w(n) for d ≤ x^{1/2} (level 1/2, each j separately) and the
τ-mean (divisor switching). Selberg's parity example: the reweighting w(n) = 1 + ε_j λ(n), |ε_j| ≤ 1, leaves every
A_d and the τ-mean unchanged to first order (λ has mean zero on multiples of d when x/d ≥ x^{1/2}). It changes
the count for shift j by ε_j·D(j), where D(j) = E[λ(n)·1{τ(n) ≥ j}]. Choosing ε_j = ±sign D(j) gives the window
  C ∈ [C(1 − Δ), C(1 + Δ)],   Δ := Σ_j |D(j)| / Σ_j P(τ(n) ≥ j).
So no argument using only that information can pin C more precisely than ±Δ (a lower bound on the true width).

## Analytic prediction (derivation before data)
Poisson model: ω ~ Poisson(λ₀), τ = 2^ω, λ = (−1)^ω. Size-biasing by 2^ω gives ω ~ Poisson(2λ₀); the alternating tail
Σ_{i≥w} (−1)^i P(i) ≈ (−1)^w P(w)(w+1)/(w+1+λ₀); hence Δ_P(λ₀) → (1/2)·(2/3) = 1/3 as λ₀ → ∞.

## Predictions (fixed now)
- (a) |Δ_P(λ₀) − 1/3| < 0.02 at λ₀ = 100, and Δ_P is within 0.05 of 1/3 for every λ₀ ≥ 30.
- (b) Integers n ∈ [x, x + 10⁷), x ∈ {10⁹, 10¹²}: the split-half estimate of Δ lies in [0.15, 0.40].
- (c) Family: n = k² − j, k ∈ [10⁶, 10⁶ + 10⁵), every j up to the largest τ: Δ_fam = Σ_j |E_k λ(k²−j)1{τ(k²−j) ≥ j}| / E_k a_k
  (split-half estimate) lies within 30% of the integer value (b) at x = 10¹².
- Implementations: C for all; Python for x = 10⁹ with 10⁶ integers and for the family with k ∈ [10⁵, 10⁵ + 10⁴);
  the integer counts must agree exactly between C and Python on those runs.
Failure of (b) or (c) by a wide margin would mean the Poisson picture of the parity window is wrong at these sizes.
