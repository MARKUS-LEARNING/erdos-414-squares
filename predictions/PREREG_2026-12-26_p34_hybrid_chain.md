# P34 pre-registration: a hybrid residue-chain model of the orbit τ-bias at 10¹³ (2026-12-26)

Frozen before any walk at 10¹³. Hash in `predictions/SHA256SUMS`.

## What happened since P33 (exploratory, at the already-seen scale 10¹²)
- **Monte Carlo chain** (`code/race/mc.c`). It reproduces the exact q = 3465 value (4.78% against 4.77%). Larger moduli give 45045 → 4.90% and 765765 → 5.05%. Classes become sparse at large q: about 13 members per class at 765765, so that value is not trusted.
- **Per-prime orbit diagnostic** (`pfreq.c`, 20 blocks at 2·10¹², 2.2·10⁷ steps).
  - Orbits over-visit multiples of 3 by 16%.
  - They over-visit multiples of every prime 5–47 by 0.4–1.9%, and the effect fades with p.
  - Observed excess there: 5.34%.
- **Per-prime chain product** (`pchain.c`: modulus 9 for p = 3, p² for 5 ≤ p ≤ 31, p for 37 ≤ p ≤ 1000). It gives 5.01% at 10¹². The product over p ≤ 11 is 4.57%, against 4.77% for the joint chain mod 3465, so the interactions between primes add about 0.2.
- **Hybrid:** the joint chain mod 3465 × ∏_{13≤p≤1000}(1 + e_p). It gives **5.21%** at 10¹², against 5.40% observed. That leaves a residual of **+0.19 percentage points**.

## Model at 10¹³ (frozen)
Model block [10¹³, 10¹³ + 2·10⁷); inputs are in `data/race/p34/`.
- Joint chain mod 3465: +4.73%.
- Per-prime product: up to p = 11 it is 4.538%, and up to p = 1000 it is 4.962%.
- Hybrid = 1.0473 × (1.04962 / 1.04538) − 1 = **+5.155%**.

## Design
- 150 independent walks, one in each block [10¹³ + b·10⁹, +2·10⁷) for b = 1, …, 150. Block 0 is the model block and is excluded.
- Seed 34, code `code/race/p33.c` (unchanged), with one odd-orbit walk per block as in P33.

## Predictions
| id | statement | rule |
|---|---|---|
| P34a | pooled orbit τ excess equals the hybrid value | within 5.155 ± 0.15 percentage points |
| P34b | the residual seen at 10¹² persists: observed − hybrid ∈ [+0.05, +0.35] percentage points | This is fit-based, since the residual was measured at 10¹². It is a comparison, not a model |
| P34c | frequency of 3 \| n on orbit points | 0.387 ± 0.002 |

The two rules cannot both pass unless the residual is in [0.05, 0.15], which would be an ambiguous outcome. **What would change my mind:**
- If P34a passes and P34b fails low, residue chains fully explain the bias.
- If P34b passes, a small extra correlation of about 0.2 percentage points remains beyond residue classes, and that would deserve a dedicated study.

## Second method
sympy re-walk of blocks 1 and 2.
