# Regime 3 without Henriot and Shiu: an elementary second-moment bound

**Status: Proved (informal), candidate.** Date 2026-12-20. Not expert-reviewed. Do not announce.

**What this changes.** Theorems B2₁ (theory/B2_one.md) and D (theory/D_unbounded_depth_draft.md) used two deep analytic inputs in Regime 3 (R3):
- Henriot's erratum, New Theorem 5, for non-square offsets d (ledger row L1);
- Shiu's Theorem 1, for square offsets d (ledger row L3).

These were expert-review items 1 and 2. This note replaces both with one pointwise, elementary divisor inequality (Landreau 1989; the explicit form is Lay 2018) plus root counting that we have already Formalized. The cost is a much worse power of log X in the moment bound. We absorb it by raising D₁ from (log X)^{12} to (log X)^{K} with a fixed, very large K. We check below that every other step of B2₁ tolerates this.

**After this note, the inputs to Theorem D (B2₁ form) are:**
- Siegel–Walfisz, which is textbook (Davenport, *Multiplicative Number Theory*, ch. 22);
- Mertens' estimate Σ_{p≤x} 1/p = log log x + O(1), and Chebyshev, both textbook and elementary;
- Rankin's trick for smooth numbers, which is elementary (§5);
- Lay's Theorem 1.1, which is elementary and published, and which we checked numerically for n ≤ 10⁸ (§1);
- our own Formalized Lean lemmas.

No result whose hypotheses we could not read in the primary source is used any more.

---

## 1. The one new input

**Lemma L (Known: Lay, "Improving an inequality for the divisor function", arXiv 1711.05924, Thm 1.1; the Cambridge DOI prefix S0004972718… points to Bull. Aust. Math. Soc. 2018; the first form is due to Landreau 1989).**
For every n ≥ 1 there is a divisor e | n with e ≤ n^{1/4} and τ(n) ≤ 8·τ(e)^7.

Here τ is the number of divisors. The idea: τ(n) cannot be large unless n has many prime factors, and then some fairly small divisor already carries a fixed power of that richness. The proof splits the prime factors of n by exponent (1, 2, 3, ≥ 4) and picks e greedily. It is valid for all n, with no "n large" assumption.

**Check (Observed, two ways):** 0 failures for n ≤ 10⁸ in C, and 0 failures for n ≤ 3·10⁵ in Python/sympy. Equality first occurs at n = 385 = 5·7·11. Logs are in data/regime3/lay_checks.txt.

Any Landreau-type inequality τ(n) ≤ C·τ(e)^B with e ≤ n^{θ}, θ < 1/2, would do. Only the fact that C and B are absolute matters.

## 2. Setting (as in B2₁)

- X is large. J = J₀ + Mt with t ∈ (T, 2T] and T = X/M.
- M = ∏ q^{ℓ_q} over the CRT primes q ∈ [Q, 2Q], Q = exp((log X)^{ε/2}), with ℓ_q ≤ ℓ_max = (log X)^{o(1)}. Also log M = o(log X).
- For i < m and an offset d, write x = J + i, N = N(x) = x² − d, and let x₀ ≡ J₀ + i (mod M). So x runs over x ≡ x₀ (mod M) in an interval I of length T·M ≍ X inside [X, 4X].
- P_t and E_t are the uniform probability and expectation over t ∈ (T, 2T].
- Offsets satisfy d ≤ max_{n≤16X²} τ(n) = X^{o(1)}.
- **G = G_{i,d}** is the set of CRT primes q with q | x₀² − d. Since ℓ_q ≥ 1, this condition depends only on the class, not on x.

Split N = N₁·N₂, where N₁ is the part of N made of primes in G and N₂ is coprime to M. A CRT prime outside G never divides N. Then τ(N) = τ(N₁)·τ(N₂), and by Cauchy–Schwarz

E_t τ(N)² ≤ (E_t τ(N₁)⁴)^{1/2}·(E_t τ(N₂)⁴)^{1/2}.   (2.1)

## 3. The part coprime to M

**Lemma 3.1 (Proved (informal), elementary).** Uniformly in the class x₀ mod M, in d ≤ X^{o(1)}, and in M = X^{o(1)}:

E_t τ(N₂)⁴ ≤ C₀·(log X)^{2^{29}}·d^{o(1)},

where C₀ is absolute.

*Proof.*
- **Apply Lemma L to N₂.** There is an e | N₂ with e ≤ N₂^{1/4} ≤ 2X^{1/2} and τ(N₂) ≤ 8τ(e)^7. Also gcd(e, M) = 1. So τ(N₂)⁴ ≤ 8⁴ Σ_{e | N, e ≤ 2X^{1/2}, (e,M)=1} τ(e)^{28}.
- **Count x for each e.** Let ρ_d(e) = #{y mod e : y² ≡ d}. Because gcd(e, M) = 1, CRT gives #{x ∈ I : x ≡ x₀ (M), e | x² − d} ≤ ρ_d(e)·(|I|/(Me) + 1).
- **Error terms.** Σ_{e ≤ 2X^{1/2}} τ(e)^{28}ρ_d(e) ≤ X^{1/2+o(1)}·d^{1/2}, because ρ_d(e) ≤ 4^{ω(e)}·d^{1/2} by §3.2. After dividing by T = X^{1−o(1)}, this is o(1).
- **Main term.** It is 8⁴·Σ_{e≤2X^{1/2}} τ(e)^{28}ρ_d(e)/e ≤ 8⁴·∏_{p≤2X^{1/2}} (1 + Σ_{ν≥1} (ν+1)^{28}ρ_d(p^ν)/p^ν), since τ and ρ_d are multiplicative.
- **Primes p ∤ 2d.** Here ρ_d(p^ν) ≤ 2, so the factor is ≤ 1 + 2^{29}/p + c_p, with Σ_p c_p < ∞ (c_p collects ν ≥ 2). By Mertens, the product is ≤ C·(log X)^{2^{29}}.
- **Primes p | 2d.** By §3.2, ρ_d(p^ν)/p^ν ≤ min(1, 4p^{⌊v_p(d)/2⌋−ν}). So the factor is ≤ C₁·(v_p(d) + 3)^{29}. The product over p | 2d is ≤ C₁^{ω(2d)}·(3τ(2d))^{29} = d^{o(1)}. ∎

**3.2 Local root count (Formalized, up to glue).** Let q be an odd prime, d ≥ 1 and v = v_q(d). Then #{x mod q^w : x² ≡ d} ≤ 2q^{⌊v/2⌋} for all w ≥ 1.
- **w ≤ v:** `sqrt_count_le` (LocalFactor.lean) gives ≤ 2q^{⌊w/2⌋}.
- **w > v:** any root has v_q(x) = v/2 (in particular v is even). So `sqrt_count_le_of_root` gives ≤ 2q^{v_q(2x)} = 2q^{v/2}.
- **p = 2:** the same holds with 4 in place of 2.
- **Checked by brute force, two ways:** 3.9·10⁷ cases in C and 1.9·10⁶ in Python, 0 violations, and the bound is attained.

This is the only place the shape x² − d enters. In particular, **square d needs no separate treatment.** That is why Shiu (L3) is no longer needed: Henriot's theorem needs an irreducible polynomial, but Lemma L does not.

## 4. The part made of CRT primes

**Lemma 4.1 (Proved (informal), elementary).** For q ∈ G, let λ_q = ⌊v_q(d)/2⌋ ≤ log d/log Q. Then

E_t τ(N₁)⁴ ≤ (1 + o(1))·∏_{q∈G} 2(ℓ_q + λ_q + 2)⁴ + X^{−1+o(1)}.

*Proof.*
- **One prime at a time.** Fix q ∈ G. Then x ≡ x₀ (mod q^{ℓ_q}). For w ≥ 1, the share of residues mod q^w in this class with q^w | x² − d is ≤ min(1, 2q^{λ_q}·q^{ℓ_q−w}), by §3.2.
- **Layer cake.** (v+1)⁴ = Σ_{w≥0} c(w)·1[v ≥ w], with c(w) = (w+1)⁴ − w⁴ and c(0) = 1. Expand the product over q ∈ G as a sum over tuples (w_q).
- **Count x for each tuple.** By CRT, #{x ∈ I : x ≡ x₀ (M), q^{w_q} | N ∀q} ≤ ∏_q ρ*_q·(|I|/(M∏_q q^{max(0, w_q−ℓ_q)}) + 1), where ρ*_q ≤ 2q^{λ_q}.
- **Main term.** It factorizes as (|I|/M)·∏_q Σ_w c(w)·min(1, 2q^{λ+ℓ−w}) ≤ (|I|/M)·∏_q 2(ℓ_q + λ_q + 2)⁴. The tail w ≥ ℓ + λ + 2 is ≤ 1, since q ≥ Q.
- **Boundary terms.** Only tuples with q^{w_q} ≤ 16X² matter. There are ≤ (3 log X)^{|G|} of them, each of weight ≤ ∏ c(w)ρ* ≤ (3 log X)^{4|G|}·d^{1/2}. Since |G| ≤ K = m(log X)^{o(1)} ≤ (log X)^{1−ε+o(1)}, the total is exp((log X)^{1−ε+o(1)}) = X^{o(1)}. After dividing by |I|/M = X^{1−o(1)}, it is o(1). ∎

## 5. Regime 3, and new parameters

**Parameters (changes from B2₁ only).**
- K = 2^{28} + 3 (absolute) and D₁ = (log X)^{K}.
- y = 2K·log₂ log X, so 2^{−y} = (log X)^{−2K}.
- 𝓛 is the set of odd primes ≤ z, with z least such that P = ∏𝓛 > √D₁ + m. By Chebyshev, z ≤ (K/2 + 2)L, where L = log log X.
- Everything else (Q, the random primes, S_ns, U, Σ) is as in B2₁.

**R3 sum.** Put (2.1), Lemma 3.1 and Lemma 4.1 into Markov's inequality, P(τ = d) ≤ E τ²/d². For each target (i, d) with d > D₁:

P_t(τ(N) = d) ≤ C₀^{1/2}·(log X)^{2^{28}}·d^{−2+o(1)}·Γ_{i,d}^{1/2},  where Γ_{i,d} = ∏_{q∈G_{i,d}} 2(ℓ_q + λ_q + 2)⁴.

**Averaging over the prime choice (as in B2₁ §3).**
- G_{i,d} ⊆ {q_π : q_π | W_π(i, d)}. For a non-square pair π = (i', d'), q | x₀² − d with x₀ ≡ r + k and r² ≡ d' (mod q) is exactly q | W_π = 4k²d' − (d − d' − k²)². For a diagonal π = (s, ℓ), x₀ ≡ s + i (mod q), so q | (i+s)² − d = W_π.
- Each factor is 2(ℓ_q + λ_q + 2)⁴ ≤ B := 2(2ℓ_max + log X)⁴ = (log X)^{4+o(1)}.
- By independence, E_choice Γ ≤ 2·∏_π (1 + B·P(q_π | W_π)) ≤ 2·exp(K·B·24D₁·log d/Q) = 2 + o(1), since Q = exp((log X)^{ε/2}) beats every power of log X. So E_choice Γ^{1/2} ≤ (E Γ)^{1/2} = O(1) (Jensen).
- **Exceptional W_π = 0.** For non-square π this is impossible when d > D₁ ≥ d' (decoupling identity; `coincidence_classification`, Formalized). For diagonal π it means d = (i+s)² with 0 < |i+s| ≤ √D₁ + m < P. Then some ℓ ∈ 𝓛 does not divide i + s, and the pair is killed outright (`kill_diagonal_block`, Formalized; q ∤ 2(i+s) because q ≥ Q). So it contributes 0.

  This also removes B2½'s P | i+s case: it cannot occur once P > √D₁ + m. B2½'s requirement P ≥ (log X)^9 was safe but unnecessary.

**Total.**

E_choice Σ_{i<m} Σ_{d>D₁} P_t(τ = d) ≤ O(m)·(log X)^{2^{28}}·Σ_{d>D₁} d^{−2+o(1)} = m·(log X)^{2^{28}−K+o(1)} = m·(log X)^{−3+o(1)} → 0,

for m ≤ (log X)^{1−ε}.

**Every other constraint, rechecked with the new D₁ and y.**

| step | requirement | check |
|---|---|---|
| R1 kills (Formalized) | ℓ(d) = least prime ∤ d is ≤ 2 log d + 1 ≤ 2KL + 1 | fine |
| R2 rough d, r ∤ M | T·8m·D₁^{3/2}·2^{−y} = T·8m(log X)^{1.5K−2K} = o(T) | fine |
| R2, r = q a CRT prime | ℓ_q ≤ 2KL + 1 < y = (2K/ln 2)·L, and q > D₁ | fine |
| R2 rounding | m·D₁^{3/2}·X^{O(1/y)} = X^{o(1)} = o(T) | fine |
| Smooth sets | Ψ(D₁, y) with y = (2/ln 2)·log D₁. Rankin: Ψ(x, y) ≤ x^{σ}∏_{p≤y}(1 − p^{−σ})^{−1}, with σ = 1/log log x, gives ≤ x^{o(1)} = (log X)^{o(1)} for fixed K | fine, elementary (removes "partly" from L5) |
| Siegel–Walfisz | modulus 4d' ≤ 4(log X)^K = 4(log Q)^{2K/ε}, a fixed power | fine |
| Kill hypotheses | q > 2(√D₁ + m) | fine, Q ≫ (log X)^K |
| Modulus | log M ≤ [m·Ψ(D₁,y)·(2KL+1) + mΨ(√D₁,y)·z²]·log 2Q = (log X)^{1−ε/2+o(1)} | fine |
| Lemma 3.1 error | T = X^{1−o(1)} ≫ X^{1/2+o(1)} | fine |
| Lemma 4.1 boundary | |G| ≤ (log X)^{1−ε+o(1)} | fine |

**Consequence (candidate).** Theorem B2₁ (feederless runs of length (log X)^{1−ε} in [X, 3X]) and its corollary d(k) ≥ (log k)^{1−ε} for infinitely many k hold, with Henriot and Shiu replaced by Lemma L.

## 6. Self-audit: where this could fail

1. **Lemma L.** It is a published elementary result, and our numerical check is consistent with it. We read the statement and the proof outline (ar5iv), not every line of the proof. Mitigation: formalize it in Lean. It is elementary and pointwise, so this is a realistic target (next step).
2. **N₂ and Lemma L.** e is chosen depending on N₂, and we bound by summing over all e | N₂ with e ≤ N₂^{1/4}. That is an upper bound, so it is valid.
3. **Cauchy–Schwarz decoupling.** N₁ and N₂ are correlated through x. (2.1) handles this, at the cost of fourth moments, which are harmless.
4. **The size of K** is absurd (2^{28}), but it is fixed. All o(1) statements are as X → ∞ with K fixed. Ψ(D₁, y) = (log X)^{o(1)} needs log log X ≫ K-dependent constants, so "X large" is astronomically large. This does not affect "infinitely many k".
5. **Uniformity.** No constant depends on M, x₀ or the class. The only d-dependence is d^{o(1)}, through ω(2d) and τ(2d).
6. **Is the Markov exponent 2 enough?** Yes. Σ_{d>D₁} d^{−2+o(1)} = D₁^{−1+o(1)}, and K − 2^{28} = 3 > 1 + (1 − ε) leaves room for the factor m.

**What would change our mind:** a counterexample to Lemma L (none for n ≤ 10⁸); an error in the CRT factorisation in Lemma 4.1; or a step of B2₁ outside R3 that silently depends on D₁ = (log X)^{12}. We checked the table above against B2_half.md §2–3 and B2_one.md §2–4.

## 7. Novelty

We did not find, in the sources we could reach, a result giving unbounded, or (log k)^{1−ε}, collapse depth for Erdős #414. The method (Landreau-type pointwise bound plus CRT counting) is standard in analytic number theory. Applying it here to remove Henriot/Shiu is routine for an expert. The point of this note is that the remaining dependency list becomes textbook-level.

## 8. Addendum (same day): Lemma L is now Formalized, in a weak form

`lean/E414/Landreau.lean` proves **`landreau_weak`** (Formalized, standard axioms only): every n ≠ 0 has a divisor e with e⁴ ≤ n and τ(n) ≤ 64·τ(e)⁸.

*Proof idea.*
- Primes with exponent a ≥ 4 contribute p^{⌊a/4⌋} to e, and a + 1 ≤ (⌊a/4⌋ + 1)³.
- Primes with exponent ≤ 3 are handled by `quarter_subset`: take about a quarter of them, chosen as the minimum plus induction, so that (∏ chosen)⁴ ≤ ∏ all. The resulting factor 4^{|S|} ≤ 64·(2^{|T|})⁸.

**Using it in place of Lay's 8τ(e)^7:**
- Lemma 3.1 becomes E_t τ(N₂)⁴ ≤ 64⁴·Σ τ(e)^{32}·… ≤ C·(log X)^{2^{33}}·d^{o(1)}.
- The R3 bound carries (log X)^{2^{32}}.
- Take K = 2^{32} + 3. Every row of the §5 table holds for any fixed K.

So Lay's paper is **no longer an input**. The inputs to Theorem D (B2₁ form) are now:
- Siegel–Walfisz, Mertens and Chebyshev (textbook);
- Rankin's trick (elementary, written out in §5);
- Lean-checked lemmas.

The parts of the argument still informal are the CRT counting and averaging (§3–5, B2₁ §2–3, R2).
