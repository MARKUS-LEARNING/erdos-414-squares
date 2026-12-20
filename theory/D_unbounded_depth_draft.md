# Unbounded collapse depth for h(n) = n + τ(n): draft for expert review

**Internal draft, 2026-12-20. Not for public posting.**
Status of the main theorem: Proved (informal). Its elementary core is Formalized in Lean 4 + Mathlib.
Erdős Problem #414 itself is **not** addressed. This note concerns one statistic of Li's annular framework.

## 1. Setting

h(n) = n + τ(n), where τ is the number of divisors.
- A *feeder* of the square j² is an n ≥ 1 with h(n) = j².
- Write d = j² − n = τ(n) for the *offset* of the feeder.

Li (arXiv 2606.17926) defines, for k ≥ 2:
- E_k = {τ(k²−j) − j : 1 ≤ j ≤ 2k−1, τ(k²−j) ≥ j},
- the transfer maps A_k,
- the frontiers W_{k,0} = E_k and W_{k,s+1} = A_{k+s}(W_{k,s}),
- the collapse depth d(k) = min{s : |W_{k,s}| = 1}.

Mian–Siddique (arXiv 2609.22298) measured d(k) for k ≤ 5000 (mean 10.7). Our own data to k ≤ 10⁵ fit d(k) ≈ 1.47 ln k on average (Observed).

**Theorem D.** limsup_{k→∞} d(k) = ∞.

D follows from:

**Theorem B2.** For every m ≥ 1 there are arbitrarily large J such that none of J², (J+1)², …, (J+m−1)² has a feeder.

The implication B2 ⇒ D is Formalized: `frontier_two_le` together with `limsup_depth_of_tail`. If no square in the block has a feeder, the frontier keeps at least two points for m steps.

## 2. Proof of B2: structure

Fix m, let X be large, and set L = log log X. Split the offsets d of possible feeders of (J+i)², i < m, into three regimes. The parameters are in §4.

| regime | offsets | mechanism | status |
|---|---|---|---|
| R1 | even, y-smooth, d ≤ D₁ = (log X)^{12} | CRT class with q^{ℓ−1} ∥ (J+i)² − d, ℓ = least prime ∤ d, so ℓ ∤ τ, contradiction | **Formalized** (`avoid_data`, `kill_one`, `GoodClass`) |
| R2 | d ≤ D₁ with a prime factor p > y | p \| τ(n) ⇒ r^{p−1} \| n (**Formalized**); count t with a huge prime power dividing f | Proved (informal), elementary |
| R3 | d > D₁ | Markov: P(τ(f) = d) ≤ E τ(f)²/d²; E τ(f)² via Henriot (non-square d) or Shiu (square d) | Proved (informal), **analytic** |

Odd offsets never occur: feeder offsets are even (`feeder_offset_even`, Formalized).

The candidates are J = J₀ + Mt, t ∈ (T, 2T], where J₀ mod M is the CRT class from R1. The claim is that the expected number of feeders per block, over t, tends to 0. So some t gives a feederless block.

## 3. The delicate points, and how each is handled

1. **Shared CRT primes (content).** A CRT prime q for the pair (i', d') may divide f_{i,d} for another pair.
   - `coincidence_classification` (Formalized) shows that under I2 this happens only for the same pair, or for an exceptional square pair d' = u², d = (u+k)².
   - Content is then bounded: g = 1 off the exceptions; at the exceptions, v_q is fixed. For d ≥ Q^{1/3}, τ(M²) ≤ d^{1/4} (I8).
2. **Henriot uniformity (R3, non-square d).** We use Henriot's erratum (Proc. Camb. Phil. Soc. 2014), New Theorem 5:
   - The constants depend only on g, α, δ, A, B, valid for x ≥ c₀‖Q‖^δ.
   - For irreducible Q (r = 1), the corrected normalisation satisfies ρ̆(a) = κ(a)ρ(a) exactly.
   - The local factors at p | 2d are bounded by 115 each, using ρ(p^ν) ≤ 2p^{⌊ν/2⌋} (ledger §5; **Formalized**, `sqrt_count_le`).
   - Result: E τ(f/g)² ≤ (log X)^{6+o(1)}·d^{o(1)}.
3. **Shiu uniformity (R3, square d = u²).** f = L₁L₂, and τ(f)² ≤ (τ(L₁)⁴ + τ(L₂)⁴)/2.
   - Shiu's bound is uniform in the modulus k < y^{1−α} and the residue.
   - That gives E τ(L/g)⁴ ≪ (k/φ(k))(log X)^{15}.
4. **R2 at CRT primes.** For r = q we need b = p − 1 ≥ y > ℓ (I3), so the congruence q^b | f is never forced by the class.

## 4. Parameters (ledger §2)

- A = 12 and D₁ = (log X)^{12}.
- y = 48·log₂ log X.
- Q = exp((log X)^{1/2}).
- q_{i,d} ∈ [Q, 2Q] are distinct primes with (d/q) = 1, from Siegel–Walfisz with modulus 4d ≤ (log Q)^{24}.
- ℓ(d) ≤ 25L.
- M = ∏ q^{ℓ(d)} = exp((log X)^{1/2+o(1)}), and T = X/M.

Inequalities I1–I10 are in theory/B2_feederless_runs.md §3; corrected constants are in ledger §2.

## 5. What we ask an expert to check

**Update 2026-12-20 (later):** the consolidated, self-contained version is theory/D_full_proof.md.

**Update 2026-12-20:** items 1 and 2 are no longer needed. theory/R3_elementary.md replaces Henriot and Shiu with Lay's elementary pointwise divisor inequality plus `sqrt_count_le_val` (Formalized), taking D₁ = (log X)^{2^{28}+3}. The remaining expert item is a check of the whole argument: R2, the content averaging, and R3_elementary §3–5.

1. Henriot erratum, New Theorem 5, applied to Q = f/g with ‖Q‖ = X^{o(1)}, with the r = 1 normalisation. (Our reading of displays (0·1) and (0·2) comes from a partly garbled extraction.)
2. Shiu's Theorem 1 with modulus M/g_± = X^{o(1)}, applied to τ⁴. (Checked only against a 2025 restatement.)
3. The R2 counting and the content argument, as audited in ledger §6 (B2 §5, §6(a)–(b)).

## 6. Evidence and falsification record

- **Observed.**
  - Feeder offsets: 99.77% are 5-smooth (38,964 offsets).
  - Feederless run lengths are geometric with ratio about 1/3, maximum 10, for k ≤ 10⁵.
  - Pre-registered tests P8–P17 passed.
- **Failed and inconclusive tests (reported).**
  - **P18 failed (14 of 15).** At accessible sizes, local-factor effects on E τ² are damped (κ ≈ 0.85), in the safe direction.
  - **P19 inconclusive.**

## 7. Novelty

We did not find Theorem D stated or proved in:
- Li 2606.17926 (the parts we could reach);
- Mian–Siddique 2609.22298;
- erdosproblemaday.com/report/414.

Coverage is incomplete: Li §8 was unreachable, and one GitHub issue was unread.

## 8. Remark: quantitative version (candidate)

**Update 2026-12-20:** superseded by theory/B2_one.md: runs of (log X)^{1−ε}, so d(k) ≥ (log k)^{1−ε} infinitely often, using diagonal kills plus averaging over the CRT-prime choice. Before that, it was superseded by theory/B2_half.md. Diagonal kills give runs of (log X)^{1/2−ε}, hence d(k) ≥ (log k)^{1/2−ε} infinitely often, under the same analytic inputs. The 1/3 version below is kept for the record.


theory/B2_quantitative.md proposes runs of length (log X)^{1/3−ε}, for 0 < ε < 1/3. That would give d(k) ≥ (log k)^{1/3−ε} infinitely often. It depends on the same analytic inputs plus `kill_shifted_square` (Formalized).
