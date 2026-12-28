---
name: orbit1_pell_note
description: Self-contained write-up of the orbit-of-1 square census to 10^13 and the Pell-near mechanism
---
# Squares on the orbit of 1: census to 10¹³ and the Pell-near mechanism (2026-12-28)

Written as one note for an outside reader, so that no more compute is spent on this track (audit,
`docs/AUDIT_2026-12-27_tracks.md`, track 6). Status labels are as in the project rules.

## 1. Question
h(n) = n + τ(n). The orbit of 1 (OEIS A064491) is 1, 2, 4, 7, 9, 12, 18, … Since τ(n) is odd exactly
when n is a square, the orbit changes parity only at squares. OEIS A064491 asks whether it hits
infinitely many squares. This is a statement about one orbit fixed in advance, which is the gap the
strongest prior work names as open (Hyp6666 `notes/CLOSEOUT.md`, last paragraph).

## 2. Prior work (all Known)
- 2-adic trap: if n ≡ 2 (mod 4) and n ≠ 2s², then h(n) ≡ 2 (mod 4); and h(2m) = 2h(m) for odd non-square m
  (Szczupak, Zenodo 10.5281/zenodo.22757690, 2026-09; Hyp6666 `Dilations.lean`; OEIS A165494–A165496).
  Ours in Lean: `lean/E414/Highway.lean`.
- Squares on the orbit come in pairs, an even square and then an odd square (Szczupak; research.muzz.in;
  PatrickGartside/erdos-414). The census is published to 10⁹: 17 squares.

## 3. Census to 10¹³ (Observed; ours, not found elsewhere beyond 10⁹)
Two programs: orb3/orb5 to 10¹² (2026-12-21) and orbO (H-shadow odd walk) from 1 to 10¹³ (P50,
2026-12-27). They agree on every exit below 10¹²; the new part was re-walked by an orbit-free sampler
and by sympy. Q(10¹³) = 23 squares, 1 and then 11 pairs. Each pair starts at an exit 2s² (s odd) of the
2 mod 4 world, followed by the next even square k² above it:

| exit s | even square root k | gap g = k² − 2s² | k/s − √2 |
|---|---|---|---|
| 1 | 2 | 2 | 5.9·10⁻¹ |
| 5 | 8 | 14 | 1.9·10⁻¹ |
| 19 | 28 | 62 | 6.0·10⁻² |
| 121 | 172 | 302 | 7.3·10⁻³ |
| 257 | 364 | 398 | 2.1·10⁻³ |
| 1581 | 2236 | 574 | 8.1·10⁻⁵ |
| 2783 | 3936 | 1918 | 8.8·10⁻⁵ |
| 12247 | 17320 | 4382 | 1.0·10⁻⁵ |
| 30407 | 43002 | 706 | 2.7·10⁻⁷ |
| 478205 | 676284 | 4606 | 7.1·10⁻⁹ |
| 1396089 | 1974368 | 7582 | 1.4·10⁻⁹ |

The odd squares of the pairs are 9, 81, 39², 185², 369², 2253², 3943², 17323², 43005², 676289²,
1974413². Data: `data/orbit/p50/squares_orbit1_to_1e13.txt`.

## 4. Mechanism (Proved, elementary, except where marked)
```
 H = {n ≡ 2 mod 4}  ── exit only at 2s² ──►  Z = {n ≡ 0 mod 4}  ── back to H at n = p·t² (τ ≡ 2 mod 4)
   (no squares here)                        (can hit even squares)
                                               │ lands exactly on k², k² − 2s² = g small
                                               ▼
                                     O = odd numbers ── leaves only at an odd square
```
- The orbit spends almost all its time in H, where no square can occur. It can reach a square only
  in the short Z-walk after an exit 2s², and the first square it can meet is k², k the next even
  integer above s√2. So a hit needs g = k² − 2s² to be within the walk's reach: k/s must be an
  unusually good rational approximation of √2 (hence "Pell-near"). The odd square of the pair follows
  because an odd orbit leaves the odd world only at an odd square (Li, Prop 6.1).
- Of 117,648 exits below 10¹³, 11 produced squares (the table). All had g ≤ 7582.

## 5. Heuristic count (Heuristic; the three factors were each tested)
Per unit of ln s, the expected number of square hits is A(s) = (exit rate) × (reach) × (landing rate)/(8√2).
- Reach Λ(s) of a Z-walk grows like (log s)², or slightly faster (P45 PASS, ratio 1.496 ± 0.054 vs 1.368).
- Landing once k² is in reach: the generic renewal rate 2F/μ (P32, P37, P44a PASS).
- The orbit's exits are not biased in the fractional part of s√2 or in reach (P47 PASS: pass-rate ratio
  1.055 ± 0.11 against random s).
- The product A(s) creeps up and flattens: 0.985, 1.137, 1.151, 1.40, 1.44 at s ≈ 3·10⁵, 10⁶, 10⁷, 10⁸,
  2.5·10⁹ (P46, P48 PASS).

**Conjecture A.** Q(X) ≍ log X. Data: Q/ln X = 0.77 at X = 10¹³.
**Frozen prediction scored:** P49/P50: 1.175 expected pairs in (10¹², 10¹³], 1 observed (PASS).
The 10¹⁴ extension (P49a) was dropped in the audit: under the model it fails with probability 0.0014.

## 6. What a proof would need (Heuristic)
Each factor is a statement no current method proves for one fixed orbit:
1. the exits 2s² of the orbit of 1 are infinitely many with s√2 close to an even integer, at the rate
   that equidistribution of s√2 mod 1 along the orbit's exit sequence would give; and
2. a Z-walk from such an exit lands on k² with the generic rate.
(1) is an equidistribution problem along a deterministic sequence of the kind behind Collatz-type questions.
(2) asks for an exact landing on a sparse set, which is a parity-type statement (`theory/solution_blueprint.md` §2).
Lower bounds of the form "infinitely many square hits" seem out of reach. A weaker, possibly provable
target: for a positive-density set of starting points, the orbit meets infinitely many squares. This is
Li's layer 2 in density form, and Hyp6666 `logarithmic-orbits.md` has the closest tools.

## 7. What is ours, and its label
| item | label |
|---|---|
| census of squares on the orbit of 1 to 10¹³ (23 squares) | Observed (two programs + sympy) |
| every square pair comes from a Pell-near exit (gap ≤ 7582 below 10¹³) | Observed |
| reach grows like (log s)^{2+}, landing at the generic rate, no selection bias | Observed (P44–P48) |
| Q(X) ≍ log X | Conjectured; heuristic in §5 |
We did not find the census beyond 10⁹, or the Pell-near description, in the sources listed in
`docs/LITERATURE_PROTOCOL.md` (last checked 2026-12-27).

## What would change our mind
A square on the orbit of 1 coming from an exit with a large gap (g ≫ Λ(s)), or the count of pairs
running far outside Poisson(∫A d ln s) at larger X.
