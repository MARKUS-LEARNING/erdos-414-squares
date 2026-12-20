# Collapse depth in Erdős #414 is at least (log k)^{1−ε} infinitely often: consolidated proof

**Status: Proved (informal), candidate.** Date 2026-12-20. This document is self-contained. It consolidates B2_feederless_runs.md, B2_half.md, B2_one.md and R3_elementary.md, with their corrections, into one argument written for an expert reader.
- **Not expert-reviewed. Do not announce.**
- Every step carries its own status label.
- External inputs are textbook only: Siegel–Walfisz, Mertens, Chebyshev, Rankin's trick.

## 0. Statement

Let h(n) = n + τ(n), where τ is the number-of-divisors function. A **feeder** of j² is an n ≥ 1 with h(n) = j². Writing d = j² − n, this means τ(j² − d) = d. We call d the **offset**, and j² is **feederless** if it has no feeder.

**Theorem R (runs).** Fix 0 < ε < 1. For all large X, some J ∈ [X, 3X] has J², (J+1)², …, (J+m−1)² all feederless, with m = ⌊(log X)^{1−ε}⌋.

**Corollary D.** With d(k) Li's collapse depth (arXiv 2606.17926), d(k) ≥ (log k)^{1−ε} for infinitely many k. In particular limsup d(k) = ∞.
*Proof.* Theorem R plus `frontier_two_le` (Formalized, lean/E414/AnnularDynamics.lean and Collapse.lean). A feederless run of length m starting at (k+1)² gives d(k) ≥ m. ∎

**Heuristic context (Heuristic).** Observed feederless runs are geometric with ratio about 1/3 (Observed, k ≤ 10⁶; longest run 11). This suggests the longest run up to K is ≍ log K. So the exponent 1 − ε is within (log X)^{ε} of the truth.

## 1. Elementary facts

| | statement | status |
|---|---|---|
| F1 | Feeder offsets are even. | Formalized (`feeder_offset_even`) |
| F2 | If a prime p divides τ(n), then r^{p−1} \| n for some prime r. | Formalized (`prime_pow_dvd_of_dvd_card_divisors`) |
| F3 | If v_q(N) = ℓ − 1 and ℓ ∤ d, then τ(N) ≠ d. | Formalized (`card_divisors_ne_of_valuation`, `kill_one`) |
| F4 | Hensel: for q odd, q ∤ d, (d/q) = 1, e ≥ 1, there is x with v_q(y² − d) = e for all y ≡ x mod q^{e+1}. CRT assembly of such classes. | Formalized (`hensel_sq`, `avoid_data`, `GoodClass`) |
| F5 | Diagonal kill: if q^{ℓ−1} ∥ J − s, q ∤ 2(i+s) and ℓ ∤ i+s, then τ((J+i)² − (i+s)²) ≠ (i+s)². This uses (J+i)² − (i+s)² = (J−s)(J+2i+s). | Formalized (`kill_diagonal`, `kill_diagonal_block`) |
| F6 | Decoupling: if q \| r² − d′ and q \| (r+k)² − d, then q \| W = 4k²d′ − (d − d′ − k²)². W = 0 with d′ a non-square forces k = 0 and d = d′. | Formalized (`decouple`, `coincidence_classification`) |
| F7 | For q odd prime and d ≠ 0, #{x mod q^w : x² ≡ d} ≤ 2q^{⌊v_q(d)/2⌋}, for all w. | Formalized (`sqrt_count_le_val`) |
| F8 | Every n ≠ 0 has a divisor e with e⁴ ≤ n and τ(n) ≤ 64·τ(e)⁸. | Formalized (`landreau_weak`) |

## 2. Parameters

Write L = log log X. All o(1) statements are as X → ∞ with ε fixed.

| symbol | value |
|---|---|
| K₀ | 2^{32} + 3 (absolute) |
| D₁ | (log X)^{K₀} |
| y | 2K₀·log₂ log X |
| Q | exp((log X)^{ε/2}) |
| S_ns | even, y-smooth, non-square d ≤ D₁. Rankin: \|S_ns\| ≤ Ψ(D₁, y) = (log X)^{o(1)}, since y ≍ log D₁ |
| ℓ(d) | least prime ∤ d, so ℓ(d) ≤ 2 log d + 1 ≤ 2K₀L + 1 < y |
| U | even, y-smooth u ≤ √D₁ |
| Σ | {u − i : u ∈ U, 0 ≤ i < m}, with \|Σ\| ≤ m(log X)^{o(1)} |
| 𝓛 | odd primes ≤ z, z least with P := ∏𝓛 > √D₁ + m. Chebyshev: z ≤ (K₀/2 + 2)L < y |

**Kills.** Each kill π gets a fresh prime q_π ∈ [Q, 2Q]. There are two kinds:
- **non-square kill** π = (i, d), i < m, d ∈ S_ns: (d/q_π) = 1, with the class J + i ≡ x (mod q^{ℓ(d)}) from F4, exponent e = ℓ(d) − 1;
- **diagonal kill** π = (s, ℓ), s ∈ Σ, ℓ ∈ 𝓛: the class J ≡ s + q^{ℓ−1} (mod q^{ℓ}).

The number of kills is 𝒦 = m|S_ns| + |Σ||𝓛| = m(log X)^{o(1)}.

**Random primes.** Each q_π is drawn independently and uniformly from its eligible set E_π:
- non-square kills: primes in [Q, 2Q] with (d/q) = 1. By Siegel–Walfisz (modulus 4d ≤ 4(log Q)^{2K₀/ε}), |E_π| ≥ Q/(8D₁ log Q);
- diagonal kills: all primes in [Q, 2Q].

We then condition on all q_π being distinct. The collision probability is ≤ 𝒦²·8D₁ log Q/Q → 0, so conditioning at most doubles any expectation.

**Modulus.** M = ∏ q_π^{ℓ_π}. Then log M ≤ 𝒦·(2K₀L + 1 + z)·log 2Q = (log X)^{1−ε/2+o(1)} = o(log X). So M = X^{o(1)} for every choice. J₀ comes from CRT, J = J₀ + Mt with t ∈ (T, 2T], T = X/M, so J ∈ [X, 3X] for X large.

## 3. Reduction

For i < m, an offset d ≥ 2 is a feeder offset at J + i iff τ(N) = d, where N = (J+i)² − d. Feeders need d ≤ max_{n≤16X²} τ(n) = X^{o(1)}. It suffices to show

E_choice Σ_{i<m} Σ_{d} P_t(τ((J₀+i+Mt)² − d) = d) → 0.   (3.1)

Then some choice and some t give a feederless block. The offset d is even (F1), and we split into three regimes.

## 4. Regime 1: smooth d ≤ D₁ (Formalized mechanism; Proved (informal) bookkeeping)

- **Non-square d ∈ S_ns:** killed for every t by F3 and F4.
- **Square d = u², u ≤ √D₁:** u is even, since d is even, and y-smooth, so u ∈ U and s = u − i ∈ Σ. Since 0 < u < P, some ℓ ∈ 𝓛 does not divide u = i + s. Also q > 2u. So F5 kills it for every t.

Contribution: 0, for every choice.

## 5. Regime 2: d ≤ D₁ with a prime factor p > y (Proved (informal), elementary)

By F2, r^b | N for some prime r with b = p − 1 ≥ y.
- **r ∤ M.** x = J₀ + i + Mt runs over a full residue system mod r^b as t does. By F7 (and the r = 2 version, with 4), x² ≡ d (mod r^b) has ≤ 4r^{a/2} ≤ 4D₁^{1/2} roots, where a = v_r(d). Summing over r with Σ_r r^{−b} ≤ 2·2^{−y}, the density is ≤ m·D₁·8D₁^{1/2}·2^{−y} = 8m(log X)^{1.5K₀ − 2K₀} → 0. The rounding terms come only from r ≤ (16X²)^{1/y} = X^{o(1)}, and total m·D₁^{3/2}·X^{o(1)}/T → 0.
- **r = q_π a CRT prime.** ℓ_π < y ≤ b, and q > D₁ ≥ d, so q ∤ d. Within the fixed class mod q^{ℓ}, the density of q^b | N is ≤ 2q^{ℓ−b} ≤ 2Q^{−(y−z−2K₀L−1)}. Summed over ≤ 𝒦·m·D₁ (prime, pair) combinations, this → 0.

Contribution: o(1), for every choice.

## 6. Regime 3: d > D₁ (Proved (informal), elementary)

Fix (i, d) with d > D₁, and put x₀ = J₀ + i. Let G be the set of CRT primes q with q | x₀² − d. This depends only on the class. Write N = N₁N₂, where N₁ is the G-part and N₂ is coprime to M. CRT primes outside G never divide N.

**6.1 Markov and Cauchy–Schwarz.** P_t(τ(N) = d) ≤ E_t τ(N)²/d² ≤ (E τ(N₁)⁴)^{1/2}(E τ(N₂)⁴)^{1/2}/d².

**6.2 The N₂ part.** By F8, τ(N₂)⁴ ≤ 64⁴·Σ_{e | N, e⁴ ≤ N, (e,M)=1} τ(e)^{32}.
- For (e, M) = 1, #{t : e | N} ≤ ρ_d(e)(T/e + 1), with ρ_d multiplicative.
- **Main term.** ≤ ∏_{p ≤ 2√X}(1 + Σ_{ν≥1}(ν+1)^{32}ρ_d(p^ν)/p^ν).
  - For p ∤ 2d, ρ_d(p^ν) ≤ 2, so the factor is ≤ 1 + 2^{33}/p + c_p with Σ c_p < ∞.
  - For p | 2d, F7 gives a factor ≤ C(v_p(d) + 3)^{33}.
  - Mertens then gives ≤ C(log X)^{2^{33}}·d^{o(1)}.
- **Error terms.** Σ_{e≤2√X} τ(e)^{32}ρ_d(e) ≤ X^{1/2+o(1)} = o(T).
- So E τ(N₂)⁴ ≤ C(log X)^{2^{33}}·d^{o(1)}.

**6.3 The N₁ part.** For q ∈ G, put λ_q = ⌊v_q(d)/2⌋ ≤ log d/log Q.
- By F7, within the class mod q^{ℓ_q}, P(q^w | N) ≤ min(1, 2q^{λ_q+ℓ_q−w}).
- Layer cake gives (v+1)⁴ = Σ_w c(w)·1[v ≥ w]. CRT over q ∈ G then gives E τ(N₁)⁴ ≤ (1 + o(1))·Γ + X^{−1+o(1)}, with Γ = ∏_{q∈G} 2(ℓ_q + λ_q + 2)⁴.
- The boundary terms are ≤ (3 log X)^{5|G|}·d^{1/2} = X^{o(1)}, since |G| ≤ 𝒦.

**6.4 Averaging Γ over the choice.**
- G ⊆ {q_π : q_π | W_π}, where:
  - non-square kill π = (i′, d′), k = i − i′: W_π = 4k²d′ − (d − d′ − k²)² (F6);
  - diagonal kill π = (s, ℓ): W_π = (i+s)² − d, since x₀ ≡ s + i (mod q).
- **Exceptional pairs, W_π = 0.**
  - Non-square π: F6 gives d = d′ ≤ D₁, which is impossible.
  - Diagonal π: d = (i+s)² with 0 < |i+s| ≤ √D₁ + m < P. Some ℓ ∈ 𝓛 does not divide i+s, so F5 kills (i, d) for every t: contribution 0.
- **Otherwise** 0 < |W_π| ≤ d³. So q_π | W_π for at most 3 log d/log Q primes in [Q, 2Q], and P(q_π | W_π) ≤ 24D₁ log d/Q.
- Each factor of Γ is ≤ B = (log X)^{4+o(1)}. By independence (each factor depends only on its own q_π; W_π does not depend on the choice), E_choice Γ ≤ 2∏_π(1 + B·24D₁ log d/Q) ≤ 2exp(𝒦·B·24D₁ log X/Q) = 2 + o(1).
- By Jensen, E_choice Γ^{1/2} = O(1).

**6.5 Sum.** E_choice Σ_{i<m} Σ_{d>D₁} P_t(τ = d) ≤ O(m)·(log X)^{2^{32}}·Σ_{d>D₁} d^{−2+o(1)} = m·(log X)^{2^{32}−K₀+o(1)} = (log X)^{−2−ε+o(1)} → 0.

## 7. Conclusion

Regimes 1–3 give (3.1). So for X large there is a choice of primes and a t with J = J₀ + Mt ∈ [X, 3X], and J², …, (J+m−1)² are all feederless. ∎ (informal)

## 8. What an expert should check

1. **§6.3–6.4:** the CRT layer cake and the independence and conditioning step. This is the most delicate bookkeeping.
2. **§5:** the R2 root counts at r = 2 and r | d.
3. **§2:** Rankin's bound Ψ(D₁, y) = (log X)^{o(1)} for y = c·log D₁, and the Siegel–Walfisz range.
4. That `frontier_two_le` matches Li's definition of d(k) (Lean statement in AnnularDynamics.lean / Collapse.lean).

## 9. History and credit

- The three-regime strategy and kill lemma come from reviews Jordan relayed (2026-12-20).
- Diagonal kills: B2_half.md. Averaging over prime choices: B2_one.md.
- Removal of Henriot and Shiu: R3_elementary.md. The Landreau-type lemma is classical (Landreau 1989; sharp form Lay 2018); our weak form is proved in Lean.
- Corrections are logged in corrections/ and B2_ledger.md §3, §6–8.

## 10. Novelty

We did not find Corollary D (unbounded, or (log k)^{1−ε}, collapse depth) in:
- Li 2606.17926 (the parts we could reach; §8 was unreachable);
- Mian–Siddique 2609.22298;
- the erdosproblemaday report on #414.

Our coverage of the literature is incomplete.

## 11. Addendum (2026-12-20): the counting steps are now Formalized

`lean/E414/Counting.lean`, all with standard axioms only:

| | statement | used in |
|---|---|---|
| F9 | `count_interval_le_gen`: for any E > 0 and M, #{t ∈ [a, a+n) : E ∣ (x₀+Mt)² − d} ≤ ρ_d(E)·(n/(E/gcd(E, M)) + 1). `count_interval_le` is the case gcd(E, M) = 1. | §5 (r ∤ M and r = q), §6.2 (e coprime to M), §6.3 (E = ∏ q^{w_q}) |
| F10 | `rho_mul_le`: ρ_d(ab) ≤ ρ_d(a)·ρ_d(b) for coprime a, b (CRT injection). | the Euler-product step of §6.2, and the multi-prime case of §6.3 |
| F11 | `count_prime_pow_le`: for an odd prime q and d ≠ 0, the count with E = q^w is ≤ 2q^{⌊v_q(d)/2⌋}·(n/(q^w/gcd(q^w, M)) + 1). | §6.3, single prime |

**What is still informal** in §5–6:
- the summations: the Euler product with Mertens, the layer-cake algebra, and the sizes of the boundary terms;
- the probabilistic averaging over prime choices (§6.4);
- Rankin and Siegel–Walfisz (§2).

The step-by-step counting that §8 item 1 asked about is now Lean-checked. The averaging is the remaining delicate step.

## 12. Addendum (2026-12-20): the averaging step is Formalized, in a simpler form

**Simplification (Proved (informal)).** Instead of drawing primes and then conditioning on distinctness, give the kills **pairwise disjoint** eligible sets up front.
- Process the kills one at a time. Give kill π a set E_π of R := Q/(16D₁·log Q·𝒦) of its eligible primes not yet used.
- The kills before π use at most 𝒦R = Q/(16D₁ log Q) primes. That is at most half of any eligible set (§2, Siegel–Walfisz), so this always succeeds.
- Every choice now uses distinct primes, so no conditioning is needed.
- Cost: R is smaller by the factor 16𝒦 = (log X)^{1−ε+o(1)}, which is negligible next to Q.

**Lean** (`lean/E414/Averaging.lean`, standard axioms only):

| | statement |
|---|---|
| F12 | `pow_card_le_of_primes_dvd`: if P is a set of primes ≥ Q dividing W ≠ 0, then Q^{\|P\|} ≤ W. So at most k eligible primes divide any W < Q^k. |
| F13 | `sum_choices_prod`: over all choices σ ∈ ∏ E_π, Σ_σ ∏_π(1 + B·[σ_π ∣ W_π]) = ∏_π(\|E_π\| + B·#{q ∈ E_π : q ∣ W_π}). This is the exact independence identity. |
| F14 | `exists_good_choice_sum`: for any finite family of targets with weights w ≥ 0, multipliers B ≥ 0 and nonzero W_{τ,π} < Q^k, some single choice σ has Σ_τ w_τ ∏_π(1 + B_τ[σ_π ∣ W_{τ,π}]) ≤ Σ_τ w_τ ∏_π(1 + B_τ·k/\|E_π\|). |

**How §6.4 uses F14.**
- Targets are pairs (i, d) with d > D₁ that are not exceptional, with w_τ = (log X)^{2^{32}}·d^{−2+o(1)}.
- Γ_{i,d}^{1/2} ≤ Γ_{i,d} ≤ ∏_π (1 + B·[q_π ∣ W_π]).
- k = ⌈log(max|W|)/log Q⌉ ≤ (log X)^{1−ε/2}.
- Then ∏_π(1 + Bk/R) ≤ exp(𝒦Bk/R) = 1 + o(1).

**Still informal:**
- the analytic summations (Mertens Euler product, layer cake, boundary sizes);
- Rankin and Siegel–Walfisz;
- the bookkeeping that ties F1–F14 into the final count. In particular, the truncation of the sum over d needs a finite target set: d ≤ X^{o(1)} by I10, so it is finite.

## 13. Addendum (2026-12-20): Mertens is not needed

§6.2 used Mertens' estimate for ∏_{p≤x}(1 + 2^{33}/p + …). Harmonic sums suffice instead.

**Step 1 (Known, classical; prime-power case Formalized as `pow_succ_le_choose`, lean/E414/DivisorPower.lean).** τ(n)^r ≤ τ_{2^r}(n), where τ_k(n) counts ordered k-tuples with product n.
- Both sides are multiplicative, so it suffices to check prime powers: (ν+1)^r ≤ C(ν + k − 1, ν) with k = 2^r.
- Write both sides as products over j = 1..ν:
  - (ν+1)^r = ∏_j (1 + 1/j)^r;
  - C(ν+k−1, ν) = ∏_j (1 + (k−1)/j).
- They compare factor by factor: (1 + 1/j)^r = Σ_i C(r,i) j^{−i} ≤ 1 + (1/j)·Σ_{i≥1} C(r,i) = 1 + (2^r − 1)/j, using j^{−i} ≤ j^{−1} for i ≥ 1.

**Step 2.** Split e = e₁e₂, where e₁ is the (2d)-part.
- For p ∤ 2d, ρ_d(p^ν) ≤ 2 ≤ ν + 1. So τ(e₂)^{32}ρ_d(e₂) ≤ τ(e₂)^{33} ≤ τ_{2^{33}}(e₂).
- **Elementary bound.** For any k, Σ_{e≤x} τ_k(e)/e ≤ (Σ_{n≤x} 1/n)^k ≤ (1 + log x)^k. Expanding the product counts every k-tuple of numbers ≤ x, which includes all tuples with product ≤ x.
- The e₁-part gives ∏_{p|2d} C(v_p(d)+3)^{33} = d^{o(1)}, as before.

**Result.** E τ(N₂)⁴ ≤ C·(1 + log 2√X)^{2^{33}}·d^{o(1)}: the same bound as before, with Mertens and Chebyshev replaced by the harmonic sum.

**Remaining textbook inputs:**
- Siegel–Walfisz, for the supply of primes with (d/q) = 1;
- Rankin's trick (elementary);
- Chebyshev, only for z ≍ L in §2 (θ(z) ≥ z/2 for z ≥ 7, ledger L6).

## 14. Addendum (2026-12-20): Siegel–Walfisz is not needed

§2 used Siegel–Walfisz only to supply many primes q ≥ Q with (d′/q) = 1, plus plain primes for the diagonal kills. A Chebyshev-style counting argument gives enough of them, in the wider range (Q, Q⁴].

**Lemma P (Proved (informal), elementary).** Let a ≥ 2 be a non-square with a ≤ (log Q)^{C}. For Q large (depending on C), at least Q/9 primes p ∈ (Q, Q⁴] satisfy (a/p) = 1.

*Proof.*
- **Setup.** Let N = Q² and S = Σ_{√(2a) < n ≤ N} log(n² − a). Since n² − a ≥ n²/2 in this range, S ≥ 2N log N − O(N) = 4N log Q − O(N) by Stirling.
- **Expand by prime powers.** log m = Σ_{p^ν | m} log p, so S = Σ_{p^ν} log p · #{n ≤ N : p^ν | n² − a}, where p^ν ≤ N².
- **Primes p ≤ Q, p ∤ 2a.** The count is ≤ 2(N/p^ν + 1). The total is ≤ 2N Σ_{p≤Q} log p/(p−1) + O(π(Q)·log N) ≤ 2N log Q + O(N). This uses Mertens' *first* theorem, Σ_{p≤x} log p/p = log x + O(1), which is elementary: it comes from log ⌊x⌋! = Σ Λ(d)⌊x/d⌋.
- **Primes p | 2a.** By F7 (and the p = 2 variant), Σ_ν ρ(p^ν)/p^ν ≤ C_0(v_p(a) + 1)·p^{−1/2}, and ρ(p^ν) ≤ 4√a. So the total is ≤ N·O(Σ_{p|2a} log p·(v_p(a) + 1)/√p) + O(√a·(log N)²·ω(2a)) = o(N log Q), because a ≤ (log Q)^C.
- **Primes p > Q with ν ≥ 2.** Here p ∤ 2a, so ρ ≤ 2. The total is ≤ 4N Σ_{p>Q} log p/p² + 2Σ_{ν≥2} θ(N^{2/ν}) = O(N), by Chebyshev's θ(x) ≤ x log 4.
- **What is left.** Σ_{Q<p≤N²} log p·#{n ≤ N : p | n² − a} ≥ 2N log Q − o(N log Q).
- **Each such p is split, and each contributes little.** Every such p satisfies p ∤ 2a and p | n² − a, so (a/p) = 1. Each contributes ≤ log(N²)·2(N/p + 1) ≤ 16N log Q/Q. Hence there are ≥ Q/9 of them, for Q large. ∎

**Plugging it in (Proved (informal)).**
- **Prime supply.** Use primes in (Q, Q⁴] instead of [Q, 2Q]:
  - for a non-square kill with offset d′, use the split primes of a = d′, which is ≤ D₁ = (log Q)^{2K₀/ε};
  - for diagonal kills, use the split primes of a = 2 (any prime would do).
- **Disjoint sets (§12).** Each kill gets R = Q/(18𝒦) primes, so 𝒦R ≤ Q/18 is at most half of each supply.
- **Averaging.** The bound becomes ∏(1 + B·k/R) ≤ exp(18𝒦²Bk/Q) = 1 + o(1).
- **Every other use of the prime range is unchanged.** Each needs only q ≥ Q and log q ≤ 4 log Q:
  - log M ≤ 𝒦·(2K₀L + 1 + z)·4 log Q = o(log X);
  - R2 at r = q: q > D₁ and ℓ < y;
  - kill hypotheses: q > 2(√D₁ + m);
  - F12/F14: q ≥ Q.

**Sanity check (Observed).** Q ∈ {50, 100, 200} and a ∈ {2, 3, 6, 10, 30}. The counts of such primes were 1680–29211, against bounds 5.6–22.2, and every prime found has Jacobi symbol 1. Log: data/regime3/lay_checks.txt (d).

**Consequence.** The proof of Theorem R / Corollary D now uses only elementary inputs:
- Chebyshev's bounds and Mertens' first theorem (both from log n!);
- Rankin's trick;
- Stirling for log N!;
- Lean-checked lemmas F1–F14 and `pow_succ_le_choose`.

No L-functions and no sieve theorems are used. The status is still Proved (informal), and the proof is not expert-reviewed.
