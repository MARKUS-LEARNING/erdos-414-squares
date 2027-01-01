# Erdős #414: squares on the orbit of 1 (working notes, 20 Dec 2026)

Map: h(n) = n + τ(n), where τ(n) is the number of divisors of n. Orbit of 1: 1, 2, 4, 7, 9, 12, 18, … (OEIS A064491).
Open sub-question (posed in OEIS A064491, and called the missing "square-hitting lemma" in the literature): does the orbit of 1 hit infinitely many perfect squares, so that its parity changes infinitely often?

## 1. Facts (status labels)

| # | Statement | Status |
|---|---|---|
| F1 | τ(n) is odd ⇔ n is a square, so h(n) ≡ n (mod 2) unless n is a square. | Known (in Lean, Mian–Siddique arXiv 2609.22298) |
| F2 | For odd m: τ(2m) = 2τ(m), so h(2m) = 2h(m). | Known (Hyp6666/erdos-414-spiro, `Dilations.lean`) |
| F3 | Highway H = {n ≡ 2 mod 4}. For n ∈ H, h(n) ∈ H unless n = 2s² with s odd. No element of H is a square. | **Formalized** (`lean/Highway.lean`: `h_mod_four`, `exit_form`, `h_two_mul_sq_mod_four`); the idea is Known (Hyp6666 `eventually_two_mod_four`) |
| F4 | All n ≤ 10⁹ join the orbit of 1 by 1.1·10⁹. | Observed (our C checker, 48 s); Known to 2⁶⁴ (Hyp6666) |
| F5 | The orbit of 1 hits exactly 17 squares below 1.1·10⁹. Their roots are 1, 2, 3, 8, 9, 28, 39, 172, 185, 364, 369, 2236, 2253, 3936, 3943, 17320, 17323. After 1, they come in pairs: an even square, then an odd one. | Observed, bound 1.1·10⁹ |
| F6 | The orbit visits about 17.5% of the numbers ≡ 2 mod 4 and almost none of the rest. | Observed, numbers 10⁸ to 1.1·10⁹ |
| F7 | The orbit leaves H 1,887 times (always at a number 2s², s odd). That matches the predicted 17.4% × (number of available exit points). | Observed, bound 1.1·10⁹ |
| F8 | Only 8 of the 1,887 excursions reach a square. In every case k² − 2s² is small, so k/s is a very good approximation of √2. Errors k/s − √2 for these cases: 0.186, 0.059, 0.0073, 0.0021, 8.1e-5, 8.8e-5, 1.0e-5. | Observed. Not found in Li (arXiv 2606.17926) or in the Hyp6666 papers (searched for Pell, √2, 2s²). Possibly new |
| F9 | In 63 of the 1,887 excursions, an even square lay within the excursion's span. The orbit hit 8 of those 63 (12.7%), about the chance of a random walk landing on a given point. | Observed |

## 2. Mechanism (heuristic)

The orbit lives on H, which it leaves only at 2s². An even square k² can be hit only if it lies within the short excursion that follows, so k² − 2s² must be small compared with the excursion length L. Equivalently, |k − s√2| ≲ L/(2√2·s). By equidistribution of s√2 mod 1, this happens for about a fraction L/s of s, so the expected number of hits up to s ≤ S grows like log S.

**Conjecture A (Conjectured).** Let Q(X) be the number of perfect squares on the orbit of 1 below X. Then Q(X) = Θ(log X). Heuristic constant (Jordan): 12/(π²√2) ≈ 0.86 under uniform 2-adic weights, rising toward ≈ 1.2 asymptotically under the 2-adic chain's quasi-stationary distribution. Data: Q(1.1·10⁹) = 17, Q(1.1·10¹⁰) = 19. Growth of the excursion span is carried by the odd-v₂ traps. N_even ~ (4/π²) ln X cancels ρ_H ~ c/ln X, so no log log factor is expected in Q.

## 3. Next steps
1. Extend to X = 10¹¹ to 10¹² (parallel sieve) and test Conjecture A. The heuristic predicts the next even-square hit near the next good √2 approximation.
2. Make the excursion-length distribution precise and derive the constant.
3. Lean: formalize F3 plus "between any visit to H and any later square on the same orbit, there is a term 2s² with s odd". Caveat: after an odd square m², h(m²) lands in 0 (mod 4) when τ(m²) ≡ 3 (mod 4), so a second even square could in principle come before a return to H.
4. Before claiming anything is new, ask an expert (for example via the erdosproblems.com forum thread for #414).

Code: `code/` (C, gcc -O2). Excursion data: `excursions_1.1e9.txt` (columns: s, gap to next even square, excursion span, squares hit).

## 4. Update after Jordan's analysis (20 Dec 2026, 05:40 UTC)

Jordan derived E[Q(X)] ~ 12/(π²√2)·ln X ≈ 0.86 ln X (visit density on H ≈ 4/ln X, N_even ≈ (4/π²) ln X steps at even v₂ per excursion, even-square density 3/(2√2 s)). He also corrected two things: parity alternation of squares is a theorem (F1), and since k² − 2s² ≡ 2 (mod 4) and the first step adds 2τ(s²) ≥ 6, the relevant gap window is 6 ≤ k² − 2s² ≲ L. Pell convergents themselves are never hit.

Checks against data (Observed, bound 1.1·10⁹ unless stated):
- ρ_H·ln X per decade: 3.56 for 10⁷–10⁸ and 3.59 for 10⁸–10⁹. So ρ_H decays like c/ln X with c ≈ 3.6 (model: 4 before bias). ✓
- Split by τ(s²) mod 4. When it is ≡ 3, the entry is ≡ 0 (mod 8), and excursions run 45.6 steps (span 1578), against 28.2 steps (span 939) when it is ≡ 1. Steps at odd v₂: 23.1 vs 11.7. This confirms the odd-a "2-adic trap". ✓
- Mean N_even for s > 1000 is 7.08, against the prediction (4/π²)·ln X = 7.89. Roughly 10% low.
- 4 | k signature: of the 63 in-span even squares, 34 have k ≡ 0 and 29 have k ≡ 2 (mod 4). Hits: 7 vs 1 (the single k ≡ 2 hit is the trivial k = 2). There is a strong bias, but it is **not absolute**: the 10¹² run hit k = 43002 ≡ 2 (mod 4) (s = 30407, gap 706, with the odd partner 43005).
- New square pair found at ≈1.85·10⁹: roots 43002 and 43005. Q(1.1·10¹⁰) = 19.

## 5. Second round of checks (06:15 UTC)

Run to about 1.5·10¹⁰ (13,100 excursions). Counts use only steps at v₂(n) ≥ 2, leaving out the odd stretches after square hits and the excursions that hit a square:

| s range | ln X | τ(s²) mod 4 | N_even | N_even / ln X | N_odd-v₂ | span |
|---|---|---|---|---|---|---|
| 10³–10⁴ | 17.9 | 1 | 5.76 | 0.323 | 10.0 | 681 |
| 10³–10⁴ | 17.9 | 3 | 6.90 | 0.386 | 19.4 | 1145 |
| 10⁴–3·10⁴ | 20.5 | 1 | 7.11 | 0.346 | 14.7 | 1080 |
| 10⁴–3·10⁴ | 20.5 | 3 | 8.52 | 0.416 | 28.1 | 1812 |
| 3·10⁴–10⁵ | 22.9 | 1 | 8.61 | 0.377 | 20.2 | 1573 |
| 3·10⁴–10⁵ | 22.9 | 3 | 9.45 | 0.413 | 34.4 | 2403 |

- N_even / ln X climbs toward 4/π² ≈ 0.405 (Observed). N_odd-v₂ grows faster than ln X, as the trap picture predicts (Observed).
- ρ_H·ln X for 10⁹–10¹⁰ is 3.616, still drifting up slowly (Observed).
- 3-adic bias on the highway: m ≡ 0 (mod 3) for 38.9% of terms (uniform: 33.3%), and 3 ∥ m for 27.1% (uniform: 22.2%; Jordan predicted 38.1% and 27.8%). Stable across 10⁵–10⁹ (Observed).
- In-span even squares for s > 1000: 52 with k ≡ 0 and 37 with k ≡ 2 (mod 4); hits 3 vs 1.
- Caution: the finite-X correction factors (0.90 × 0.90 × 1.29) were fitted after seeing the data. So the "2.07 predicted vs 2 observed" match is consistency, not an independent test. A clean test is to fix the constant now and predict Q(10¹²) before the run gets there.
- **Pre-registered prediction (20 Dec 2026, before the run passes 1.5·10¹⁰):** with slope 0.88 per unit ln X from Q(1.1·10¹⁰) = 19, Q(10¹²) ≈ 23. Squares come in pairs, so expect 2 more pairs; 1 to 3 pairs is consistent.

## 6. Lean formalization (20 Dec 2026)

File: `lean/Highway.lean`. Toolchain leanprover/lean4:v4.38.0-rc2, Mathlib master commit cea72d4f9fda605f24268c666ccbb0f17c4f981d. No `sorry`. `#print axioms` lists only propext, Classical.choice and Quot.sound. **Status: Formalized.**
- `even_card_divisors_of_not_isSquare`: a non-square has an even number of divisors (this direction does not seem to be in Mathlib).
- `card_divisors_two_mul`, `h_two_mul`: τ(2m) = 2τ(m) and h(2m) = 2h(m) for odd m.
- `not_isSquare_of_mod_four`, `h_mod_four`, `exit_form`: the highway H is closed under h except at 2s² with s odd.
- `highway_exit` / `highway_exit_between` (main): if h^[i](a) ≡ 2 (mod 4), j ≥ i and h^[j](a) is a square, then some h^[l](a) with i ≤ l < j equals 2s² with s odd.
- Added after Jordan's review: `card_divisors_eq` (the three-way split), `odd_card_divisors_sq`, `h_mod_two` (parity is preserved away from squares), `h_two_mul_sq_mod_four` (2s² really exits: h(2s²) ≡ 0 mod 4), and `h_two_mul_sq_ge` (h(2s²) ≥ 2s² + 6 for s > 1, so the negative Pell values k² = 2s² + 2 are never hit). All Formalized with the standard axioms only.

## 7. Third round (07:10 UTC)

- **Counting bug ruled out.** The minimum N_even is 1 for both τ(s²) classes (5,714 and 5,720 square-free excursions, s > 1000). The entry step is counted, so this is not an off-by-one.
- **3-adic shield confirmed (Observed).** For τ(s²) ≡ 1 entries, m₀ = (s² + τ(s²))/2 has 3 ∥ m₀ in only 3.0% of cases (uniform would be 22%). In the rare 3 ∥ m₀ cases, mean N_even is 11.3, against 8.4 otherwise. That fits p₁ = 0 when 3 ∥ m, which explains Jordan's roughly 1-step deficit for τ ≡ 1. The sum-of-two-squares boost is not yet tested.
- **Statistics note (Jordan).** 52 vs 37 in-span is only z ≈ 1.6 from 50/50. The 4 | k bias lives in the conditional hit rate, which needs the 10¹² sample.
- **Pre-registered for the [1.5·10¹⁰, 10¹²] run (Jordan's predictions, recorded before the data):**
  1. ρ_H·ln X: 3.64–3.67 on 10¹⁰–10¹¹ and on 10¹¹–10¹².
  2. N_even/ln X for s in [10⁵, 7·10⁵]: 0.405–0.420 when τ ≡ 3, and 0.385–0.400 when τ ≡ 1.
  3. N_odd-v₂ for s in [10⁵, 7·10⁵], τ ≡ 3: 43–48, keeping N_odd-v₂/(ln X·(ln ln X)²) ≈ 0.15–0.16.
  4. Q(10¹²) ≈ 23 (1 to 3 new pairs).

## 8. Annular synchronization track (Li's framework; 20 Dec 2026)

Setup (Known: Li, arXiv 2606.17926). Square annuli I_k = [k², (k+1)²). Exit sets E_k = {τ(k²−j) − j : 1 ≤ j ≤ 2k−1, τ(k²−j) ≥ j}. Transfer maps A_k carry offsets in I_k to entry offsets in I_{k+1}. W_{k,0} = E_k, W_{k,s+1} = A_{k+s}(W_{k,s}), and the collapse depth is d(k) = min{s : |W_{k,s}| = 1}. Every n < k² joins one orbit iff d(k) < ∞. Code: `code/annular/ann.c`. Data: `data/annular/annular_depths_1e5.txt` (columns k, |E_k|, |A_k(E_k)|, d(k)).

- **Reproduction (Observed, matches Mian–Siddique arXiv 2609.22298):** for k ≤ 5000, one-step collapse happens only at k = 2, 3, 5, 315; mean d = 10.735, median 8, max 55 (at k = 947).
- **Extension to k ≤ 10⁵ (Observed, new range):** mean d ≈ 1.47·ln k, stable across [10³, 10⁵]; median 12 and max 141 (k = 98,095) on [5·10⁴, 10⁵]. So d(k) appears to grow like ln k. A uniform bound on d looks false, and a proof cannot rely on one.
- **Monotonicity (Proved, informal):** the collapse annulus c(k) = k + d(k) is non-decreasing. If all n < (k+1)² have merged by annulus c(k+1), so have all n < k². Confirmed for all k ≤ 10⁵.
- **Parity law (Observed):** d(k) ≡ k (mod 2), i.e. the collapse annulus c(k) is even, for 99.9% of k ≤ 10⁵ (109 exceptions). Blocks of constant c begin at odd k and have even length in 6,793 of 6,816 cases. Interpretation (heuristic): the frontier holds an odd branch and an even branch. Parity changes only at squares, so the odd branch must hit an odd square (k odd) before merging. The final merge therefore happens inside an odd annulus, and collapse is registered on entering the next, even, one. This links the synchronization problem to square hitting. **Novelty unknown:** Li's "transfer parity law" and "square-gated two-branch criterion" may already cover it, so check before claiming.

## 9. Target: collapse depth is unbounded (limsup d(k) = ∞)

Definitions. A *feeder* of a square j² is any n with h(n) = n + τ(n) = j². A square with no feeder is *feederless*.

**Lemma (parity freeze). Formalized** (`lean/E414/Collapse.lean`: `parity_freeze`, `no_merge`; no sorry, standard axioms).
If no h-value in [A, B) is a square, an orbit started at a non-square x ≥ A keeps the parity of x while it stays below B; so two such orbits of opposite parity never meet below B.
Reason: τ(n) is odd only for squares, and an orbit can only reach a square by stepping onto it from a feeder.

**Corollary. Proved (informal; routine given the lemma).** If the squares k², (k+1)², …, (k+m−1)² are all feederless, then d(k) ≥ m.
E_k always holds both parities: τ(k²−1)−1 is odd and τ(k²−2)−2 is even (k ≥ 2). So collapse needs a parity change inside the window.
Hence: **arbitrarily long runs of feederless squares ⇒ limsup d(k) = ∞.**

**Data. Observed (k ≤ 10⁵, `data/feeders/feeder_counts_1e5.txt`).**
- P(feederless) ≈ 0.340, flat from k = 10³ to 10⁵. A Poisson model with the measured mean of 0.97 feeders would give 0.38.
- Run lengths of feederless squares: 1: 15108, 2: 5057, 3: 1651, 4: 576, 5: 183, 6: 64, 7: 18, 8: 6, 9: 2, 10: 1. Each count is about ⅓ of the one before. **Heuristic:** that is what independent squares would give (an independence model, not a consequence of the data).
- The longest run is 10. The independence model (Heuristic) predicts about log₃(10⁵) ≈ 10.5.
- d(k) ≥ (length of the feederless run starting at (k+1)²) held for every k (0 failures). Mean d rises with run length: 15.0, 16.0, 16.9, 17.8, 18.9, 20.3 for runs 0–5.

**Conjecture B2 (feederless runs). Conjectured.** For every m, some m consecutive squares are feederless. (B1, the weaker statement, says infinitely many squares are feederless. B2 ⇒ B1, but not conversely.) A sharper form: the longest run up to K is about log K / log 3.
B implies limsup d = ∞, with d(k) ≳ 0.91 ln k infinitely often. The observed mean is 1.47 ln k, so the reduction loses only a constant factor.

**Why B is not proved here.** Making j² feederless means ruling out τ(j² − d) = d for every even d up to about exp(c·log j / log log j).
The *obvious* CRT (Chinese Remainder Theorem) construction needs one modulus per d, and their product grows faster than j². That does not rule out a cleverer construction. So B is a correlation statement about τ along the shifts j² − d, in the same family as Chowla-type problems.
Even "infinitely many feederless squares" is open here, but it looks much easier: if the average number of feeders per square were proved < 1, counting alone would give a positive proportion of feederless squares. That average is Observed ≈ 0.97, uncomfortably close to 1.

Status: **limsup d(k) = ∞ is reduced to Conjecture B; it is not proved.**

## 10. Harder push on B2, and the review response (2026-12-20, after commit 93f0bb5)

Corrections from Jordan's review are listed in corrections/2026-12-20_review-response.md: run count 15,108; D documented; ann.c bounds; labels; B1/B2.

**Literature (Known).** Li (arXiv 2606.17926) proves limsup |E_k| = ∞ (Cor. 7.3) and states nothing about the growth of collapse depth.
Li's Remark 8.34 says density-one two-branch collapse "requires genuinely dynamical information about same-parity annular coalescence." That matches our obstacle.
Mian–Siddique (arXiv 2609.22298) have no depth-growth claim. We did not find limsup d = ∞ stated or proved anywhere.
Observed (k ≤ 10⁵): corr(|E_k|, d(k)) = 0.06, so Li's unbounded |E_k| does not by itself drive depth.

**Why an unconditional proof is out of reach here (Proved, informal, as an analysis of the obstruction).**
- One-step collapse is *local*: it is decided by τ near k², which gives the prime obstruction (Known, Hyp6666).
- Depth m ≥ 2 can collapse through a front orbit hitting a later square. Whether that happens depends on a whole orbit across an annulus, about k/ln k steps. So no finite set of congruence conditions decides it.
- Dichotomy (Proved, informal, trivial): if Erdős #414 were false, two orbits would never merge, so d(k) = ∞ for all large k. So limsup d = ∞ is in doubt only if #414 is true.

**Pre-registered tests (predictions/PREREG_2026-12-20b_feederless.md, SHA-256 e70fbec9…)**, on 10⁵ < j ≤ 10⁶:

| | prediction | result | verdict |
|---|---|---|---|
| P8 | feederless fraction ∈ [0.330, 0.350] | 0.3400 (no drift: 0.3407 / 0.3392 / 0.3402 by thirds) | pass |
| P9 | run ratios ∈ [0.29, 0.39] | 0.336, 0.330, 0.352, 0.331, 0.314 | pass |
| P10 | longest run ≤ 10⁶ ∈ [11, 14] | 11 (ends at j = 590022) | pass (low edge; model said 12.4) |
| P11 | P(next feederless given this one) − p ∈ ±0.015 | −0.0044 | pass |
| P12 | mean feeders ∈ [0.94, 1.00] | 0.9755 | pass |

Computed twice: feed3 (C, incremental sieve) and sympy factorization on 40 random j, with 0 mismatches. feed3 also reproduces feed2 exactly on j ≤ 10⁵.

**New observation: feeder counts depend strongly on j modulo small numbers (Observed, 10⁵ < j ≤ 10⁶; replicated on 10⁴ < j ≤ 10⁵).**
- j mod 12: class 6 has mean 1.64 feeders (P(feederless) = 0.15). Classes 3 and 9 have about 1.01, the rest 0.86–0.96.
- j mod 120: lowest means are 0.63 (classes 10, 50, 70, 110; P(feederless) ≈ 0.49); highest is 1.94 (classes 6, 54, 66, 114; P(feederless) ≈ 0.10).
- j mod 840: lowest mean 0.46 (P(feederless) 0.60); highest 2.1.
- Mechanism (Heuristic, from 150-sample factorizations, code/feeders/dshape.py): τ(j² − d) = d is a fixed-point equation, and it is p-adically consistent more often in some classes.
  - For j ≡ 6 (mod 12), feeders n = j² − d have v₂(n) = 2 and 3 | n, with d ∈ {24, 20, 48, 72, …}.
  - For odd j, feeders are mostly odd near-squarefree n with d a power of 2: 8, 64, 2, 16, 32.
  - j ≡ ±3 (mod 7) makes 7 | j² − 2, which kills the d = 2 feeders (j² − 2 prime).
- Why it matters for B1: along residue classes, the mean number of feeders goes well below 1. If a mean < 1 could be *proved* for one class, counting would give B1 (positive density of feederless squares in that class).
  The open analytic problem is the distribution of τ along j² − d jointly over d. Upper-bound sieves lose constant factors, and the slack here is about 1.6× (or 2.2× mod 840). Whether a cleverer modulus gives more slack is untested.

**Open:** B1, B2, limsup d = ∞. The bridge E_k → d(k) is not yet in Lean (AnnularDynamics.lean).
**Next falsification test:** freeze a local-density model of P(feederless | j mod M) fitted on j ≤ 10⁶, then test it on 10⁶ < j ≤ 1.2·10⁶ (D ≥ 6912 is needed there). Separately, check whether the best class's mean keeps falling as M grows (mod 2520, 27720).

**Pre-registered depth tests (predictions/PREREG_2026-12-20c_depth.md)** on 10⁵ < k ≤ 2·10⁵. Fixed ann.c, 22 min, exit 0. The first 10⁵ rows are identical to the old file.

| | prediction | result | verdict |
|---|---|---|---|
| P14 | mean d ∈ [16.9, 18.1] | 16.98 | pass (low edge; point estimate was 17.5) |
| P15 | P(d ≤ 5) ∈ [0.205, 0.235] | 0.229 (was 0.238 on 5·10⁴–10⁵) | pass |
| P16 | max d ∈ [120, 230] | 141 | pass |
| P17 | d(k) ≥ feederless run, 0 violations | 0 | pass (consistency) |

Caution: mean d / mean ln k is 1.434, 1.479, 1.427 over the decades 10³–10⁴, 10⁴–10⁵, 10⁵–2·10⁵. Growth is real (P15 falling), but "1.47 ln k" is a rough fit, not a law. A form a·ln k + b, or a slower rate, is not excluded.

## 11. Lean bridge closed; record certificate; honest residue test (review 2, 2026-12-20)

**Bridge: Formalized** (`lean/E414/AnnularDynamics.lean`; no sorry; `#print axioms` gives only propext, Classical.choice, Quot.sound; Lean 4.38.0-rc2, Mathlib cea72d4).
- Li's objects, defined as Li defines them:
  - `E k` = {τ(k²−j) − j : 1 ≤ j ≤ 2k−1, τ(k²−j) ≥ j}.
  - `A k r` = the overshoot past (k+1)² of the orbit started at k² + r.
  - `W k 0 = E k`, and `W k (s+1) = A (k+s) '' W k s`.
- `frontier_two_le`: for k ≥ 2, if no n has h(n) ∈ {k², …, (k+m−1)²}, then #W(k,s) ≥ 2 for every s < m. So d(k) ≥ m.
- Proof route, as the review suggested: track the orbits of k²−1 and k²−2 (opposite parity, both non-squares) through W, then apply `no_merge`.
- Supporting lemmas, all Formalized:
  - `card_divisors_lt_two_mul`: τ(y) < 2c when y < c². This is the "no annulus is skipped" bound.
  - `exitVal_trans`: two-stage exits compose.
  - `track`: the tracked orbit's overshoot stays in W(k,s).
- The definitions mirror ann.c line by line. That correspondence was checked by reading the code, not by an executable cross-check.
- **Status: B2 ⇒ D is now Formalized at the level of each k.** (D: limsup d = ∞.)

**Divisor-record certificate: Proved (routine) + computed** (`code/feeders/taumax_cert.py`).
- Moving the exponents of n, in non-increasing order, onto the smallest primes gives n' ≤ n with τ(n') = τ(n). So it is enough to enumerate numbers of that shape.
- Results: max τ(n) is 2304 for n < 10¹⁰ (at 6983776800), 6720 for n < 10¹² (at 963761198400), and 6912 for n < 1.44·10¹² (at 1124388064800).
- The enumerator was self-tested against a brute-force sieve at N = 10⁶ (240 at 720720).
- This replaces the citation-only completeness argument for D in feed2 and feed3.

**Residue classes, honest version: Observed. This corrects §10's "0.46 mod 840".**
- Method: pick the lowest-mean classes on 10⁵ < j ≤ 5.5·10⁵, then measure them on 5.5·10⁵ < j ≤ 10⁶ (`code/feeders/resid_oos.py`).
- Out-of-sample mean feeders in the chosen classes: M = 12: 0.876; 60: 0.639; 120: 0.633; 420: 0.521; 840: 0.523; 2520: 0.504; 5040: 0.517; 27720: 0.511.
- The in-sample means keep falling (0.225 at M = 27720), but that is selection noise from taking the minimum of many classes.
- Real effect: the gain comes from p = 2, 3, 5, 7 and then **plateaus near 0.5** (P(feederless) ≈ 0.56).
- Consequence for B1: an upper bound must be within about a factor of 2 of the truth, uniformly over every offset d. Plain upper-bound sieves lose about 2× already for the single d = 2 term (j² − 2 prime). So B1 by counting looks borderline, not easy.

**Review-2 items adopted:**
- The square-hitting heuristic (Conjecture A, Q(X) ~ C log X) assumes {s√2} is equidistributed along the *dynamically selected* exit parameters s. Ordinary equidistribution over all s does not justify that. **Open item: selection bias.** Both the constant and the order of growth stay Heuristic.
- Independence is not established. P11 tested only nearest neighbours. B2 needs the block probabilities P(N_j = … = N_{j+m−1} = 0). Next step is a model hierarchy: unconditional; conditional on j mod 840; conditional on local offset patterns; block model.
- D might hold without B2, because same-parity branches can stay distinct while every square has a feeder. The parity argument cannot see this.

| statement | status |
|---|---|
| B2 ⇒ D (each k: run of m ⇒ d(k) ≥ m) | Formalized |
| B1 (infinitely many feederless squares) | Conjectured; counting route needs about 2× sieve precision |
| B2 (arbitrarily long runs) | Conjectured; block probabilities untested |
| D (limsup d = ∞) | Conjectured (true trivially if #414 is false) |

**Next falsification test:** measure the block probabilities P(m consecutive feederless) against the product of class-conditional rates (mod 840), for m = 2..6 on 10⁵ < j ≤ 10⁶. A clear excess or deficit in long blocks would refute the class-conditional independence model.

## 12. New square pair on the orbit of 1 (2026-12-20)

**Observed:** the orbit of 1 hits 676284² = 457360048656 and 676289² = 457366811521, its 20th and 21st squares. There are no other squares between 1.85·10⁹ and 4.6·10¹¹.
- Mechanism, as Conjecture A describes: a highway exit at 2s² with s = 478205 = 5·7·13·1051 (odd, τ(s²) = 81), then 67 steps up to k², gap g = k² − 2s² = 4606. Then 435,757 steps from k² to the odd square 676289².
- Two methods: orb3 (C sieve) found it. A sympy re-walk of 2s² → k² → 676289² reproduces both hits and the same step count (code/orbit/walk_check.py).
- What only one program checks: that 2s² lies on the orbit of 1. orb3 itself is cross-checked against orb2 to 10¹⁰ and verify.py to 10⁸.

**Pre-registration A (PREREG_2026-12-20.md, frozen) partial check, run at 4.6·10¹¹ of 10¹².** Not final; the file is unedited.
- P1 (one to three new pairs by 10¹²): one pair so far. Consistent.
- P3 (k ≡ 0 mod 4, probability 0.75): yes.
- P4 (g < 10⁴, and at least half of new hits have g ≤ 1500): g = 4606. That is < 10⁴, but it is not in candidates_1e11_1e13.csv. 0 of 1 so far.
- P7 (hit rate falls with gap): this hit is in the ≥ 2000 bin.

## 13. Theorem candidate: arbitrarily long feederless runs ⇒ limsup d(k) = ∞ (2026-12-20)

Full write-up: theory/B2_feederless_runs.md.
**Status: Proved (informal).** One analytic input is a specialisation of Henriot 2012, Theorem 5 (arXiv 1102.1643), sketched in §5 of that file. It still needs an audit and outside expert review. No public claim until then.

- **Theorem B2:** for every m there are infinitely many J such that J², …, (J+m−1)² are all feederless.
- **Corollary D:** limsup d(k) = ∞, via `frontier_two_le` (Formalized).
- **Corollary B1:** infinitely many squares are feederless.
- **Method** (three regimes; proposed in Jordan's relayed review, audited and repaired here):
  - CRT kills every smooth even offset d ≤ (log X)^A: a prime q forces v_q = ℓ − 1 with ℓ ∤ d.
  - Rough offsets need a huge prime power, because p | τ(n) forces r^{p−1} | n.
  - Large offsets fall to a uniform second-moment bound plus Markov.
- **Repairs:**
  - root count 4r^{a/2} when r | d;
  - split off the content before applying Henriot;
  - d ≤ X^{o(1)}, so U is only needed in that range;
  - C₀ = 7 via L(1, χ_d) ≪ log d.
- **Evidence (Observed):** 99.77% of 38,964 feeder offsets (j ∈ [5·10⁵, 5.4·10⁵]) are 5-smooth.
- **Literature (Known, nearby):** arXiv 2306.16035 shows the non-values of k + τ(k) have positive density, via a mod-3 bias. That matches our j ≡ 0 (mod 3) effect. It does not treat squares. We did not find B2 or D stated anywhere.

**Lean:** `feeder_offset_even` (lean/E414/Feeders.lean) is Formalized: a feeder of any square is a non-square, so its offset is even. It uses τ(u²) ≤ 2u − 1.

**Programme A, review points adopted:**
- The right rotation variable is {s/√2} near 1, because only even k are reachable before the parity changes.
- Global discrepancy cannot detect windows of width ≈ L(s)/s. The real targets are shrinking-target hit counts, or Weyl sums up to frequency h ≈ S/L.
- L(s) ≍ (log S)² is Heuristic (from the review), not yet measured.

**Review points not adopted:**
- "The best class mean is 0.46": this was in-sample. The holdout value is 0.5 (§11).
- "Independence via the second moment" (review 3): not needed. B1 now follows from B2.

**Next falsification test:** the doc's §8 lists what would break the proof. The highest-value check is an expert reading of the Henriot specialisation (§5).

**Orbit-prefix spot check (review priority 1).**
- orb3 logs 14,491 orbit checkpoints from 1 to 4.86·10¹¹ (data/orbit/orb3_states.txt).
- code/verification/chainver.c re-walks a segment with τ computed by factoring each term: trial division, deterministic Miller–Rabin, Pollard rho. This is a different algorithm from orb3's sieve.
- Result: 241 of 241 segments landed exactly on the next checkpoint, 276.7M steps in total. The sample was 240 random segments (seed 414) plus the segment containing the exit 2·478205² and both new squares.
- Status: Observed for those segments (about 1.7% of the chain). The full chain would take about 12 h on 4 cores and is not yet done.

## 14. B2 proof audit v1 (2026-12-20)

On branch `b2-audit`, PR #1 (draft): theory/B2_feederless_runs.md v2.

**Adopted from the reviews:**
- Erratum-corrected Henriot, via Li Prop 8.4.
- Square offsets handled with Shiu; A = 12.
- L(1, χ) dropped in favour of the trivial ρ ≤ 2, which gives (log)^6.
- φ(4d) added to the Siegel–Walfisz count.
- Parameter table I1–I10.

**Rejected, with reasons in the change log:**
- The content blow-up and the r | M failure in Regime 2 both assume a polylogarithmic Q. With Q = e^{(log X)^{1/2}}, decoupling plus I8 and I3 exclude them.

**Lean:** Kill.lean, card_divisors_ne_of_valuation, Formalized.

**Open for an expert:** Li's normalisation ρ̆/(aκ) ≤ ρ/a; Prop 8.4's hypotheses for f/g; Shiu with modulus T^{o(1)}.

## 15. B2 machine-checked core (2026-12-20)

**What changed:** lean/E414/Avoidance.lean (289 lines). It builds with no sorry, and the axioms are only propext, Classical.choice and Quot.sound. All of the following are **Formalized**:
- `hensel_sq`: if q is prime, q | r² − a and q ∤ 2r, then for every k there is x ≡ r (mod q) with q^(k+1) | x² − a.
- `witness_prime`: for d, M ≥ 1, take q = minFac(d·(2dM)² − 1). Then q is prime, coprime to M, does not divide d, and r = d·2dM is a square root of d mod q with q ∤ 2r.
- `kill_one`: if t ≡ x (mod q^(e+1)), x² ≡ d + q^e (mod q^(e+1)) and e+1 ∤ d, then v_q(t²−d) = e exactly, so τ(t²−d) ≠ d.
- `avoid_data`: for **any** admissible data on a finite set of pairs (i, d), there is a CRT class modulo ∏ q^(e+1) of the paper's shape, `GoodClass`: (J+i)² ≡ d + q^e (mod q^(e+1)), so q^e ∥ (J+i)² − d. `kills_of_goodClass` then shows that every such class kills every pair. Admissible means distinct primes q, roots r with q ∤ 2r, and exponents with e+1 ∤ d. This covers the paper's choice (q ∈ [Q, 2Q], e+1 = least prime ∤ d).
- `finite_offset_avoidance` (unconditional): for any m and finite S ∌ 0, some residue class has τ((J+i)² − d) ≠ d for all i < m and d ∈ S.
- `feederless_of_kills`: on such a class, a block whose feeders all have offsets in S has no feeders at all.
- `limsup_depth_of_tail : TailHyp → ∀ m N, ∃ k ≥ N, ∀ s < m, 2 ≤ |W k s|`, which is B2 ⇒ D.

**What remains informal:** only `TailHyp`, the Henriot/Shiu moment input of Regimes 2 and 3. It says that for admissible data of the paper's shape, every killing residue class contains a large J whose block feeders all have small offsets in S.
- It ranges only over `GoodClass` residue classes, the exact-valuation classes that the Regime 3 decoupling uses, and is uniform over them, as the moment bounds are. A first draft ranged over every class that merely kills the offsets. That was stronger than what the informal proof gives, and I corrected it before pushing the PR.
- The size condition M ≤ X^{o(1)} is not visible in the Lean statement. TailHyp asks for J ≥ N with no upper bound, so the informal argument gives it: the bad-J count is o(X/M), which leaves a J in (X/2, X].
- Status of TailHyp: Proved (informal). The expert-audit points of §14 still apply.

**Second-way check:** a Python/sympy test used independent Hensel roots (sympy `sqrt_mod`) with the paper's exponent choice, for 29 even d ≤ 58 and 20 random lifts each. Result: v_q = e and τ ≠ d in 580 of 580 cases.

**Next falsification test:** an expert reading of Li Prop 8.4 and the Shiu uniformity, which together imply TailHyp. In Lean, the next step is to formalize Regime 2 (rough d: p | τ(n) forces r^{p−1} | n), because it is elementary.

## 16. Response to Jordan's review of c6488f0 (2026-12-20)

**I agree with the verdict.** Finite-offset avoidance is Formalized, and B2 ⇒ D is Formalized conditional on `TailHyp`. B2 is Proved (informal) and B2q is a candidate; for both, the analytic audit is outstanding. Do not announce.

**Done, in review-priority order:**
1. **Exceptional-square lemma**, Formalized: `kill_shifted_square` in lean/E414/Exceptional.lean. It needs no analytic input.
2. **Rough-offset lemma**, Formalized for the algebraic part: `prime_pow_dvd_of_dvd_card_divisors`. The root-count density sum is still informal and elementary.
3. **Exceptional-pair classification with all quantifiers explicit**, Formalized: `decouple` and `coincidence_classification`. They work over ℤ, so negative k and u are covered, and they include k = 0 (same pair). The hypotheses are exactly I2.
4. **Analytic dependency ledger and parameter appendix:** theory/B2_ledger.md. It lists rows L1–L6 with hypotheses, substitutions, uniformity, and whether each was checked against the source. Today, L1–L3 are not checked against their sources.
5. **Statement fixes** (corrections/2026-12-20_b2q-range.md):
   - ε ∈ (0, 1/3);
   - the square-kill exponent is ℓ ≤ 25mL using only Chebyshev, not 13mL;
   - the non-square exponent is ℓ ≤ 25L, not 24L.
   None of these changes a result.

**Second-way checks (Python/sympy):**
- Shifted-square kills: 1341 of 1341 cases gave v_q = e and τ ≠ d (u < 40, 0 < |k| ≤ 6).
- Decoupling, brute force over q ∈ {101, 103, 211}: 158 coincidences in range, 0 that were not exceptional square pairs.

**Open:** L1 (Henriot/Li normalisation and the leading-coefficient dependence), L3 (Shiu's uniformity in the modulus), and explicit constants for L5 (Rankin).

**Next falsification test:** a numerical test of the Regime 3 moment. Take a moderate X (about 10¹²), build an actual GoodClass, and compare E_t[τ(f/g)²] with the predicted (log X)^6·(log log X)^{O(1)} growth. A much larger value would mean L1 is being misapplied.

## 17. Regime 3 falsification test and source check (2026-12-20)

- **P18 (pre-registered, sha bb6f5a37…): FAILED, 14 of 15 rows.**
  - The test: does the leading coefficient M act on E τ(n²−d)² only through local factors?
  - Within u64 values (log V ≈ 43), local-factor effects are **damped**: R_obs ≈ R_pred^κ with κ̄ ≈ 0.85.
  - The damping is never in the dangerous direction. No moment exceeded the local prediction by more than 7%.
  - Details: predictions/RESULT_2026-12-20_p18.md.
- **P19 (pre-registered before its data): INCONCLUSIVE.** κ̄ = 0.845 → 0.856 → 0.866 as V grows. That direction fits finite-size damping, but each step is below the 0.03 threshold.
- **Source check** (theory/B2_ledger.md §4):
  - Henriot's erratum makes the constants depend only on g, α, δ, A, B, so M enters only through ‖Q‖^δ.
  - Audit point 1, the ρ̆ normalisation, is resolved for irreducible Q: ρ̆(a) = κ(a)ρ(a) by counting.
  - Shiu's uniformity was checked against a 2025 restatement.
- **L2 removed** (ledger §5). An elementary bound ρ(p^ν) ≤ 4p^{⌊ν/2⌋} makes the local factor at p | 2d at most 229, uniformly (sharpened to 2p^{⌊ν/2⌋} and 115; Formalized as `sqrt_count_le`). Brute-force check: 0 violations.
- **Open:** the original Shiu paper; Li Prop 8.4 vs Henriot (we now cite Henriot's erratum directly); outside expert review.
- **Next falsification test:** check B2's conclusion directly. Pre-register that, in the GoodClass for S = small smooth offsets, the fraction of fully feederless blocks of length m is higher than in a random class, by the factor the Regime 1 kills predict. Then measure it with feed3.

**Novelty check for D, limsup d(k) = ∞ (2026-12-20).**
- **Li 2606.17926.** The abstract and early sections are reachable. §8 is not reachable from here: the HTML is truncated and arxiv.org PDFs are blocked.
- **Mian–Siddique 2609.22298.** Measures the least s with |W_{k,s}| = 1 for k ≤ 5000 (mean 10.7, median 8) and says "These are measurements, not theorems". It poses no question about growth.
- **erdosproblemaday.com/report/414.** States the open step as "force single-component square frontiers for arbitrarily large k".

**We did not find** unbounded collapse depth stated or proved in these. Issue 1206 of github 1337isnot1337/solved-conjectures was not readable here at first; Jordan pasted it on 2026-12-25: it is a 24-hour reservation of #414, with no fed-squares or GGPY argument (see §48).

**Relevance, if D holds.** No uniform bound on synchronization time exists. Any route to #414 needs frontiers to become single-component for *some* arbitrarily large k, and D shows this cannot happen for *all* large k with bounded delay.

Also: an automated review (Pith) of Li questions whether Prop 8.4 has complete error terms. We now cite Henriot's erratum directly (ledger §4), not Li Prop 8.4.

## 18. Session end (2026-12-20, evening)

**What changed:**
- P18 failed and P19 was inconclusive (Regime 3 local-factor test; the damping is in the safe direction).
- Henriot erratum and Shiu checked against sources. The ρ̆ normalisation is resolved for irreducible Q.
- Li Lemma 8.5 is no longer needed: `sqrt_count_le` (Formalized). The Regime 2 root count is also Formalized: `sqrt_count_le_of_root`.
- Line-by-line audit of Regimes 2 and 3 and of B2q (ledger §6–7). There were no errors, only two presentation fixes.
- Internal expert-review draft: theory/D_unbounded_depth_draft.md.

**What is open:**
- An outside expert reading of Henriot's New Thm 5 and Shiu's Thm 1 as applied here. These are the only unformalized, non-elementary inputs.
- The original Shiu paper, and Li §8, could not be read from this environment.

**Next falsification test:** P20, to be pre-registered; this version is feasible with feed3d. Take j ≤ 10⁶ in the GoodClass for offset 2 at q = 7: j² ≡ 2 + 49 (mod 343), about 2900 values of j.
- **Prediction:** the class's feederless rate equals the rate, among all j ≤ 10⁶, of "no feeder with offset ≠ 2", reweighted per offset by its local factor at 7. Tolerance ±15%.
- A large shortfall would mean the class distorts the other offsets beyond local factors, which is TailHyp's mechanism failing at small scale.
- (The earlier sketch, with q ≈ 10³ and m = 3, is not computable: M would be about 10^{135}.)

**P20 result (2026-12-20): PASSED.** In the GoodClass j² ≡ 51 (mod 343), j ≤ 10⁶, offset 2 is killed (0 of 5831) and the feederless rate is 0.3866, against a local-factor prediction of 0.3781 (ratio 1.022 ± 0.017). sympy check: 600 of 600 agree. Timeline caveat: see RESULT_2026-12-20_p20.md.

## 19. Exponent 1/3 → 1/2 via diagonal kills (2026-12-20)

- **Observation.** (J+i)² − (i+s)² = (J − s)(J + 2i + s). The factor J − s is the same at every position i. So one prime power exactly dividing J − s controls all square offsets on the diagonal s at once.
- **How it is used.** Give each diagonal one prime for each small odd prime ℓ ≤ z, with ∏ℓ ≥ (log X)^9 and exponent ℓ − 1. Then a pair survives only if all of those ℓ divide i + s, which is impossible for |i + s| ≤ √D₁.
- **Result.** Square-kill exponents drop from ≍ mL to O(L). That gives log M ≍ m(log X)^θ, and balancing against I8 gives θ = 1/2.
- **Lean (Formalized):** `kill_diagonal`, `kill_diagonal_block`, `exists_prime_not_dvd_of_prod_gt` (lean/E414/Diagonal.lean).
- **Theorem B2½ (candidate, Proved (informal)):** runs of (log X)^{1/2−ε} feederless squares, so d(k) ≥ (log k)^{1/2−ε} infinitely often. Same analytic inputs as B2. Details in theory/B2_half.md.
- **A trap found while writing it.** Diagonals with P | i+s and d ∈ (D₁, Q^{1/3}) carry content τ(g) = P. They need P ≥ (log X)^9, not merely P > √D₁; with only P > √D₁, the Shiu sum is (log X)^{+3}.
- **Second way:** full factorization of 40 pairs in a real diagonal class (24-digit modulus): 40 of 40 have exact valuations and τ ≠ d.
- **New barrier:** 1/2. Going further needs better content bounds for d ≥ Q^{1/3}, or cheaper kills for non-square offsets.
- **Next falsification test:** P21, to be pre-registered. In small diagonal classes, the fraction of blocks of length m with no square-offset feeders should be exactly 1, and the non-square feeder rate should match the local-factor model as in P20.

## 20. Exponent 1/2 → 1 − ε via averaging over prime choices (2026-12-20)

- **The 1/2 barrier was a pointwise content bound,** τ(g_d) ≤ τ(M²) for all d ≥ Q^{1/3} (I8).
- **The fix is to average.** Choose each CRT prime at random from its eligible set (at least Q/(8D₁ log Q) primes, by Siegel–Walfisz). A prime divides a fixed nonzero W_π(i, d) with probability ≤ 24D₁ log d/Q. So E[τ(g_{i,d})²] ≤ d^{η} with η → 0, and some choice achieves the expectation.
- **What remains.** The pairs where W_π = 0 are exactly the killed pairs or the diagonal P | i+s case, which is handled deterministically. I8 and decoupling are no longer needed, so Q = exp((log X)^{ε/2}) and the only constraint left is the modulus: m ≤ (log X)^{1−ε}.
- **Candidate B2₁:** d(k) ≥ (log k)^{1−ε} infinitely often. That is within (log X)^{ε} of the heuristic order log k/log 3. Status: Proved (informal); same Henriot/Shiu inputs; not expert-checked. Details in theory/B2_one.md §5 (self-audit).
- **Sanity (exploratory, not pre-registered):** in 30 random-prime classes, content inflates the weighted sum by 1.07× on average (max 1.11).
- **Next falsification test:** P22, pre-registered at larger scale. The prediction: the mean content ratio stays ≤ 1.25, and its maximum over 30 classes stays ≤ 2.

**P22 result: PASSED.** Over 30 random-prime classes, mean R = 1.019 and max R = 1.030 (thresholds 1.25 and 2). The direct-gcd cross-check agreed on 1680 of 1680.

## 21. Regime 3 made elementary: Henriot and Shiu removed (2026-12-20)

- **Idea.** Lay 2018, Thm 1.1 (after Landreau 1989): every n has a divisor e ≤ n^{1/4} with τ(n) ≤ 8τ(e)^7. So high moments of τ(x² − d) over x ≡ x₀ (mod M) reduce to counting roots of x² ≡ d (mod e) for small e. This gives E τ² ≤ (log X)^{2^{28}}·d^{o(1)}, uniformly in the class.
- **The price.** A huge fixed power of log X, paid for by raising D₁ to (log X)^{2^{28}+3}. Every other step of B2₁ tolerates this (R3_elementary §5 table). Square offsets need no separate argument, because Lemma L does not need irreducibility.
- **CRT primes.** Handled by Cauchy–Schwarz plus a valuation layer cake, then averaged over prime choices exactly as in B2₁.
- **Lean (Formalized):** `sqrt_count_le_val` and `two_val_eq_of_root` (RootCount.lean). The bound is 2·p^⌊v_p(d)/2⌋ for odd p.
- **Two-way checks:**
  - Lay's inequality: n ≤ 10⁸ in C and n ≤ 3·10⁵ in sympy, 0 failures.
  - Root bound: 4·10⁷ cases in C and 1.9·10⁶ in Python, 0 violations.
  - Logs: data/regime3/lay_checks.txt.
- **Status.** Theorem D in the (log k)^{1−ε} form is Proved (informal), and now rests on textbook inputs (Siegel–Walfisz, Mertens, Chebyshev, Rankin) plus Lay's elementary lemma. It is still not expert-reviewed. Do not announce.
- **Open:**
  - formalize Lay's Thm 1.1 in Lean;
  - write R3_elementary §4's CRT layer-cake as a Lean statement;
  - have an expert check the whole chain.
- **Falsification attempt on Lemma L (done):** 37,145 structured n ≤ 10^{18} (Hardy–Ramanujan numbers, optionally times one or two large primes), 0 failures, worst ratio 0.75 (data/regime3/lay_checks.txt (c)).
- **Lemma L Formalized (weak form):** `landreau_weak`, τ(n) ≤ 64τ(e)⁸ with e⁴ ≤ n (lean/E414/Landreau.lean, standard axioms). It removes Lay's paper from the inputs; K becomes 2^{32}+3 (R3_elementary §8). The inputs left are textbook (Siegel–Walfisz, Mertens, Chebyshev, Rankin) plus the informal CRT counting.
- **Next falsification test:** pre-register a numeric check of R3_elementary Lemma 4.1's valuation tail on real CRT classes (P23).

- **Consolidated proof:** theory/D_full_proof.md is a self-contained statement and proof of Theorem R / Corollary D. Every step has a status label, and §8 lists what an expert should check. It supersedes reading B2_* and R3_elementary in sequence.

## 22. CRT counting Formalized (2026-12-20)

- `lean/E414/Counting.lean` contains:
  - `count_interval_le_gen`: the count of t in an interval with E ∣ (x₀+Mt)² − d is ≤ ρ_d(E)(n/(E/gcd(E,M)) + 1);
  - `rho_mul_le`: CRT submultiplicativity;
  - `count_prime_pow_le`.
  All are Formalized with standard axioms.
- These cover every counting step of D_full_proof §5–6 (addendum §11).
- **Still informal:** the summations (Mertens, layer cake), the averaging over prime choices (§6.4), and the textbook inputs (Siegel–Walfisz, Rankin).
- **Averaging Formalized (same day):** Averaging.lean proves `exists_good_choice_sum`, so some single prime choice achieves the averaged bound for all targets at once. It also contains `sum_choices_prod` (the exact independence identity) and `pow_card_le_of_primes_dvd`.
- **Simplification:** disjoint eligible sets replace the distinctness conditioning (D_full_proof §12).
- **What remains informal:** the analytic summations (Mertens, layer cake), Rankin, Siegel–Walfisz, and the final assembly.
- **Next falsification test:** P23, pre-registered. For explicit small parameters, build disjoint E_π, compute the left side of F14 exactly over all choices, and compare it with the right side and with the realised minimum. The prediction: the minimum is ≤ the average (a theorem), and the average equals F13's product exactly (an identity). It is a check of our code, not of mathematics.

## 23. Mertens removed (2026-12-20)

- The §6.2 Euler product is replaced by τ(e)^{32}ρ_d(e) ≤ τ_{2^{33}}(e) off the (2d)-part, together with Σ_{e≤x} τ_k(e)/e ≤ H(x)^k (D_full_proof §13). The second fact is elementary: count tuples.
- **Remaining textbook inputs:** Siegel–Walfisz, Rankin's trick, and Chebyshev's θ(z) ≥ z/2.
- τ^r ≤ τ_{2^r} at prime powers: Formalized (`pow_succ_le_choose`).
- **Next Lean candidates:**
  - Σ τ_k(e)/e ≤ H^k;
  - the prime-supply step. Siegel–Walfisz could be avoided if we only need many primes q ≡ 1 (mod 4d′) in a long range. Even then this is not elementary; keep it as the one deep textbook input.
- PR 9 merged (CRT counting and averaging Formalized).

## 24. Siegel–Walfisz removed: the depth proof is now fully elementary (2026-12-20)

- **Lemma P** (D_full_proof §14): at least Q/9 primes in (Q, Q⁴] split for a non-square a ≤ (log Q)^C. The proof counts log(n² − a) over n ≤ Q² and subtracts the small-prime contributions, using Mertens' first theorem (elementary).
- **The sanity check** passed (data/regime3/lay_checks.txt (d)).
- **Theorem R / Corollary D now rest on elementary facts only:** Chebyshev, Mertens' first theorem, Stirling, Rankin, plus Lean-checked lemmas. Still Proved (informal) and unreviewed.
- **Next:**
  - clean v2 written: theory/D_proof_v2.md (one document, no addenda; §8 says where an expert should look hardest);
  - optionally formalize Lemma P's combinatorial core.

## 25. Near-log depth: d(k) ≥ log k·exp(−A log log k/log log log k) infinitely often (2026-12-20)

- **Idea.** With Siegel–Walfisz gone, the CRT primes can be polylogarithmic: Q = (log X)^{K₀+10}. The modulus then costs m·exp(O(L/log L)) instead of m·(log X)^{ε/2}.
- **Result.** Runs of length log X·exp(−A L/log L), giving Corollary D′. Status: Proved (informal), candidate. See theory/D_near_log.md.
- **The new step:** the layer-cake boundary terms are averaged with F13 instead of bounded pointwise.
- **Self-audit correction:** v2 §6.3's min(1, ·) bound is not what F9 proves. Using F9's bound costs d^{1/4}, so K₀ becomes 2^{33} (corrections/2026-12-20_v2-layer-cake.md).
- **Next:**
  - check Rankin's constant for y = c log x explicitly;
  - consider whether the remaining exp(L/log L) loss, the smooth-offset count, can be cut by killing smooth offsets in families, as the diagonal kills do for squares.

## 26. Orbit of 1 to 10¹²: pre-registered predictions scored (2026-12-21)

Full scores: `predictions/RESULT_2026-12-21_orbit1e12.md`.

- **Q(10¹²) = 21 (Observed).** One new pair since 1.85·10⁹ (roots 676284 and 676289, at 4.57·10¹¹). P1 is consistent by its frozen rule, at the lower edge; the point estimate 23 missed. Q/ln X ≈ 0.76.
- **Misses, reported plainly.**
  - P4 part 2: the new hit has gap 4606 > 1500.
  - P6a: N_even/ln X for τ ≡ 3 is 0.427, above the band 0.405–0.420. It overshoots 4/π² and is still rising, so the (4/π²) ln X heuristic is off at this scale.
- **Passes.** P3, P6b and P6c. P7 is uninformative: 1 hit in 56 new events.
- **P5 not scoreable.** Restarts reset the decade counters.
- **Process fix.** `code/orbit/orb4.c` prints the decade counters at every STATE line and flushes the excursion file there. `orb3` lost about 1.1% of excursion lines at 6 container kills.
- **Two-run check.** Two independent runs agree on all 8,580 overlapping excursions.
- **Open.** P2 (Q(10¹³)) needs about 9 times this compute.
- **Next falsification test.** Explain the P6a overshoot. Predict N_even/ln X for τ ≡ 3 on s in [7·10⁵, 2·10⁶] from a model with a lower-order term fixed on s ≤ 7·10⁵. Freeze it, then run with orb4.

## 27. P24: N_even slope is about 0.50, not 4/π² (2026-12-21)

The excursion from 2s² depends only on s, so `code/orbit/exsamp.c` can sample s directly, far beyond the orbit run. Pre-registered (aca7ba4): fitted-slope model M1 against the heuristic slope 4/π² (M2), on s up to 3·10⁷. **M1 survives; M2 fails** (z up to +6.6). Details: `predictions/RESULT_2026-12-21_p24.md`. The sympy re-walk agrees on 600 of 600 excursions.

Open: why the slope is about 1/2. Next falsification test: derive the slope from a finite-state 2-adic transition model (Jordan's Track B3), then test it at s ~ 10⁸ with a frozen prediction.
## 28. Jordan's review of PR 13/14: endpoint chain, Lemma P′, restart contract (2026-12-21)

- **Point B (endpoint).** Jordan is right: the Lean count gives the endpoint term ρ_cl/T, not 1/T.
  - `theory/D_endpoint_chain.md` derives exact count → endpoint → product over primes → averaging → sum.
  - The endpoint costs d^{1/4}T^{−1/2} after Cauchy–Schwarz. The d-sum and T ≥ X^{2/3} absorb it.
  - New Lean input: `rhoClass_mul_le` and `rhoClass_le_rho` (`lean/E414/ClassMul.lean`, Formalized).
  - Correction: `corrections/2026-12-21_endpoint-term.md`. It also fixes a false justification in D_near_log §3 ("d ≤ X^{O(1/L)}").
- **Point C (uniformity).** The old Lemma P hypothesis a ≤ (log Q)^C was *not* met by the near-log parameters.
  - Lemma P′ covers any non-square 2 ≤ a ≤ Q with an absolute Q₀. p = 2 is written out.
  - The 2-adic bound ρ(2^ν) ≤ 4·2^{⌊v₂(a)/2⌋} is Proved (informal). Exhaustive check: ν ≤ 18, a < 2²⁰ in C (`code/regime3/lay/rho2adic.c`), and in Python.
- **Point A.** `paper/depth.tex` now states the class count, `sqrt_count_le` for every prime, and Lemma P′. The Regime 3 paragraph shows the chain.
- **Restart contract.** `code/orbit/orb5.c` saves every walk variable atomically at each checkpoint (`<exc>.state`) and keeps an FNV hash of all orbit terms.
  - Tests: one fresh run; one split at 1.2·10⁸; one killed with SIGKILL; one stopped mid-excursion and resumed. All four give the same final hash, the same excursion set and the same squares up to 3·10⁸.
  - CI repeats the mid-excursion test.
- **README.** The status table now separates the near-log candidate, its Formalized lemmas and its informal assembly.
- **Open.** Steps 3–5 of the chain and Lemma P′ are informal and need an expert. The 2-adic root bound could be formalized next.
- **Next falsification test.** Track B: a finite-state 2-adic model predicting the N_even slope (P24 says about 0.50), frozen before testing at s ~ 10⁸.

## 29. Li's exit sets grow (2026-12-21)

- **Context.** Jordan uploaded the source papers. Li 2606.17926 Remark 8.25 leaves "Σ|E_k| = O(K)" open.
- **2-adic mechanism.** If n has V primes to exponent 1, then 2^V | τ(n). Deficits j < 2^V with 2^V | τ(k² − j) are active and give pairwise distinct overshoots, so |E_k| ≥ |S|. Both lemmas are **Formalized** in `lean/E414/ExitSets.lean`; `exitSet` is Li's definition verbatim.
- **Theorem 1 (Proved (informal)).** |E_k| ≥ J for almost all k, for each fixed J. So Σ|E_k| ≠ O(K). **Prior art:** trureturing#25602 (2 Nov 2026) pre-registered the same idea with square shifts j = h². Credit there; we found it after deriving ours.
- **Theorem 2 (Proved (informal)).** Σ|E_k| ≥ K(log K)^{log 2 − o(1)}, and |E_k| ≥ (log k)^{log 2 − o(1)} for almost all k. Inputs: Siegel–Walfisz plus a Turán–Kubilius argument for p ∥ k² − j. We did not find this elsewhere.
- **Data.** Exit sets to k ≤ 2·10⁴ reproduce Mian–Siddique exactly. Sympy agrees on 548 levels.
- **Open.** A large-deviation lower bound for ω(k² − j), to reach K log K/√(log log K). Formalize Lemma C.
- **Next falsification test.** Pre-register the fraction of k with J*(k) ≥ 4 at k ~ 10⁶ from the Lemma C model, then measure it.

## 30. Review of ee4b754 (Jordan): exit-set proof repairs (2026-12-21)

`corrections/2026-12-21_exit-sets.md` makes these repairs:
- the character-sum step is written out: L(1, χ) ≠ 0 ⇒ Σ χ(p) log p/p = O(1) ⇒ Σ χ(p)/p converges, by partial summation;
- small k are discarded in Theorem 2;
- the μ_j error term is corrected to O(log log log K), coming from the primes dividing 2j;
- orb5 duplicate records are handled.

On point 1, Jordan was right that the step was missing, but no prime number theorem in arithmetic progressions is needed. Next for Track B: formalize the counting part of Lemma C, then try a large-deviation lower bound to beat exponent log 2.

## 31. Exit sets at the K log K scale (2026-12-21)

- **Theorem 3 (Proved (informal), candidate).** Σ_{k≤K}|E_k| ≥ K(log K)^{1−o(1)}, so also Σa_k ≥ K(log K)^{1−o(1)}. This matches Li's natural scale (Remark 8.15) up to the o(1), and improves Theorem 2's exponent log 2 ≈ 0.69. Write-up: `theory/exit_sets_large_deviation.md`.
- **Idea.** Take V ≈ 2μ simple primes. 2^V ≈ (log K)^{2 log 2} distinct overshoots, times P(ω* ≥ 2μ) ≈ (log K)^{1−2 log 2}, gives (log K)^1. The lower bound for that large deviation comes from tilting by y^{ω*} (y = 2); the tilted moments come from CRT counting (Lemmas T1, T2, T3).
- **Formalized.** `lean/E414/SimpleDiv.lean`: count_periodic, count_simple_div, count_pair_le (standard axioms; in CI).
- **Observed.** E[y^{ω*}] matches M_j(y) to ≤ 7·10⁻⁴ for K = 2·10⁶, z = 60, j ∈ {2,3,5,7,11,13}, y ∈ {1.5,2,3} (`code/annular/exitsets/tilt_check.py`). This is a model check, not a test of the theorem.
- **Open / audit hotspots.** (1) T2 bad set, which needs the polylog fourth moment of τ(k²−j). (2) The CRT product *equality* over one period, used as "≥" in T1, is only "≤" in Lean. (3) Siegel–Walfisz uniformity for j ≤ (log K)^{3/2}.
- **Next.** Formalize the CRT bijection (closes hotspot 2). **Next falsification test:** pre-register, from the tilted model, the fraction of k ≤ 10⁶ with |E_k| ≥ 2^{V} for V = 3, 4, 5, then measure it.
- **Update (same day).** Hotspot 2 is closed: `lean/E414/CRTEq.lean` `count_pair_eq` (CRT product equality) is **Formalized**. Hotspots 1 and 3 remain and need expert review.
- **P25 (pre-registered, scored).** Lemma B mechanism, mean of N_V over k ∈ [9·10⁵, 10⁶]. V = 3 PASS (+8.8%), V = 4 PASS (−0.9%), V = 5 FAIL (−25.9%, the pre-stated direction). C and sympy agree (0 mismatches on 2000 k). Diagnosis: the mean of ω* matches the model within 2%, but the variance is about half. Primes near √n are dependent. The proof (p ≤ K^{1/L³}) is unaffected; the numerical o(1) is slow. **Next falsification test:** a model with a size constraint, frozen before testing on k ∈ [9·10⁶, 10⁷].

## 32. Pause and recursive review (2026-12-21)

Jordan paused research for a cleanup and a review. Changes:
- added `theory/README.md` (reading order, superseded files), `code/README.md` (current versus historical programs) and `.gitignore`;
- `MANIFEST.md` now covers every data file;
- README gained a "where things stand" section, an expanded novelty search, and an updated map;
- the review itself is `docs/REVIEW_2026-12-21.md`. Verdict: the breakthrough bar is not yet met. The nearest candidate is Track B Theorem 3, which needs outside expert review.

The merged branch `near-log` could not be deleted from here (the proxy refuses ref deletes). A drafted size-constrained ω* model (P26) was **not** frozen, because research is paused.

**Next falsification test:** P26, frozen before testing it on k ∈ [9·10⁶, 10⁷].

## 33. Jordan's review of 84c6ff2: T2 endpoint (2026-12-21)

- Jordan found that Lemma T2 (off G) wrote the endpoint as 2^{ω(e)}/K. The condition p ∥ k² − j has period e², so the endpoint is 2^{ω(e)}e/K. **Jordan is right.**
- The repair: restricting to e ≤ K^{1/4} makes the endpoint sum ≤ K^{−1/2}(log K + 1) = o(1). Theorem 3 survives. The fix is in `corrections/2026-12-21_T2-endpoint.md`.
- The incomplete-period lemma is now **Formalized** in `lean/E414/Window.lean` (`count_window_le`, `count_simple_all_window`).
- Research otherwise remains paused. **Next falsification test** (when it resumes): measure the tilted distribution E[y^{ω*}] at several increasing K, following Jordan's suggestion, instead of threshold counts at one scale.

## 34. Research resumed: R_T in Lean (2026-12-21)

- Jordan: "Let's keep forging on." The pause is lifted.
- `lean/E414/PeriodCount.lean` is **Formalized**:
  - `count_simpleAll_eq`: the CRT product over any finite set of primes.
  - `count_simpleAll_le`: R_T ≤ 2^{ω(e)}·e.
- The finite counting behind Lemmas T1 and T2 is now fully machine-checked: the one-period count, the incomplete period and the product over primes. What is still informal in Theorem 3 is only analytic: the Rankin sums, the fourth moment of τ, and Siegel–Walfisz uniformity.
- **P27 (pre-registered, scored).** Tilted moments E[y^{ω*_z}] versus the independence product M_j(y, z), for K = 10⁴–10⁷ and z = K^θ.
  - S27 PASS, H3 PASS, H4 PASS. **H2 FAIL:** I predicted ≥ 5% dependence at z = K; it is 3–5%.
  - Up to z = n^{1/4}, the ratio is 1 within 0.1%.
  - So the P25 variance deficit comes from the large cofactor, not from small primes. At θ = 1 the ratio drifts down about 0.008 per decade (open).
  - C and sympy agree on 300 k.

## 35. True order of A(K) (2026-12-21)

- **Theorem 4 (Proved (informal), candidate).** Σ_{k≤K} a_k ≪_δ K(log K)^{1+δ}. With Theorem 3, both Σ|E_k| and Σa_k equal K(log K)^{1+o(1)}.
  - This beats Li's unconditional (log K)³ and his conditional (log K)².
  - Method: the bound τ/j is used only for j ≤ (log K)^{2^{33}}, and a fourth moment (Markov) is used beyond that. Inputs: Li Lemma 8.6 and Prop 8.9 (both elementary), our §6.2 fourth moment, and Siegel–Walfisz for L_M(1, χ_j) ≪ j^ε.
  - Write-up: `theory/active_deficits_upper.md`. We did not find it in Li, Mian–Siddique or trureturing#25602.
- **Heuristic.** Σa_k ≈ 2K log K + (2γ − 2)K matches the data to 0.1–0.9% for K ≤ 2·10⁴, with a slow positive drift.
- **Next falsification test.** Pre-register Σa_k at K = 10⁵ (and 2·10⁵ if feasible) from this heuristic, plus a separately stated square-deficit correction, then compute.
- **P28 (pre-registered, scored).** Mean a_k on (9·10⁴, 10⁵] is 24.651.
  - Both predictions FAIL: the parameter-free H0 = 24.077, and the fitted H1 = 24.338.
  - The excess over 2 ln k + 2γ grows roughly linearly in ln k from 5·10³ to 10⁶ (0.18 rising to 0.99). The leading constant of Σa_k may be about 2.16, not 2 (open).
  - C and sympy agree on 30 k.
  - The order K(log K)^{1+o(1)} (Theorems 3 and 4) is unaffected.

## 36. Track B consolidated for expert review (2026-12-21)

- `theory/exit_sets_note.md` is a self-contained note: Theorems 1, 3 and 4, the corollary Σ|E_k|, Σa_k = K(log K)^{1+o(1)}, the corrected T2, a Lean map, and an expert checklist (§7). Nothing in it is new mathematics; it is assembled from the existing files.
- Theorem 4's inputs were re-audited against Li's text (Lemma 8.6, Prop 8.9) and against our §6.2 adaptation. No errors were found.
- **Next falsification test:** the constant in Σa_k ~ cK log K. Freeze a prediction for k ~ 10⁷ that includes a model for the j–τ correlation, before computing it.

## 37. Theorem 4′ and the anatomy of the P28 excess (2026-12-21)

- **Theorem 4′ (Proved (informal), candidate).** Σa_k ≪ K log K·log log K, so K(log K)^{1−o(1)} ≤ Σ|E_k| ≤ Σa_k ≪ K log K log log K.
  - The (log K)^δ is removed by averaging L(1, χ_j) over j: (AV), elementary via Pólya–Vinogradov. Siegel–Walfisz is then needed only to remove truncation for conductors ≤ polylog K.
  - Write-up: `theory/active_deficits_loglog.md`. The step to check hardest is the s-character in step 5 of (AV).
- **Exploratory, not pre-registered.** At k ~ 10⁵, square deficits give +4.40 over the generic τ-tail and non-square deficits give −3.83. The net is the +0.58 P28 gap. Any model for the constant c must include both effects.
- **Next falsification test:** a two-component model (square shifts as a product of two numbers; non-square shifts with an L(1, χ_j)-scaled mean), frozen before testing at k ~ 10⁶.

## 38. P29: a no-fit two-component model for the mean of a_k (2026-12-21)

- **What changed.**
  - `p29_model.c` builds the model. At primes ≤ 200, valuations follow their exact local law. Non-square shifts are a reweighted generic block. Square shifts are a reweighted pair of independent numbers of size k.
  - The model was developed at k ~ 10⁵; the version history is in the prereg. It was frozen before measuring the fresh window (8·10⁶, 8.01·10⁶].
- **Result** (`predictions/RESULT_2026-12-21_p29.md`).
  - P29a total: PASS (−0.198).
  - P29b squares: PASS (+0.006).
  - P29c non-squares: FAIL (−0.204, rule ±0.20).
  - P29d: FAIL (closer to the fitted line).
  - Run twice: C sieve, then sympy (3 full a_k, 20 000 τ values), 0 mismatches.
- **Open.** The non-square model over-predicts by a gap that grows with k (−0.02, +0.10, +0.20).
- **Next falsification test.** Freeze a version with Y = 2000. Check whether the k ~ 10⁶ gap shrinks, without looking at any new window. If it does, pre-register a prediction at k ~ 3·10⁷.

## 39. P30: Kubilius cutoff fixes most of the non-square drift (2026-12-21)

- **What changed.**
  - `p30_model.c` keeps the exact local law at all p ≤ √k; P29 used p ≤ 200. The motivation is the Kubilius model in Tenenbaum's survey.
  - It was frozen before data at k ∈ (3·10⁷, 3·10⁷+5000].
  - All four predictions passed: total −0.059, squares +0.029, non-squares −0.087, and the √k-versus-200 comparison.
  - Measured twice, with the C sieve and with sympy, with 0 mismatches.
- **Open.** A slowly growing residual in the non-square part (+0.09 at 3·10⁷). The leading constant c is still open.
- **Track C (Jordan, 07:01 UTC).** The lower-runner race / gap recurrence is **Known**:
  - Li 2606.17926 §9, eq. (9.1), and Lemma 9.1 (the race terminates iff the orbits coalesce);
  - Theorem 10.6 (unbounded gap in any non-coalescing race);
  - parity: Prop 6.1–6.2, with the one-step form formalized by Mian–Siddique;
  - the square-gate / Bunyakovsky obstruction: Prop 12.3.
  See `theory/orbit_gap_dynamics.md`.
- **Next falsification test.** Freeze the model's prediction for the leading constant: mean a_k at k ~ 10⁸, and the excess slope per unit ln k.

## 40. Solution blueprint (2026-12-21)

- **What changed.**
  - `theory/solution_blueprint.md` sets out what a full proof needs, and the status of each part.
  - Exploratory `code/race/gates.c` on the orbit of 1 up to 3·10⁸ found three 2-adic worlds: O, H = 2·O, and Z.
    - H → Z happens only at 2s² (1037 times).
    - Z → H happens at p^e·t² with e ≡ 1 (mod 4) (1032 times, all checked with sympy).
    - Literal square gates occur only 16 times.
  - Necessary condition (elementary): #414 implies that every odd orbit hits a square, or every even orbit does.
- **Open.**
  - L2: F(K) → ∞, i.e. infinitely many n with n + τ(n) a square. We did not find a proof; every route we tried meets the parity barrier.
  - An almost-all theorem in log density (L4) is the realistic intermediate goal.
- **Next.**
  - Lean for L1: the Z→H gate shape and the necessary condition.
  - A conditional statement of the correlation input that L4 needs.

## 41. P31: odd-orbit landing on squares (2026-12-21)

- **Result.** P31a FAIL (mean step +5.5%), P31b FAIL (ratio 1.97), P31c PASS. Two causes:
  - My error: the landing rate on odd numbers is 2/μ, not 1/μ. With that fixed, the ratio is 0.986, but this is post hoc.
  - A design flaw: the 3000 walks coalesced into 7 trunks.
- **Observed.** Odd-orbit trunks at 10¹⁰ have a mean τ 5.5% above generic odd numbers.
- **Next falsification test.** Use independent walks in separated blocks, with 2F/μ_orbit frozen beforehand. Separately, measure the τ-bias of orbit points against their in-degree.

## 42. P32: independent landing test passes (2026-12-21)

- **What changed.**
  - P32 used 400 independent blocks near 10¹¹ with the corrected model 2F(s)/μ_orb, frozen first.
  - Results: landing ratio 0.949 ± 0.048 (PASS); the generic-μ ratio is smaller (PASS); 400 of 400 orbits have τ +5.5% above generic (PASS).
  - The sympy re-walk matches 3 of 4 planned blocks; the 4th timed out.
- **Open.**
  - Why orbit points over-sample multiples of 3. Mod-q Markov chains give 3.9–6.6% depending on q.
  - Turning (T) into a theorem, via the averaged-gate route in the blueprint.
- **Next falsification test.** Freeze a residue-chain prediction for the multiple-of-3 frequency and the τ-excess at a new scale (10¹²). Choose q by a rule fixed in advance.

## 43. P33: residue chain explains 3 | n visits but not all of the τ-bias (2026-12-21)

- **Result.** At 10¹², over 150 independent walks:
  - P33a PASS: the frequency of 3 | n on orbits is 0.3877, against 0.387 predicted.
  - P33b FAIL: the τ excess is +5.40%, against 4.77% predicted.
  - P33c FAIL.
- **Stability.** The excess holds steady across scales: 5.47% at 10¹¹ and 5.40% at 10¹².
- **Checks.** A sympy re-walk of blocks 0 and 1 matches exactly.
- **Open.** Either the residue model has not converged as more small primes are added, or there is a genuine correlation between consecutive orbit points.
- **Next.** A model on a larger modulus, chosen by a fixed rule, tested at 10¹³.

## 44. Independent review; Theorems 5 and 3′; P34 (2026-12-22)

- **Review** (`docs/REVIEW_2026-12-22.md`): Track B proofs re-read line by line, no errors found; Track A not re-audited. No breakthrough; the public bar is not met.
- **New (Proved (informal), candidate):** `theory/exit_sets_kubilius.md`. Comparing ω* with the independent model on the circle |w| = 2 (Lemma L) gives single-value probabilities. Hence Σa_k ≫ K log K/log log K (Thm 5) and Σ|E_k| ≫ K log K/(log log K)^{3/2} (Thm 3′). With Thm 4′ the order of Σa_k is fixed up to (log log K)².
- **Prior art:** Gorodetsky arXiv 2608.14190 (Kubilius model for polynomial values). Credited.
- **P34** (prereg ead3f49): model vs data at k ∈ (10⁷, 10⁷+2·10⁵]: P34a/b/c PASS (B within 0.2%), P34d FAIL (sign). C sieve and trial division agree exactly.
- **Observed:** Σ|E_k|/Σa_k = 0.81 → 0.83 (K = 10³ → 2·10⁴).
- **Open:** Σ|E_k| ≍ K log K (needs collisions across 2-adic blocks); remove the log log losses; effective constants.
- **Next falsification test:** freeze Σ|E_k|/Σa_k at K = 10⁵, then compute.

## 45. Self-audit of Theorems 5/3′; PR 29; P35 (2026-12-25)

- Jordan resumed ("Continue"). Second attempt to break Theorems 5 and 3′: no gap; two small repairs (constant C₁, positivity for Paley–Zygmund), recorded in the file's self-audit section. Literature re-checked: Li proves only linear lower bounds.
- PR 29 opened (review, Theorems 5/3′, P34, NOTES §44).
- **P35** (prereg dbaa333): |E_k|/a_k on (9·10⁴, 9.2·10⁴] = 0.8358. P35a/b PASS. Sympy 5/5.
- **Observed (exploratory):** ratio 0.839, 0.849, 0.852 at k ≈ 3·10⁵, 10⁶, 10⁷. **Conjecture E:** Σ|E_k| ≍ Σa_k.
- **Open:** prove Conjecture E (control overshoot collisions across 2-adic blocks); remove the log log losses.
- **Next falsification test:** freeze the ratio trend (≈ +0.0024 per doubling) and test at k ≈ 10⁸ with a certified τ record bound.

## 46. Theorem 3″ and where Conjecture E stops (2026-12-25)

- **Disproof attempt on Conjecture E:** none found. Ratio |E_k|/a_k rises 0.82 → 0.85 (k to 10⁷); a heuristic collision count (equal-overshoot probability ~ 1/j′) stays a bounded fraction of a_k.
- **Theorem 3″ (Proved (informal), candidate):** Σ|E_k| ≫ K log K/log log K, by using all 2-adic blocks in the band I and bounding cross-block collisions (Lemma C: they force j′ = j mod 2^{V′}; Lemma L2: joint moment). Now K log K/log log K ≪ Σ|E_k| ≤ Σa_k ≪ K log K log log K. Addendum in `theory/exit_sets_kubilius.md`.
- **Lemma C numerically:** 25 equal-overshoot pairs among 493 certified j (150 k near 1.5·10⁴), all obey it (exploratory).
- **Stuck point:** Conjecture E needs control of active j not certified by small simple primes (about 84% of them at k ~ 1.5·10⁴); the large primes of k² − j enter only through crude moments.
- **Next falsification test:** freeze the certified share |S|/a_k under the model at fixed z (e.g. z = 1000) and test at k ~ 10⁷.
- **Second pass on Theorem 3″ (same day):** no gap. Lemma C checked by an independent C program on 2,445 equal-overshoot pairs up to k ≈ 10⁷ (0 violations). The joint moment needs only the fourth moment (AM–GM), so C₁′ = 2^{70} was unnecessary.

## 47. Large-prime routes; almost-all merging reduces to L2 (2026-12-25)
- `theory/route_large_primes.md` (Heuristic): four routes against the large-prime loss in Conjecture E.
  - R1 Gorodetsky TV, R2 Bonferroni and R3 Rankin gain at most iterated-log factors.
  - R4 is a uniform Selberg–Delange law for τ on k² − j, which is open.
  - Track B has reached the ceiling of elementary methods: K log K/log log K ≪ Σ|E_k| ≤ Σa_k ≪ K log K log log K.
- **Formalized** (lean/E414/Feeding.lean): `fed_squares_infinite_of_hits` and `fed_squares_infinite_of_414`.
  - Infinitely many starts that reach a square, or #414 itself, imply infinitely many fed squares (L2).
  - So L3, L4 and L6 each imply L2. Almost-all merging cannot avoid L2.
- `theory/almost_all_reduction.md`: the routes to L2 we checked.
  - Fixed j is parity-blocked. Odd j is impossible for large m. The c² factoring is twin-type.
  - The one open route is a Heath-Brown τ(n) = τ(n+1)-style coincidence argument (Heuristic, untested).
- Open: L2. Next falsification test: pre-register the count of fed squares ≤ M with the shape m² − j = a·P (Ω(P) ≤ 3) against the sieve-shape model, at M ~ 10⁸.

## 48. L2 settled modulo GGPY: infinitely many n with n + τ(n) a square (2026-12-25)
- **Theorem L2 (Proved (informal); one Known input, GGPY 2009 Theorem 2).**
  - Statement: infinitely many n have n + τ(n) = □.
  - Construction: n = (m − c)(m + c), with m − c and m + c drawn from an admissible triple 2310x + 61, 154x + 3, 30x + 1 (multipliers 1, 15, 77). Any two of these being E2 numbers gives τ(n) = c² with c ∈ {8, 16}.
  - **Formalized** with GGPY as hypothesis: `fed_squares_infinite_of_GGPY` (lean/E414/FedGGPY.lean).
  - Checked twice: Python with sympy, and C with trial division. 23,660 hits to x ≤ 2·10⁵, 0 violations.
  - `theory/fed_squares_ggpy.md`.
- Correction: §47 and `almost_all_reduction.md` §2 said L2 was parity-blocked. It is not. Fixing the pair of forms is blocked, but GGPY's triple trick lets the theorem choose the pair.
- Novelty: we did not find it. GitHub `1337isnot1337/solved-conjectures` issue 1206 (text pasted by Jordan, 2026-12-25) is another worker's 24-hour reservation of #414, with no fed-squares or GGPY argument. Another group is active on #414: watch it. Label stays Proved (informal) until an outside review.
- Open: L3 (a positive density of odd orbits hitting a square) and Li's dynamic square gates.
- Next falsification test: pre-register the count of fed squares ≤ M produced by GGPY-type triples (all a, s choices) against the total F(M) at M ~ 10¹⁰.

## 49. Li's second layer; P37 (2026-12-26)
- Layer 2 (Li Rem 12.4): actual orbits must reach fed squares. Locally that is hypothesis (T) on the GGPY squares.
- **P37 (pre-registered, cac65fc).**
  - Setup: 559 GGPY squares at S ∈ [5·10¹², 3.4·10¹⁴], one independent odd walk each.
  - P37a PASS: hits/E = 1.053, 109 vs 103.5.
  - P37b PASS: hits via the GGPY feeder / E_g = 1.081.
  - P37c FAIL: mean count of the other feeders 0.696 < 0.75.
  - Second method (sympy re-walk) matches exactly.
  - `predictions/RESULT_2026-12-26_p37.md`.
- Observed: odd orbits treat GGPY squares as ordinary gates.
- Open:
  - An even-world GGPY construction, since the orbit of 1 is mostly even.
  - Why the other feeders of GGPY squares number 0.70 rather than ~1.
- Next falsification test: pre-register the generic mean feeder count per odd square at S ~ 10¹³ for the classes m ≡ 53, 61, 69 (mod 2310) against all odd m.
- §49 addendum, `theory/layer2_worlds.md`:
  - Odd squares are fed only from O. H feeds squares only through n = 2s², with m² − 2s² = 2τ(s²). Z feeds even squares freely.
  - So the odd GGPY squares serve odd orbits. For the orbit of 1, which lives in H, Layer 2 is Conjecture A (Pell-near exits).
  - Direct H-feeding infinitely often is a Mersenne-type problem (Heuristic).
- Next construction: a Z-world GGPY triple with fed even squares near 2s².

## 50. P37c explained (exploratory); Z-world route dead (2026-12-26)
- The P37c deficit comes from roughness, not from the residue classes. Mean F for random odd roots is 0.97; for the classes mod 2310 it is 0.96; for rough roots (L₁, L₂ free of primes ≤ 100) it is 0.69, matching P37's 0.70. Exploratory: `theory/z_world_route.md` §1.
- Fed even squares within distance D of some 2s² number O_D(log X) up to X (Proved (informal), a Pell count bound). Whether a linear-form (GGPY) construction can hit infinitely many is Heuristic-blocked (E2 values along Pell sequences), not disproved. Layer 2 for the orbit of 1 reduces to equidistribution of exits in the fractional part of s√2. Exploratory, on seen data: 40,264 exits to 10¹² look uniform (KS D = 0.0047 < 0.0068).
- Next falsification test: pre-register the rough-model F for pairs (1,3) and (2,3) at a new size. Separately, test whether the fractional part of s√2 over the orbit-of-1 exits s is uniform (we have 1887 exits below 1.1·10⁹ in the merged excursion data).
- 2026-12-26: `theory/fed_squares_note.md` is the expert-ready note on L2 (repository-private), with four reviewer questions: GGPY's E₂ definition, the form of Theorem 2 for general linear forms, a count, and prior art. The label stays Proved (informal).
- 2026-12-26: GGPY hypotheses confirmed from the uploaded preprint, arXiv math/0609615v1. E₂ = products of two distinct primes. Theorem 2 holds for any admissible triple of distinct forms a_ix + b_i with a_i > 0, with prime factors > n^{1/144}. J = 0.00016493 > 0 recomputes. Our triple is covered. The published 2009 version has not been compared. `theory/fed_squares_note.md` updated; the label stays Proved (informal) until outside review.

## 51. While review is out (2026-12-26)
- **Count of fed squares (Proved (informal), crude).** From the GGPY weights: #{m ≤ M : m² fed} ≫ M/(log M)^{21+ε}. The steps are the S ≤ 2Σ_good Λ² bound, |λ_d| ≪ (log R)^k, at most 16τ(third form) divisors, Cauchy–Schwarz and Σ τ⁴ of a linear form. The truth is likely M/(log M)^{2+o(1)}. Added to `theory/fed_squares_note.md`.
- Deeper prior-art search for "n + τ(n) square infinitely often" (OEIS, arXiv, web): nothing found.
- `theory/exit_sets_reviewer_note.md`: an expert-ready note for Track B (Theorems 3″, 5, 4′), with hotspots and three reviewer questions.
- Next falsification test: pre-register the count of constructed fed squares per dyadic range of x against a two-E₂ sieve heuristic, M(log log M)²/(log M)²·(local factor), at x ~ 10⁶–10⁷.

## 52. P38 and the collision step in Lean (2026-12-26)
- **P38 (pre-registered, 36bcdde): PASS.** The two-E₂ model for the constructed fed squares predicts counts at x ∈ [2²⁰, 2²¹) and [2²², 2²³) to within 1% (1.006 and 1.008, with every pair inside ±8%). A sympy recount matches exactly. Observed for x ≤ 8.4·10⁶; that the shape X(log log X)²/(log X)² persists is Conjectured (see corrections/2026-12-26_p38-label.md).
- Proved count still M/(log M)^{21+ε}. The route to (log M)³ needs a small-prime lemma for GPY-type weights (the analogue of Maynard's Prop 4.2). Conjectured, recorded in `fed_squares_note.md`.
- **Formalized:** `card_le_overshoots_add_collisions` (lean/E414/CollisionCount.lean), step 2 of Theorem 3″. Certified deficits give at least |S| − #{x ∈ S : x mod 2^{V′} ∈ S, V′ < v(x)} distinct overshoots. Theorem 3″'s elementary combinatorics is now all in Lean (Lemmas A, B, C and this step). Analytic inputs (Lemma L, F, Λ, L2) remain informal.
- Next: Conjecture E's large-prime obstruction (coordinator's item 3), or the small-prime lemma for GPY weights.

## 53. Conjecture E: loss anatomy, P39 (2026-12-26)
- **P39 (pre-registered, 391d4bd): all PASS at k ∈ (5·10⁵, 5·10⁵ + 2000].** Ratio 0.842. The loss is 64% odd-τ-part deficits and 36% certified cross-block pairs. Class sizes are geometric (n₃/n₂ = 0.174). A sympy recount matches exactly.
- `theory/conjecture_E_anatomy.md`: the obstruction is certification, not collisions. A multiplicity route would give Conjecture E from Σ_o m_o² ≪ Σa, an upper-bound correlation that is not parity-blocked. Open.
- Next falsification test: pre-register Σ_o m_o²/Σa at k ≈ 10⁶.

## §54 (2026-12-26) Conjecture E: stress test of the multiplicity route
- Changed: tried to break M2 ≪ Σa (M2 = Σ_k Σ_o m_o²) at k up to 2.9·10⁹, structured and square k: ratio 1.34–1.46, max class 7, drifting down. P40 (3 fresh windows) PASS; P41 zero-parameter independence model PASS (1.361 vs 1.348 at k≈2·10⁶). Both checked by C (msq.c, msq2.c) and sympy.
- Proved (informal): P(K) ≤ C·Σa ⇒ Conjecture E with c = 1/(1+C); under independence C ≤ 1 ("distinct values add to ≤ 1"). theory/conjecture_E_anatomy.md §4.
- Open: an average upper bound for τ at two shifts of k² taking prescribed exact values; Rankin loses log powers, sieve upper bounds need multiplicative weights.
- Next falsification test: does the model still match within 0.04 on structured k (primorial multiples, where the ratio runs ≈ 0.07 higher)? If it fails there, local factors (j mod small p) carry real correlation.

## 55. P42 (filed as "p34_hybrid"; see predictions/RELABEL_2026-12-26_p42.md): hybrid residue chain at 10¹³ (2026-12-26)

- **Result.** Over 150 independent walks, the orbit τ excess is 5.342% (standard error 0.012).
  - P42a FAIL: the hybrid model predicted 5.155%.
  - P42b PASS: the residual is +0.187 percentage points, the same as at 10¹².
  - P42c PASS: the frequency of 3 | n is 0.3875.
  - A sympy re-walk of 2 blocks matches exactly.
- **Stable excess.** 5.47%, 5.40% and 5.34% at 10¹¹, 10¹² and 10¹³.
- **Mechanism (exploratory, `pfreq.c`).** Orbits over-visit multiples of every small prime: 3 by 16%, and 5–47 by 0.4–1.9%. Residue chains explain about 96% of the excess.
- **Open.** Is the 0.19 residual from cross-prime interactions, or a correlation beyond residues?
- **Next.** A joint chain on a large, well-populated modulus (a bigger model block or sparse estimation).

## 56. Literature check: most candidate theorems are prior art (2026-12-26)
- **Changed.** A full read of github.com/Hyp6666/erdos-414-spiro (2026-11-28, unrefereed, Codex-assisted) shows it already claims L2 (fed squares, τ ∈ {64, 256}, GGPY), long feederless runs (our Theorem R / Corollary D), and X log X ≪ Σ|E_s| ≤ Σa_s ≪ X log X (supersedes Theorems 3″, 4′, 5; implies Conjecture E). The L2 method is Known from GGPY, IMRN 2011. Our 2-adic trap and square-pair observations are in Szczupak (Zenodo, 2026-09) and research.muzz.in (2026-11, to 10⁹). Correction: `corrections/2026-12-26_prior-art-hyp6666.md`. Ledger: `theory/literature_check_2026-12-26.md`.
- **Still not found elsewhere (all Observed/Heuristic):** orbit-of-1 squares beyond 10⁹ (21 below 10¹²); Pell-near structure of square-reaching exits; constant 2 in Σa_k ~ 2K log K; the P41 independence model; the residue-chain account of the 5.3% τ excess.
- **Open.** Audit H66's frontier proof (Lemma "char" and the Tenenbaum step). Tell Goldston about the prior art (needs Jordan).
- **Next falsification test.** Pre-register the H66 positive-proportion claim numerically: the fraction of odd roots S ∈ (X, 2X] with a feeder, at X = 10⁵ and 10⁶, should stay bounded below; freeze the predicted fraction in a prereg file before computing. If it decays like 1/log log X, their claim is suspect.

## 57. Literature rule; audit of the H66 frontier proof; P43 (2026-12-26)
- **Standing rule (Jordan).** Exhaustive literature search before and during any claim: `docs/LITERATURE_PROTOCOL.md`.
- **Audit.** `theory/audit_hyp6666_frontiers.md`: no error found in the H66 "Square frontiers" proof. Tenenbaum's local upper bound (JNT 182, 2018, Thm 1) was checked against its statement: uniform as used. Label: Known (claimed, unrefereed), audited, no gap found.
- **P43 (pre-registered, 58b5d06): all PASS** at k ≤ 10⁷. a/ln k ≈ 2.15 (flat); |E|/a 0.830 → 0.854; every k has |E_k| ≥ 0.5 ln k. sympy: 20/20 match. P43d (our constant 2) passed narrowly with a growing deviation (+0.75% → +4.33%); the slope looks like ≈ 2.17 (exploratory).
- **Next falsification test.** Pre-register the leading constant: fit nothing; derive C from the independence model Σ_j P(τ(s² − j) ≥ j) with local factors, freeze, then test at k = 10⁸.

## 58. Pell-near landings: P44 (2026-12-26)
- **Literature protocol run** (log in `docs/LITERATURE_PROTOCOL.md`): no source treats landings from Pell-near exits. Hyp6666 `notes/exits.md` covers entries to H, square-avoiding prefixes and 2-adic spectra, not this.
- **P44 (pre-registered, c173466).** 11,429 Pell-near exits at s ∈ [9·10⁷, 1.2·10⁹]. P44a PASS: 48 hits vs 45.4 predicted by (T). P44b FAIL: only 52% of hits have g ≤ 10⁴ (predicted ≥ 70%), because the Z-walk's reach grows with s. sympy re-walk 8/8 match.
- **New heuristic, `theory/pell_landing.md`:** reach Λ(s) ≍ (log s)², landing ≍ 1/log s, exit rate ≍ 1/log s, so Q(X) ≍ log X (Conjecture A's order from three measured factors). Exploratory: Λ ≈ 7·10³ → 10⁴ from s ≈ 5·10⁷ to 5·10⁸.
- **Next falsification test.** Pre-register Λ(s) at s ≈ 10¹⁰ from Λ = μ_Z/p_exit measured at s ≈ 10⁹.

## 59. P45: the reach of Z-walks grows like (log s)² or a bit faster (2026-12-26)
- **P45 (pre-registered, b357cdc): all PASS.** Calibration at s ≈ 10⁸, target at s ≈ 2.5·10⁹, 2000 walks each. The ratio of mean reach is 1.496 ± 0.054, against 1.368 predicted by (log s)². "No growth" and "∝ log s" are rejected. sympy re-walk 13/13 match.
- **Caveat.** All parts landed high (+9%, +12%, +3 points). The growth looks like L^{2.6±0.2} (exploratory). If real, it pushes Q(X) above log X unless landing or exit rates compensate.
- **Next falsification test.** Measure the exit rate ρ(s) of the conjugate odd orbits (factor 3) and the landing factor on one scale, and pre-register the product's growth in ln s: constant (Q ≍ log X) vs growing like L^{0.6}.

## 60. P46: square hits per unit of ln s look constant (2026-12-26)
- **P46 (pre-registered, f9afb4f): PASS.** A = ρ·K/(8√2), the expected square hits per unit of ln s, is 1.40 at s ≈ 10⁸ and 1.44 at s ≈ 2·10⁹ (ratio 1.027). The exit rate falls 10% and the landing integral rises 15%. Consistent with Conjecture A's order; cannot exclude growth like L^{0.6}. sympy 16/16.
- **Caveat.** (T) overestimates landing on random odd squares by about 13% in these runs (0.888, 0.845; both inside the band but about −2.5σ each).
- **Open.** The heuristic count ≈ 1.4 ln X is about twice the orbit of 1's observed 21 squares below 10¹² (0.76 ln X). Candidates: selection bias of the orbit's exits, the (T) excess, bookkeeping.
- **Next falsification test.** Compare A for exits actually visited by the orbit of 1 (from the 10¹² excursion data, s ≥ 10⁵) with A for random s at the same heights, pre-registering "equal within 20%". A gap would measure the selection bias directly.

## 61. P47: no selection bias in the orbit's exits (2026-12-26)
- **P47 (pre-registered): all PASS.** Orbit-of-1 exits (39,406, s ≥ 10⁴) vs 10 matched random s each: pass-rate ratio 1.055 ± 0.11, mean-q ratio 0.986. The model predicts the orbit's own 3 hits there (3.37). sympy 10/10.
- So the √2-position and reach of the exits the orbit visits look random. This closes the "selection bias" open item of §11 at these heights (Observed, s ≤ 7·10⁵).
- **The factor of 2 (exploratory).** Expected hits per unit ln s are ≈ 0.79 on the orbit at s ∈ [10⁴, 7·10⁵] vs ≈ 1.4 at s ≈ 10⁸–2·10⁹. The 1.4·ln X estimate was an extrapolation; A(s) rises slowly and seems to flatten.
- **Next falsification test.** Map A(s) at s ≈ 10⁶, 10⁷ (model, random s, pre-registered interpolation between 0.79 and 1.40) and predict the orbit's next squares: expected count of new squares between 10¹² and 10¹⁴ = 2·∫A d ln s.

## 62. A(s) map (P48) and a frozen orbit prediction to 10¹⁴ (P49) (2026-12-26)
- **P48 (pre-registered): PASS.** A = 0.985, 1.137, 1.151 at s ≈ 3·10⁵, 10⁶, 10⁷ (then 1.40, 1.44 at 10⁸, 2.5·10⁹). The exit rate falls and the landing integral rises; A creeps up and flattens. (T) is 7–14% high on odd squares at every scale. sympy 15/15.
- **P49 (frozen, not yet run).** Using the A map and the orbit's exit factor c = 0.904 (fit at s ≤ 7·10⁵): expected new squares on the orbit of 1 are 2.35 in (10¹², 10¹³] and 4.73 in (10¹², 10¹⁴]; pairs Poisson(2.37), 95% range [0, 6]. Needs a long orbit run from the saved 10¹² state.
- **Open.** Whether A → constant (Q ≍ log X) or keeps rising slowly. Whether the 10% (T) excess on odd squares has a structural cause.

## 63. P50: the orbit of 1 to 10¹³, one new pair (2026-12-27)
- **New program `code/orbit/orbO.c`** walks the H-world shadow m → m + τ(m) on odd m (h(2m) = 2h(m)) with an odd-only, division-free sieve, and walks each excursion exactly. About 5× faster than orb5. It matches orb5 byte for byte on two overlaps.
- **Run from 1 to 10¹³** (about 8 h, two restarts resumed from saved state): 117,648 exits. All four frozen checks pass: old 10¹² data reproduced and the same orbit as orb3; orbit-free re-walk identical on 76,967 new exits; 41/41 factoring spot checks; sympy re-walk of both new squares.
- **Observed: Q(10¹³) = 23.** The new pair is 1974368² and 1974413² from exit s = 1396089, gap 7,582, k ≡ 0 mod 4. The odd phase lasted 10.7 million steps (the longest seen).
- **Scores.** P50a PASS (1 pair, expected 1.175). P49b PASS. 12-20 P2 PASS (21..25), P3 consistent, P4 split (gap < 10⁴ yes; not in the g ≤ 1500 list). P49a (to 10¹⁴) open.
- **Correction.** Check V2 found a bug in `exsamp.c` (prime list too short for spans > 2²⁴). It is fixed, and no past data are affected (`corrections/2026-12-27_exsamp-prime-limit.md`).
- **Next falsification test.** P49a: (10¹³, 10¹⁴] should hold 1.19 more pairs (P49's model, nothing refitted). It needs about 3 days on 4 cores, or roughly half a day on a 64-core machine. orbO resumes from `exc.txt.state` at 10¹³ (final state saved as `data/orbit/p50/orbO_state_at_1e13.txt`; copy it to `<excfile>.state` and run `orbO 100000000000000 <excfile> resume`).

## 64. Track audit: question the requirement, then cut (2026-12-27)
- **Changed.** `docs/AUDIT_2026-12-27_tracks.md`: new requirement = true, checkable, beyond the prior-art ledger, and moving a named open question. 18 tracks rated. Proposed (no files deleted): KEEP the constant in Σa (main theorem target: H66 has only ≍), the orbit-of-1 Pell landing (as one written note, no more compute), and merging PR 43. CUT Track B, Conjecture E, L2 and its count, the 10¹⁴ run P49a (it cannot fail: P(≥ 6 pairs) = 0.0014 under the model), residue chains, Z-world, the race, the H66 numeric check. MERGE Track A and the almost-all programme into notes that credit H66. New candidate: lower H66's R(N) constant 0.741.
- **Literature.** Two repositories new to our log: PatrickGartside/erdos-414 (orbit of 1 to 10⁹, self-described as reproducing known results) and a vibemathing template (no claims). H66 unchanged since 2026-11-28.
- **Open.** Jordan's OK on the cuts; the Goldston follow-up (recommended).
- **Next falsification test.** Derive C in Σa ~ C·K log K from a zero-parameter local-factor model, freeze it, and test at K = 10⁸ with two programs (fail if off by more than 2%).

## 65. The constant in Σa: square shifts explain the "2.16" (P51, 2026-12-28)
- **Changed.** `theory/sigma_a_constant.md`. Σ_{k≤K} a_k counts the steps n → h(n) that reach or jump over a square (Proved, elementary). Split a_k = S_k (square shifts j = c², where k² − c² = (k−c)(k+c)) + N_k.
- **Proposition S (Proved (informal); input Henriot 2012 Thm 3).** Σ_{X<k≤2X} S_k ≪ X(log X)^{2√2−2} log log X, so the square part is o(K log K).
- **P51 (pre-registered, fcb7271): all PASS.** S grows like (log k)^{0.825} from k = 10⁸ to 10¹⁴ (predicted 0.70–0.95; exponent 1 rejected). S/M = 0.771–0.773 at every scale 10⁵–10¹⁴. Full a_k at 3·10⁸: 42.417 vs model 42.461. Second methods: p29_measure (2000/2000 identical), sympy 20/20.
- **Reading (Heuristic).** The square surplus is partly cancelled by a depletion of the non-square shifts, a fraction θ that falls slowly (0.87 → 0.71 from 10⁵ to 3·10⁸). That makes the slope look like 2.16–2.2 at accessible sizes.
- **Conjecture C2 (Conjectured):** Σa_k ~ 2K log K. Open part: Σ N_k ≤ (2 + o(1))K log K.
- **Next falsification test.** Extend P51 to k = 10¹⁶–10¹⁸ (128-bit) and pre-register S/M ∈ [0.742, 0.802] and the local exponent in [0.75, 0.90].

## 66. Orbit-of-1 write-up; the R(N) constant (2026-12-28)
- `theory/orbit1_pell_note.md`: one self-contained note for track 6 (census to 10¹³ with the 11 Pell-near pairs, the mechanism, the tested heuristic, and what a proof would need). No new compute.
- `theory/rn_constant_assessment.md`: English summary of H66's R(N) ≤ 0.741 log N proof, and why the crossing-count method stops there. The primorial centre is already optimal; a single point sees the same jump-length scale (log X)^{2 log 2}; capping does not help. Heuristic. Verdict: drop track 13 unless a merging idea appears.
- **Open.** C2's non-square upper bound. Lower bound for the square part, Σ S_k ≫ X(log X)^{2√2−2−ε}.
- **Next falsification test.** P51 extended to k = 10¹⁶–10¹⁸ (see §65).

## 67. Conjecture C2: what it needs (2026-12-29)
- **Reformulation (Formalized 2026-12-29: `lean/E414/Crossing.lean`, `a_eq_crossCount`, `a_eq_a'`).** Σ_{k≤K} a_k = Σ_{k≤K} C(k²), where C(y) counts the edges passing over y (Li's and H66's component quantity). C2 says crossing counts at squares have the same mean (2 log k) as at all integers.
- **Reduction (Heuristic sketch).** Small-prime statistics (fundamental lemma; the pairs (k, j) have level K^{1−ε}) and the mean of τ of the rough part (divisor pairing, level K) are reachable. They would give C2 if the parity of the number of large primes did not depend on the block of shifts j. Sieve information cannot rule that out, so no sieve proof gives the constant 2. Needed: Hypothesis Λ_sq (Liouville of the rough part of k² − j averages to zero over j ≤ (log K)^A). Not found in the literature.
- **Verdict.** C2 stays Conjectured. It hits the same parity wall as Track B, L2 and Conjecture A.
- **Next falsification test.** None planned on C2 itself. The smaller reachable targets are the lower bound for the square part and an explicit sieve constant C′; see `theory/C2_reduction.md` §4.

## 68. C2 second pass (2026-12-29, "forge on")
- **Proposition S⁻ (Proved (informal), sketch):** Σ_{X<k≤2X} S_k ≫ X(log X)^{2√2−2}(log log X)^{−1}, via the Kubilius model for (k−c, k+c) plus Poisson large deviations (optimum α = √2). With Proposition S, the square part is settled up to log log powers.
- **Explicit C′:** dropped. Known explicit Shiu-type constants (Bordellès 2402.12333) cover intervals only and are astronomically large. Σa ≪ K log K stays inexplicit (H66).
- **Parity:** the refined need is Hypothesis I_sq (the law of τ(rough part) is independent of the block of j). Λ_sq is necessary but maybe not sufficient (correction to §67's wording). Smoothing in y is tautological (§3b). Closest literature: Pouly (Zenodo, 2026-12-20) needs H ≥ N^{1−o(1)}, and his Thm 1.3–1.4 show multiplicative methods cannot go shorter; we need polylog H.
- **Open / next falsification test:** C2 stays Conjectured. No new test planned. The independence model (assumes I_sq) already matches 3e8 within 0.1%.
- **Formalized (2026-12-29):** the crossing identity a_k = C(k²) for every k ≥ 1, its sum over k ≤ K, and the fact that the shift j = 2k−1 never counts. File `lean/E414/Crossing.lean`, no sorry, standard axioms only. Second method: a Python brute force for k ≤ 400 found 0 mismatches.

## 69. Consolidation (2026-12-29, Jordan chose "Consolidate #414")
- `docs/STATUS_2026-12-29_414.md`: one reviewer-ready table of settled results (labels, files, origin), what is open, and the parity wall.
- Lean: crossing identity Formalized (`lean/E414/Crossing.lean`).
- Hyp6666 repo disappeared from GitHub; archival copy of 1c90a7e kept (project files, SHA-256 in the status doc).
- Next falsification test: none on #414 until a new idea about the large-prime law near squares.

## 70. Issue 49 recheck (2026-12-30, Jordan: "Yes do this")
- Issue 49 (Alexios Tsakalis, AI-assisted, unreviewed): numerical data on the hypotheses of Li's Thm 12.2, U_k = A_k(E_k), k ≤ 99999, CSV attached.
- P52 (prereg e48bef0, frozen before runs): **all preregistered checks PASS.** C (`code/issue49/u49.c`) and Python (`u49.py`) are byte-identical; Mian–Siddique's ledger agrees to k = 5000; Li's table agrees to 12; his CSV agrees on every row (94 rows list a different pair of the ≥3 offsets).
- Observed (k ≤ 99999): |U_k| > 2 for 213 k, last 2784; |U_k| = 1 only at 3, 5, 315; same-parity |U_k| = 2 only at k = 9; 0 ∈ U_k for 6,833 k (6,806 odd squares); 1/3 of odd-square gates have no feeder; 160/213 exceptions have an even walker ≡ 0 mod 4.
- Claim 5: exit rate of u → u + τ(u)/2 is 0.98 × π²/(4 ln X) at 1.25e9 and 1e12, flat in age. The constant has a short first-principles derivation (u = p·m²), Heuristic.
- Claim 4b (1 − 0.826^f) is a fitted curve; data lie systematically below it as f grows. His count 18,039 not matched (range unknown).
- Our own bug (odd start gap mixing parities in the claim-5 walk) was found and fixed before reporting.
- Credit: the |U_k| ≤ 2 range and the parity/mod-4 counts are Tsakalis's; we did not find them earlier in the literature. Reply to the issue drafted, NOT posted (needs Jordan's OK).
- Open / next falsification test: any k > 2784 with |U_k| ≥ 3 or a same-parity pair (none up to k = 2e5, C and Python identical; next: beyond 2e5).

## 71. Parity wall: second literature review and untried methods (2026-12-30, Jordan: "2. Let's be bold")
- **Literature (Known (claimed, unrefereed), mostly OpenAI preprints, Sept–Dec 2026):** ordinary two-point Chowla; μ(p − 1) = 1 infinitely often; Poisson–Dirichlet law for p − 1; no Landau–Siegel zeros (Tao blog sketch, Banks/Kerr/Green digests); ERH for Dedekind zeta. All use two linear forms (or have no parity content). None reaches k² − j. For one irreducible quadratic even sign changes of λ are open (Teräväinen Conj. 1.2).
- **New forms of the wall:** (1) I_sq ⇐ PD(1) for k² − j uniformly in j; Bharadwaj–Rodgers give PD at level 1 only, quadratics have level 1/2 (Heuristic link). (2) Harmonic form: Λ_sq needs near square-root cancellation in Σλ(n)e(m√n), m ≤ √X/J (Heuristic). (3) Siegel-zero conspiracies are harmless for Λ_sq (complete sums of (k² − j | q) equal −1; checked q ≤ 103, j < 40).
- **Proved (elementary):** dilation identity Σ_{k≤K, p∣k} λ(k² − p²j) = Σ_{m≤K/p} λ(m² − j). Route R1 (dilation lift + entropy decrement) analysed: fails at the sparse pattern k² − jy², by a power.
- **Ranked next steps:** R3 numerical I_sq test (cheap falsification), R1 note, R4 parity window LP, R2 transfer of the PD method (bold), R5 function-field model. Jordan's call.
- **Next falsification test:** R3, the law of large prime factors of k² − j by block of j against PD(1).

## 72. R2: transfer map of the 2026 PD method to k² − j (2026-12-30, Jordan chose R2)
- Read the OpenAI PD-for-(p − 1) paper's architecture (Known (claimed, unrefereed)). Its only beyond-level-1/2 input is a one-sided marked Type II estimate on the prime endpoint p = mn, with (log x)^{−D} savings.
- **Sparsity obstruction (Heuristic verdict + Observed evidence):** squares are power-sparse. Via 1_□ = λ * 1, T = Σ_{k≤√X} λ(k² − j) splits into dyadic pieces of size ≈ 0.5√X, already the trivial bound for T. P53 (prereg 37af7c9, C = Python at 10⁶ and 10⁷, C to 10⁸): all 4 checks PASS 15/15; pieces cancel by factors 69–1716; T ≈ X^{1/4}. Parametrizing by k instead needs level-one root equidistribution (record ≈ x^{0.65}, Pascadi 2024).
- Every sieve, marking, memory and probability step would transfer. A level-one theorem for quadratic roots would give PD(1) for k² − j and I_sq.
- **Verdict:** R2 closed as a transfer. The wall has now appeared three times as polynomial sparsity (R1, harmonic form, R2).
- **Next falsification test:** none on the wall. Candidates: R4 (parity window LP) or switch problems; Jordan's call.

## 73. R4: the parity window for C2's constant (2026-12-31, Jordan chose R4)
- Selberg-type conspiracy w = 1 + ε_j φ(n_s) λ(n) keeps all level-1/2 congruence sums and the τ-mean, and moves Σa by the factor 1 ± Δ.
- **Proved (elementary):** for squarefree-supported laws, Σ_j s(j)E[λ1{τ≥j}] = (Eτ + 2Eλ)/3 with s(j) = (−1)^{⌈log₂ j⌉}; Poisson model Δ = 1/3 + (2/3)e^{−3λ₀} exactly.
- **P54 (prereg cddb3ea):** (a) PASS; (b) FAIL (integers: Δ = 0.109, 0.105 with j-only signs; prime squares smear the sign pattern, our model error); (c) FAIL (family 0.148, +41% vs integers). C = Python byte-identical (integers 10⁶ at 10⁹; family all 1764 j at k ≈ 10⁵).
- **Post hoc (exploratory):** signs allowed to see the small-prime class (what sieves see): Δ = 0.315–0.330 (integers, 10¹²), 0.303 (family, k ≈ 10⁶).
- **Verdict (Heuristic barrier):** sieve-level information cannot pin C better than ≈ [1.4, 2.6] at k ≈ 10⁶, tending to [4/3, 8/3]. The full LP beyond parity can only widen it; not pursued.
- **Scope:** barrier for sieve-only arguments; no necessity claim (see `corrections/2026-12-31_review.md`, which also corrects §§67–72: S⁻ withdrawn; Λ_sq/I_sq not proved necessary; P53 needs o(√X/log X) per piece, not an extra power; λ(k² − 2) takes both signs infinitely often by the Pell method, Borwein–Choi–Ganguly arXiv 1109.3107, so my §71 line "even sign changes are open" was wrong for such j).
- **Next falsification test:** family Δ′ at k ≈ 10⁷ (predict 0.30–0.34). Otherwise #414 is at a natural end; Jordan's call.
