# P29 pre-registration: a no-fit two-component model for the mean of a_k (2026-12-21)

Frozen before any measurement of a_k for k in the target window. Hash in `predictions/SHA256SUMS`.

## Question
P28 found that the mean of a_k exceeds the generic τ-tail prediction H0. The excess grows with ln k. The exploratory split at k ~ 10⁵ (NOTES §37) was:
- square shifts j = s²: +4.40;
- non-square shifts: −3.83.

Can a model with **no fitted constants** predict the mean, and each of the two parts, at a scale nobody has computed?

## Model (code `code/annular/exitsets/p29_model.c`)
Here a_k = #{1 ≤ j : τ(k²−j) ≥ j}, so mean a_k = Σ_j P_j with P_j = Prob_k(τ(k²−j) ≥ j).

- **Shared principle.** At every prime p ≤ Y = 200, the valuation v_p(k²−j) follows its exact local law. That law is N_j(p^e)/p^e, where N_j(p^e) = #{x mod p^e : x² ≡ j}, using the closed form in `dens()`. The part of the number built from primes > 200 is treated as generic.
- **Non-square j.** Take a block of GN = 2·10⁶ consecutive integers m starting at K0² − 6·10⁶; the block is disjoint from every k²−j. Give each m the importance weight ∏_{p≤200} P_j(v_p = v_p(m)) / P_generic(v_p = v_p(m)). Then P_j = Σ_{τ(m)≥j} w / (GN · D_j), where D_j is the weight's mean under the block's own valuation frequencies.
- **Square j = s².** Write k² − s² = (k−s)(k+s), a product of two numbers of size k.
  - Draw a and b independently (4·10⁶ pairs per s, fixed xorshift seed) from the integers in (K0 − W − 200, K0 − 200]. This block lies just below the window and is disjoint from it.
  - Set τ = τ_{>200}(a)·τ_{>200}(b)·∏_{p≤200}(v_p(a)+v_p(b)+1).
  - Reweight each pair by ∏_p P_j(v_p = e)/P_indep(e), where P_indep(e) = (e+1)(1−1/p)²p^{−e}. Normalize the weights within the sample.
- **Parameters, fixed a priori.** Y = 200, GN = 2·10⁶, 4·10⁶ pairs. Nothing is fitted to a_k data.

## How the model was developed (honest history; this is not a test)
The model was developed on the window k ∈ (9·10⁴, 10⁵], whose per-j data existed (`data/annular/p28/perj_90000_100000.txt`; observed ā = 24.651, squares 8.21, non-squares 16.44). Each version below was adopted after seeing that data.

| version | square model | squares | non-squares |
|---|---|---|---|
| v0 | τ_odd(a)τ_odd(b), exact 2-adic law | 8.83 | 16.42 |
| v1 | + exact law at all p dividing 2s | 8.65 | 16.42 |
| v2 | exact local law at p ≤ 200, no size constraint | 9.23 | 16.42 |
| **v3 (frozen)** | reweighted independent pairs (above) | **8.13** | **16.42** |

v3 total: 24.556, which is −0.095 from observed. The non-square component was never changed.

**Check on an already-seen window** (seen in P28's exploratory table; the model was not tuned there). For k ∈ (9.9·10⁵, 10⁶], the model gives 29.847 (squares 9.540) against observed 29.761 (squares 9.55). The observed value used an uncertified cutoff j ≤ 2304.

## Target window (fresh)
- k ∈ (8·10⁶, 8.01·10⁶]: 10⁴ values of k, with k² ≈ 6.4·10¹³.
- j ≤ 32768. This is certified, because max τ(n) for n < 10¹⁵ is 26880. The measurement will also report the largest τ it sees.

## Predictions (model output `data/annular/p29/model_8000000_8010000.txt`)
| id | quantity | model | pass rule |
|---|---|---|---|
| P29a | mean a_k | **34.512** | within ±0.25 |
| P29b | mean # active square j | **10.724** | within ±0.15 |
| P29c | mean # active non-square j | **23.788** | within ±0.20 |
| P29d | model vs fit | the observed value is closer to 34.512 than to 34.28 | 34.28 is P28's fitted linear-in-ln k excess (0.165/unit) extrapolated from 0.99 at 10⁶: a fit, used only as a comparison |

For reference, H0 (generic τ-tail on the block) = 32.944, and mean(2 ln k + 2γ) = 32.946. The model therefore predicts an excess of +1.57 over the "Σ a_k ~ 2K log K" scale. If the model passes, that supports the view that the excess is produced by local arithmetic plus the two-factor shape of square shifts, with no extra correlation. It still would not settle whether the leading constant is 2.

**What would change my mind.** If P29a fails by more than 0.5, the local-law-plus-independent-rough-part picture is missing a real correlation. If P29b fails but P29c passes, the failure is specific to the treatment of square shifts.

## Measurement plan (written before running)
- **Run 1.** A C segmented sieve computes τ(k²−j) for all j ≤ 32768 and every k in the window. It records a_k, active squares, active non-squares and max τ.
- **Run 2.** sympy `divisor_count` on 20 000 random (k, j) pairs (seed 29), compared with Run 1's τ values. In addition, a_k is recomputed in full by Python for 3 random k.
