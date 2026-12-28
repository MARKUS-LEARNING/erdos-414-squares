# P51 — pre-registration: why the slope of Σa looks like 2.16, and the square-shift term

Frozen 2026-12-28, before any target window below was computed. Hash in `predictions/SHA256SUMS`.

## Background
a_k = #{1 ≤ j ≤ 2k−2 : τ(k² − j) ≥ j}. Hyp6666 proves Σ_{k≤K} a_k ≍ K log K; the constant is open.
Our data show a slope ≈ 2.16 per unit ln k (P28, P43). Split a_k = S_k + N_k, where S_k counts
the square shifts j = c² (k² − c² = (k−c)(k+c)) and N_k the rest.

**Conjecture (C = 2).** Σ_{k≤K} a_k ~ 2K log K. The excess over slope 2 at accessible sizes comes from
the square shifts, S_k ≍ (log k)^{2√2−2} = (log k)^{0.828}, plus a non-square depletion that cancels
part of it and fades only like 1/log log k. Derivation in `theory/sigma_a_constant.md`.

**Rival (R).** The slope is a true constant ≈ 2.16 and the square part grows like log k (exponent 1).

## Calibration (seen; computed with `code/annular/exitsets/p51/p51sq.c`, windows of 20000 k)
| k₀ | mean S | mean M (independence model) | S/M |
|---|---|---|---|
| 10⁵ | 8.2949 | 10.8454 | 0.7648 |
| 10⁶ | 9.5650 | 12.3782 | 0.7727 |
| 10⁷ | 10.8451 | 14.0447 | 0.7722 |
| 3·10⁷ | 11.4620 | 14.8367 | 0.7725 |

M(k) = #{c : τ(k−c)·τ(k+OFF+c) ≥ c²}: the second factor is taken from an unrelated block, with no gcd
or 2-adic coupling. Check against P30: on k ∈ (3·10⁷, 3·10⁷+5000], p51sq gives mean S = 11.4848,
identical to P30's measured squares (11.4848, from the p29_measure sieve).
The ratio 0.772 is a **fit** (seen data), used below as a constant.

## Targets (fresh)
Windows Wᵢ: k ∈ (10ⁱ, 10ⁱ + 20000], i = 8, 10, 12, 14 (C = 20000, certified if τ ≤ C on the sieved
interval). Window F: k ∈ (3·10⁸, 3·10⁸ + 2000], full a_k with p29_measure, JMAX = 65536.
(Five k at 2·10⁸ were looked at while timing the code; F avoids them.)

| id | prediction | fails if |
|---|---|---|
| P51a | S/M in each Wᵢ lies in [0.742, 0.802] | any window outside |
| P51b | β = ln(S(W₁₄)/S(W₈)) / ln(ln 10¹⁴/ln 10⁸) lies in [0.70, 0.95]; central 0.82 (leading term 0.828) | β outside; β ≥ 0.97 supports (R) |
| P51c | F: mean a = 42.461 ± 0.25, squares 12.689 ± 0.12, non-squares 29.772 ± 0.25 (P30 model, `data/annular/p51/model_sqrtY_300000000_300002000.txt`, run `p30_model 300000000 300002000 2000000 0 65536 200000`, 40 s) | any outside |
| P51d | F: mean a is closer to the model (42.461) than to the P43 straight line 34.835 + 2.174·(ln k₀ − ln(10⁷+500)) = 42.23, i.e. mean a > 42.345 | mean a ≤ 42.345 |

## Second methods
- S on F from p51sq must equal the squares column of p29_measure for every k (exact).
- sympy: full recomputation of S(k) for 5 random k in each Wᵢ (factorint of k ± c), exact match.

## What would change my mind
P51b with β ≥ 0.97, or S/M drifting outside the band upward with k, would mean the square term grows
like log k, and C = 2 would be in doubt. P51c failing high on non-squares would mean the non-square
depletion is smaller than the model says.
