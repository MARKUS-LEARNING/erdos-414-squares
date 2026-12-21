# P32 pre-registration: independent landing test for hypothesis (T) (2026-12-21)

Frozen before any walk in the target blocks. Hash in `predictions/SHA256SUMS`. This replaces P31's degenerate design (see `RESULT_2026-12-21_p31.md`).

## Design (code `code/race/p32.c`)
- **Blocks.** 400 blocks [X0_b, X0_b + 2·10⁷), with X0_b = 10¹¹ + b·10⁸ for b = 0, …, 399. Gaps of 8·10⁷ separate them, so walks in different blocks cannot share points: they are **independent**.
- **Per block.**
  - Compute τ exactly by sieve.
  - μ_odd,b = mean τ over odd non-squares in the block.
  - F(s) = number of even-offset feeders of each odd square in the block.
  - Run **one** walk from a random odd non-square start in the block's first tenth (xorshift, seed 7 + b), until it sits on a square (a hit) or leaves the block (censored).
- **Recorded per walk:** hit, odd squares crossed, ΣF over them, steps, Στ along the walk.
- **Timing check before freezing:** 2 blocks at base 2·10¹⁰, a different base not used here (`./p32 20000000000 100000000 2 20000000 7`). Both hit.

## Model (corrected from P31, frozen now)
An odd orbit lands on a given odd number with probability 2/μ_orb, where μ_orb is its own mean step. So a crossed odd square s² is hit with probability 2F(s)/μ_orb. Optional stopping gives E[hits] = E[Σ_w 2·ΣF_w/μ_orb,w].

## Predictions
| id | statement | rule |
|---|---|---|
| P32a | hits / Σ_w (2 ΣF_w / μ_orb,w) = 1, where μ_orb,w = Στ_w/steps_w | within [0.88, 1.12] |
| P32b | the version using the generic block μ_odd gives a **smaller** ratio than P32a, because orbits have larger τ than generic | direction |
| P32c | orbit τ-bias: Στ_w/steps_w > μ_odd,b in ≥ 70% of walks with ≥ 1000 steps, and pooled (ΣΣτ/Σsteps)/(mean μ_odd) − 1 ∈ [+2%, +9%] | both parts |

**What would change my mind.**
- If P32a fails, the renewal-landing hypothesis (T) is false at 10¹¹. The almost-all route then needs a different local model.
- If P32c fails, P31's +5.5% was a trunk artefact.

## Second method
A sympy re-walk (`divisor_count`, no sieve) of the walks in blocks b = 0–3, comparing hit, steps and Στ exactly.
