# Long runs of feederless squares and unbounded collapse depth for Erdős #414: an elementary proof (v2)

**Status: Proved (informal), candidate.** Date 2026-12-20.

> **Pointers (added later the same day):** §6.3 has a correction (corrections/2026-12-20_v2-layer-cake.md): K₀ = 2^{33}. A stronger result, (log k)^{1−o(1)}, is in theory/D_near_log.md.

- This is one self-contained document. It supersedes D_full_proof.md §0–14 by folding the addenda into the main text.
- Inputs are elementary only. Lean-checked lemmas are marked **[L]** and named.
- **Not expert-reviewed. Do not announce.**

---

## 0. Problem, notation, result

Let τ(n) be the number of divisors of n and h(n) = n + τ(n). Erdős Problem #414 asks whether all h-orbits eventually merge. Li (arXiv 2606.17926) studies the **collapse depth** d(k).

A **feeder** of the square j² is an n ≥ 1 with h(n) = j². Writing d = j² − n (the **offset**), this means

τ(j² − d) = d.

A square is **feederless** if it has no feeder.

**Theorem R.** Fix 0 < ε < 1. For every sufficiently large X there is J ∈ [X, 3X] such that J², (J+1)², …, (J+m−1)² are all feederless, where m = ⌊(log X)^{1−ε}⌋.

**Corollary D.** d(k) ≥ (log k)^{1−ε} for infinitely many k. In particular limsup d(k) = ∞.
*Proof.* A feederless run of length m starting at (k+1)² forces d(k) ≥ m. This is `frontier_two_le` **[L]** (lean/E414/Collapse.lean, AnnularDynamics.lean), which also checks the match with Li's definition. ∎

**Context (Heuristic, Observed).** Observed feederless runs are roughly geometric with ratio ≈ 1/3 (Observed, k ≤ 10⁶; longest run 11). That suggests the longest run up to K is ≍ log K. So the exponent 1 − ε is within (log X)^{ε} of the truth.

## 1. The toolbox

### 1.1 Arithmetic facts

| | statement | status |
|---|---|---|
| F1 | Feeder offsets are even. | [L] `feeder_offset_even` |
| F2 | If a prime p divides τ(n), then r^{p−1} \| n for some prime r. | [L] `prime_pow_dvd_of_dvd_card_divisors` |
| F3 | If v_q(N) = ℓ − 1 with ℓ prime and ℓ ∤ d, then τ(N) ≠ d. | [L] `card_divisors_ne_of_valuation` |
| F4 | Hensel plus CRT: for q odd, q ∤ a, (a/q) = 1, e ≥ 1, there is a class mod q^{e+1} on which v_q(y² − a) = e; such classes for distinct primes combine by CRT. | [L] `hensel_sq`, `avoid_data`, `GoodClass` |
| F5 | Diagonal kill: if q^{ℓ−1} ∥ J − s, q ∤ 2(i+s), and ℓ ∤ i+s, then τ((J+i)² − (i+s)²) ≠ (i+s)². This uses (J+i)² − (i+s)² = (J−s)(J+2i+s). | [L] `kill_diagonal_block` |
| F6 | Decoupling: if q \| r² − d′ and q \| (r+k)² − d, then q \| 4k²d′ − (d − d′ − k²)². That quantity is 0 with d′ a non-square only if k = 0 and d = d′. | [L] `coincidence_classification` |
| F7 | For q an odd prime and d ≠ 0: #{x mod q^w : x² ≡ d} ≤ 2q^{⌊v_q(d)/2⌋}. | [L] `sqrt_count_le_val` |
| F8 | Every n ≥ 1 has a divisor e with e⁴ ≤ n and τ(n) ≤ 64·τ(e)⁸ (Landreau-type). | [L] `landreau_weak` |
| F9 | #{t ∈ [a, a+n) : E \| (x₀+Mt)² − d} ≤ ρ_d(E)·(n/(E/gcd(E, M)) + 1), where ρ_d(E) = #{y mod E : y² ≡ d}. | [L] `count_interval_le_gen` |
| F10 | ρ_d(ab) ≤ ρ_d(a)ρ_d(b) for coprime a, b. | [L] `rho_mul_le` |
| F11 | (ν+1)^r ≤ C(ν + 2^r − 1, ν). Hence τ(n)^r ≤ τ_{2^r}(n), where τ_k counts ordered k-factorizations. | [L] `pow_succ_le_choose` (multiplicativity is routine) |
| F12 | If P is a set of primes ≥ Q dividing W ≠ 0, then Q^{\|P\|} ≤ W. | [L] `pow_card_le_of_primes_dvd` |
| F13 | Averaging over independent choices from finite sets E_π gives one choice that is good for every weighted target at once. | [L] `exists_good_choice_sum` |

### 1.2 Elementary analytic facts (textbook; proofs from log n! = Σ_d Λ(d)⌊n/d⌋)

- **Chebyshev:** θ(x) ≤ x log 4, and θ(z) ≥ z/2 for z ≥ 7.
- **Mertens' first theorem:** Σ_{p≤x} log p/p = log x + O(1).
- **Stirling:** log N! = N log N − N + O(log N).
- **Rankin's trick:** Ψ(x, y) ≤ x^{σ}∏_{p≤y}(1 − p^{−σ})^{−1}. With y = c·log x and σ = 1/log log x, this gives Ψ(x, y) ≤ x^{o(1)}.
- **Harmonic sum:** Σ_{e≤x} τ_k(e)/e ≤ (Σ_{n≤x} 1/n)^k ≤ (1 + log x)^k. Expanding the product counts every k-tuple with entries ≤ x.

### 1.3 Lemma P: an elementary supply of split primes

**Lemma P.** Let a ≥ 2 be a non-square with a ≤ (log Q)^{C}. For Q ≥ Q₀(C), at least Q/9 primes p ∈ (Q, Q⁴] satisfy (a/p) = 1.

*Proof.*
- **Setup.** Let N = Q². Then S := Σ_{√(2a)<n≤N} log(n² − a) ≥ 4N log Q − O(N), by Stirling and n² − a ≥ n²/2.
- **Expand by prime powers.** Expanding log m = Σ_{p^ν|m} log p and counting n with F9 (M = 1):
  - **p ≤ Q, p ∤ 2a:** ρ ≤ 2, so the total is ≤ 2N Σ_{p≤Q} log p/(p−1) + O(π(Q) log N) = 2N log Q + O(N), by Mertens.
  - **p | 2a:** F7 gives Σ_ν ρ(p^ν)/p^ν ≤ C₁/p. So the total is O(N log log a) + (log N)^{O(1)}·√a = o(N log Q).
  - **p > Q, ν ≥ 2:** the total is ≤ 4N Σ_{p>Q} log p/p² + 2Σ_{ν≥2} θ(N^{2/ν}) = O(N).
- **What is left.** The primes p ∈ (Q, N²] with ν = 1 carry ≥ 2N log Q − o(N log Q).
- **Each such p is split and contributes little.** Each such p has p ∤ 2a and p | n² − a, so (a/p) = 1. Each contributes ≤ log(N²)·2(N/p + 1) ≤ 16N log Q/Q. So there are ≥ Q/9 of them. ∎

**Observed sanity check:** for Q ≤ 200 and a ∈ {2, 3, 6, 10, 30} there are thousands of such primes, against bounds of 5.6–22.2 (data/regime3/lay_checks.txt (d)).

## 2. Parameters

L = log log X. All o(1) statements are as X → ∞ with ε fixed.

| symbol | value | why |
|---|---|---|
| K₀ | 2^{32} + 3 | §6 loses (log X)^{2^{32}} |
| D₁ | (log X)^{K₀} | offsets up to D₁ are killed or counted directly |
| y | 2K₀·log₂ log X | smoothness cut-off; 2^{−y} = (log X)^{−2K₀} |
| Q | exp((log X)^{ε/2}) | prime size; beats every power of log X |
| S_ns | even, y-smooth, non-square d ≤ D₁ | \|S_ns\| ≤ Ψ(D₁, y) = (log X)^{o(1)} (Rankin, y ≍ log D₁) |
| ℓ(d) | least prime not dividing d | ℓ(d) ≤ 2 log d + 1 ≤ 2K₀L + 1 < y |
| U, Σ | U = even, y-smooth u ≤ √D₁; Σ = {u − i : u ∈ U, 0 ≤ i < m} | \|Σ\| ≤ m(log X)^{o(1)} |
| 𝓛, P | odd primes ≤ z, with z least such that P = ∏𝓛 > √D₁ + m | z ≤ (K₀/2 + 2)L < y (Chebyshev) |

**Kills.** Each kill π gets one prime q_π:
- **non-square kill** π = (i, d) with i < m, d ∈ S_ns: (d/q_π) = 1. The class is the F4 class for J + i, with v_q((J+i)² − d) = ℓ(d) − 1;
- **diagonal kill** π = (s, ℓ) with s ∈ Σ, ℓ ∈ 𝓛: the class J ≡ s + q^{ℓ−1} (mod q^{ℓ}).

The number of kills is 𝒦 ≤ m|S_ns| + |Σ||𝓛| = m(log X)^{o(1)}.

**Prime sets.** Process the kills in order. Give kill π a set E_π of R = ⌈Q/(18𝒦)⌉ primes from (Q, Q⁴], disjoint from earlier sets:
- the split primes of a = d (non-square kills);
- the split primes of a = 2 (diagonal kills; any prime would do).

Lemma P supplies ≥ Q/9 primes for each a, since a ≤ D₁ = (log Q)^{2K₀/ε}. At most 𝒦R ≤ Q/18 are ever used, so the sets exist. A choice σ picks q_π ∈ E_π for each π, and all chosen primes are automatically distinct.

**Modulus.** M = ∏_π q_π^{ℓ_π}, with ℓ_π ≤ max(2K₀L + 1, z). So log M ≤ 𝒦·(2K₀L + 1 + z)·4 log Q = (log X)^{1−ε/2+o(1)} = o(log X), i.e. M = X^{o(1)} for every choice.

**Candidates.** J₀ by CRT; J = J₀ + Mt, t ∈ (T, 2T], T = X/M. Then J ∈ [X, 3X].

## 3. Reduction

An offset at J + i is any d ≥ 2 with τ((J+i)² − d) = d. Since τ(n) ≤ X^{o(1)} for n ≤ 16X², only d ≤ X^{o(1)} occur. By F1 we only need even d. Write N = N_{i,d}(t) = (J₀ + i + Mt)² − d. It suffices to find a choice σ with

Σ_{i<m} Σ_{d even} P_t(τ(N_{i,d}) = d) < 1,   (3.1)

where P_t is uniform on t ∈ (T, 2T]. The left side is the expected number of feeders in the block, so (3.1) gives some t with none. We split into three regimes and show that the left side is o(1).

## 4. Regime 1: y-smooth d ≤ D₁ (contribution 0, every choice)

- **d non-square, d ∈ S_ns:** the kill (i, d) makes v_q(N) = ℓ(d) − 1 with ℓ(d) ∤ d. F3 gives τ(N) ≠ d for every t.
- **d = u² square:** u is even and y-smooth, and u ≤ √D₁, so u ∈ U and s = u − i ∈ Σ. Since 0 < u < P, some ℓ ∈ 𝓛 does not divide u = i + s. Also q > 2u. F5 gives τ(N) ≠ d for every t.

## 5. Regime 2: d ≤ D₁ with a prime factor p > y (contribution o(1), every choice)

By F2, r^b | N for some prime r with b = p − 1 ≥ y.
- **r ∤ M.** F9 with E = r^b (coprime to M) and F7 (r odd), or the r = 2 analogue with 4, give a density ≤ 4r^{v_r(d)/2}/r^b + 1/T ≤ 4D₁^{1/2}r^{−b} + 1/T. Summing over r ≤ (16X²)^{1/b}, over d ≤ D₁ and i < m gives ≤ m·D₁·8D₁^{1/2}·2^{−y} + m·D₁·X^{o(1)}/T = 8m(log X)^{−K₀/2} + o(1) → 0.
- **r = q a CRT prime.** ℓ_q < y ≤ b, and q ∤ d because q > Q > D₁. F9 with E = q^b and gcd(q^b, M) = q^{ℓ_q}, plus F7, gives density ≤ 2q^{ℓ_q−b} + 1/T. Summed over ≤ 𝒦mD₁ combinations, this is ≤ 2𝒦mD₁Q^{−(y−2K₀L−1−z)} + o(1) → 0.

## 6. Regime 3: d > D₁ (contribution o(1), for a good choice)

Fix i < m and an even d > D₁, and put x₀ = J₀ + i. Let G be the set of chosen primes q with q | x₀² − d; this depends only on the class. Write N = N₁N₂, where N₁ is the G-part and N₂ is coprime to M. Chosen primes outside G never divide N.

**6.1 Markov and Cauchy–Schwarz.**
P_t(τ(N) = d) ≤ E_t τ(N)²/d² ≤ (E_t τ(N₁)⁴)^{1/2}·(E_t τ(N₂)⁴)^{1/2}/d².

**6.2 The part coprime to M.**
- By F8, τ(N₂)⁴ ≤ 64⁴·max_{e|N₂, e⁴≤N₂} τ(e)^{32} ≤ 64⁴·Σ_{e|N, e≤2√X, (e,M)=1} τ(e)^{32}.
- By F9 with gcd(e, M) = 1, E_t τ(N₂)⁴ ≤ 64⁴·Σ_{e≤2√X} τ(e)^{32}ρ_d(e)(1/e + 1/T).
- **Error part:** ≤ X^{1/2+o(1)}/T = o(1).
- **Main part.** Split e = e₁e₂ with e₁ the (2d)-part.
  - For p ∤ 2d, ρ_d(p^ν) ≤ 2 ≤ ν + 1 (F7, F10). So τ(e₂)^{32}ρ_d(e₂) ≤ τ(e₂)^{33} ≤ τ_{2^{33}}(e₂) (F11), and the harmonic sum gives ≤ (1 + log 2√X)^{2^{33}}.
  - The e₁-sum is ∏_{p|2d} Σ_ν (ν+1)^{32}ρ_d(p^ν)/p^ν ≤ ∏_{p|2d} C(v_p(d) + 3)^{33} = d^{o(1)}.
- So E_t τ(N₂)⁴ ≤ C(log X)^{2^{33}}·d^{o(1)}.

**6.3 The CRT-prime part.**
- For q ∈ G, put λ_q = ⌊v_q(d)/2⌋ ≤ log d/log Q.
- **One prime.** F9 with E = q^w and gcd(q^w, M) = q^{min(w, ℓ_q)}, plus F7, gives P_t(q^w | N) ≤ min(1, 2q^{λ_q+ℓ_q−w}) + 1/T.
- **All of G.** The same holds for products over G (F9 with E = ∏ q^{w_q}, and F10).
- **Layer cake.** Expanding (v+1)⁴ = Σ_{w≥0} ((w+1)⁴ − w⁴)·1[v ≥ w] gives E_t τ(N₁)⁴ ≤ (1 + o(1))·Γ + X^{o(1)}/T, with Γ = Γ_{i,d}(σ) = ∏_{q∈G} 2(ℓ_q + λ_q + 2)⁴.
- **Boundary terms.** At most (3 log X)^{5|G|}·d^{1/2} = X^{o(1)}, since |G| ≤ 𝒦.

**6.4 Choosing the primes.**
- **Which primes can be in G.** q_π ∈ G forces q_π | W_π(i, d), where:
  - non-square kill π = (i′, d′), k = i − i′: W_π = 4k²d′ − (d − d′ − k²)² (F6);
  - diagonal kill π = (s, ℓ): W_π = (i+s)² − d, since x₀ ≡ s + i (mod q).
- **Exceptional pairs, W_π = 0.**
  - Non-square π: F6 forces d = d′ ≤ D₁, which is impossible.
  - Diagonal π: d = (i+s)² with 0 < |i+s| ≤ √D₁ + m < P. So some ℓ ∈ 𝓛 does not divide i + s, and F5 kills (i, d) for every t. Contribution 0.
- **Non-exceptional pairs.** 0 < |W_π| ≤ d³ ≤ Q^{k} with k = ⌈3 log(max d)/log Q⌉ ≤ (log X)^{1−ε/2}. Since Γ^{1/2} ≤ Γ ≤ ∏_π(1 + B·[q_π | W_π]) with B = (log X)^{4+o(1)}, F12 and F13 (weights w_{i,d} = d^{−2+o(1)}) give a choice σ with Σ_{i,d} w_{i,d}Γ_{i,d}(σ) ≤ Σ_{i,d} w_{i,d}·exp(𝒦Bk/R) = (1 + o(1))·Σ_{i,d} w_{i,d}.
- **Summing for this σ.**
  Σ_{i<m} Σ_{d>D₁} P_t(τ(N) = d) ≤ C·(log X)^{2^{32}}·Σ_{i,d} d^{−2+o(1)}·Γ_{i,d} + o(1) ≤ C·m·(log X)^{2^{32}}·D₁^{−1+o(1)} + o(1) = (log X)^{−2−ε+o(1)} + o(1) → 0.

## 7. Conclusion

For X large, take the choice σ from §6.4. Regimes 1–3 make the left side of (3.1) o(1) < 1 for that σ. So some t gives J = J₀ + Mt ∈ [X, 3X] with J², …, (J+m−1)² all feederless. ∎ (informal)

## 8. For the expert reader: where to look hardest

1. **§6.3–6.4:** the layer-cake algebra, and how F13's single choice interacts with the 1/T and X^{o(1)} error terms. All the per-modulus counts and the averaging identity are Lean-checked. The summation is not.
2. **§5:** the root counts at r = 2 and r | d, and the r-range (16X²)^{1/b}.
3. **Lemma P:** the bookkeeping, especially primes p | 2a.
4. **§2:** Rankin's bound for y = c·log D₁ at these sizes.

## 9. Provenance and credit

- The three-regime strategy and the kill lemma came from reviews Jordan relayed (2026-12-20).
- Development history (each step audited, with corrections logged): B2_feederless_runs.md → B2_half.md (diagonal kills) → B2_one.md (averaging) → R3_elementary.md (Landreau in place of Henriot/Shiu) → D_full_proof.md §11–14 (Lean counting and averaging, no Mertens, no Siegel–Walfisz).
- Corrections: corrections/ and B2_ledger.md.

## 10. Novelty

We did not find Corollary D in:
- Li 2606.17926 (the parts we could reach; §8 was unreachable);
- Mian–Siddique 2609.22298;
- the erdosproblemaday report on #414.

Coverage is incomplete. Outside review is required before any public claim.
