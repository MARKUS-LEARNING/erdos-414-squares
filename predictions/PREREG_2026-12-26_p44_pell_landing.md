# P44 — pre-registration: do excursions from Pell-near exits land on the next even square at the (T) rate?

Frozen 2026-12-26 before the target range was computed. Hash in `predictions/SHA256SUMS`.

## Why
For the orbit of 1 (which lives in H = {n ≡ 2 mod 4}), every square hit starts at an exit n = 2s², s odd.
The walk then moves in Z = {n ≡ 0 mod 4} and can land on the next even square k² (k the next even
integer above s√2) only if the gap g = k² − 2s² is small. Conjecture A (Q(X) ≍ log X squares on the
orbit of 1) rests on two pieces: how often the Z-walk reaches k², and whether, once it reaches k², it
lands there at the generic rate of hypothesis (T): probability 2F/μ, where F counts feeders of k² and
μ is the walk's mean step (P32, P37 passed this for odd squares). This test checks the second piece on
independent walks, orbit-free, at a fresh height.

Literature protocol (docs/LITERATURE_PROTOCOL.md) run first: Hyp6666 (`notes/exits.md` read in full),
Szczupak, research.muzz.in, OEIS A165494–A165496, web searches on divisor counts along Pell/Lucas
sequences and on equidistribution of s√2 along dynamical sequences. None treats landing from
Pell-near exits.

## Design (code `code/orbit/p44/p44.c`)
- All odd s ∈ [9·10⁷, 1.2·10⁹] with g ≤ G = 5·10⁴.
- Sieve τ exactly on [2s², k²]. F = #{n ∈ [2s², k²) : n + τ(n) = k²}.
- Walk from 2s² + τ(2s²) while the current value is ≡ 0 mod 4 and below k². "pass" = reached ≥ k²;
  "hit" = landed exactly on k².
- Model: for each passing walk p = 2F/μ, μ = Στ/steps along that walk. E = Σ p.

Seen beforehand (pilot, excluded): s ∈ [3·10⁷, 9·10⁷], G = 3·10⁴: 2,907 exits, 648 passes, 17 hits,
E = 15.54 (`data/orbit/p44/pilot_3e7_9e7_G3e4.txt`). Expected E in the target range: roughly 35–40.

## Predictions
| id | statement | rule |
|---|---|---|
| P44a | hits / E | within [0.65, 1.35] |
| P44b | share of hits with g ≤ 10⁴ | ≥ 0.70 |

## What would change our mind
- P44a fails low: Pell-near even squares are harder gates than generic squares, so Conjecture A's constant
  (or even its order) would need a new factor.
- P44a fails high: they are easier gates; look for structure in τ near 2s² (e.g. 2-adic).
- P44b fails: hits come from far gaps, so the Pell-near picture of Conjecture A is wrong.

## Second method
Python with sympy divisor_count (no sieve): re-walk every hit with s ≤ 2·10⁸ (at most 5) and 3 random
passes, comparing F, pass, hit, steps and Στ exactly.
