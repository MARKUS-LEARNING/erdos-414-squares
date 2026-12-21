# P31 pre-registration: do odd orbits land on squares at the renewal rate? (2026-12-21)

Frozen before any orbit walk in the target block. Hash in `predictions/SHA256SUMS`.

## Why this matters
The blueprint (`theory/solution_blueprint.md` §3) reduces "almost all odd n hit a square" to one hypothesis, **(T)**: feeders of squares behave like typical points of the odd flow.
- Under (T), an odd orbit crossing an odd square s² lands on it with probability F(s)/μ.
  - F(s) = #{even j ∈ [2, 2s−2] : τ(s² − j) = j} is the number of feeders of s².
  - μ is the mean step of the odd flow.
- (T) also implies that the odd phase of a race ends after about μ/F̄ square crossings.

This test checks (T) and its renewal model on real orbits.

## Model (no fitted constants; code `code/race/p31.c`)
- **Block:** [X0, X0+L) with X0 = 10¹⁰ and L = 3·10⁷. τ is computed by an exact sieve.
- **Model inputs** (computed from the block's arithmetic only, before any walk; `data/race/p31/model.txt`):
  - μ_odd = mean τ(m) over odd non-square m in the block = **12.783944**;
  - the 74 odd squares in the block have ΣF = 74, so mean F = 1.000 and mean p = F/μ = 0.07822.
- **Walks:** NW = 3000 random odd non-square starts in [X0, X0+L/3), xorshift seed 31. Each orbit is walked until it sits on a square (a hit) or leaves the block (censored).
- **Prediction for walk w:** H_w = Σ F(s)/μ_odd over the odd squares s² crossed, including the one hit. By optional stopping, E[hits] = E[Σ_w H_w] if (T) holds.

## Predictions
| id | statement | rule |
|---|---|---|
| P31a | mean step along the walked odd orbits equals μ_odd | within ±1% of 12.784 |
| P31b | hits / Σ_w H_w = 1 | within [0.92, 1.08], and \|hits − ΣH\| ≤ 3√ΣH |
| P31c | censoring is rare | censored ≤ 2% of walks |

**What would change my mind.**
- If P31a fails, orbit points are arithmetically biased: the orbit-conditioned τ is not generic, which is Jordan's question A, here for odd orbits.
- If P31b fails, landing on feeders is not at the renewal rate, and hypothesis (T) is false as stated. The almost-all route would then need a corrected local model.

## Code check done before freezing (not a test)
`p31_mass.c`, which compares backward-tree masses of feeders and typical points, was run once at the tiny scale [10⁵, 1.6·10⁶]: R = 0.98 ± 0.34 (bootstrap), from 67 feeders. The masses are heavy-tailed, so this statistic is too noisy to test (T). The walk-based P31b is used instead.

## Second method (planned)
A Python re-walk of 100 walks using sympy `divisor_count`, with independent τ and no sieve, comparing the hit or censor outcome and the step counts.
