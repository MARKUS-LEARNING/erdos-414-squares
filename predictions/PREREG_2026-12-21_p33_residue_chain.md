# P33 pre-registration: does a residue Markov chain explain the orbit τ-bias? (2026-12-21)

Frozen before any orbit walk at this scale. Hash in `predictions/SHA256SUMS`.

## Background
P32 found that odd orbits at 10¹¹ have mean τ 5.47% above generic odd numbers, in 400 of 400 walks. Orbit points are multiples of 3 with frequency about 0.388.

**Model (no fitting).** Treat m mod q along an odd orbit as a Markov chain. Its transition law is the *generic* law of (m, m + τ(m)) mod q over odd non-squares in the block. The predicted orbit mean τ is Σ_r π(r)·E[τ | m ≡ r].

Model outputs at 10¹² (block [10¹², 10¹²+2·10⁷), `code/race/markov.c` and `markov_pi.c`, `data/race/p33/model_1e12.txt`):

| q | 3 | 9 | 27 | 81 | 15 | 45 | 105 | 315 | 1575 | 3465 |
|---|---|---|---|---|---|---|---|---|---|---|
| excess % | 5.62 | 3.90 | 3.88 | 3.88 | 5.95 | 4.20 | 6.33 | 4.56 | 4.66 | **4.77** |

The 3-adic depth has converged by q = 9. Each extra small prime adds about 0.1–0.3 percentage points. **The frozen model is q = 3465 = 9·5·7·11:** π(3 | n) = **0.387**, excess = **+4.77%**.

## Design (code `code/race/p33.c`)
- **Blocks.** 150 independent blocks [X0_b, X0_b + 2·10⁷), with X0_b = 10¹² + b·10⁹ for b = 0, …, 149, seed 33.
- **Walks.** One odd-orbit walk per block, from a random odd non-square in the first tenth, until it hits a square or leaves the block.
- **Measured.** Steps, Στ, the number of orbit points divisible by 3, and the block's generic odd mean μ_odd,b.

## Predictions
| id | statement | rule |
|---|---|---|
| P33a | pooled frequency of 3 \| n on orbit points | 0.387 ± 0.005 |
| P33b | pooled τ excess (ΣΣτ/Σsteps)/mean(μ_odd) − 1 | in [4.27%, 5.27%] |
| P33c | discriminating: the observed excess is closer to 4.77% (residue model) than to 5.47% (P32's value at 10¹¹, used only as a comparison) | |

**What would change my mind.** If P33b fails high, with the excess near 5.5%, then residues mod small numbers do not explain the bias. That would point to a genuine dynamical correlation between consecutive orbit points beyond residue classes, which is new territory.

## Second method
sympy `divisor_count` re-walk of blocks 0 and 1, comparing steps, Στ and the count of multiples of 3.
