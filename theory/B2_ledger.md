# B2 / B2q: analytic dependency ledger and parameter appendix

Date: 2026-12-20. This file answers Jordan's review of c6488f0 (priorities 3 and 4). It changes no status:
- **B2** is Proved (informal), and the analytic audit is outstanding.
- **B2q** is a candidate, and the analytic audit is outstanding.
- **B2 ⇒ D** is Formalized, conditional on `TailHyp`.
- **Finite-offset avoidance** is Formalized.

Do not announce any of this. An outside expert must read §1 first.

## 0. What is machine-checked versus what is not

| step | where | status |
|---|---|---|
| Hensel lift; exact valuation q^e ∥ (J+i)² − d on the class | `Avoidance.lean` `hensel_sq`, `GoodClass` | Formalized |
| Kill: v_q(N) = e, e+1 ∤ d ⇒ τ(N) ≠ d | `Kill.lean`, `Exceptional.lean` `kill_of_exact` | Formalized |
| CRT class for any admissible data (Regime 1) | `avoid_data`, `kills_of_goodClass` | Formalized |
| B2 ⇒ D | `limsup_depth_of_tail` (hypothesis `TailHyp`) | Formalized, conditional |
| F2: p \| τ(n) ⇒ r^{p−1} \| n (Regime 2, algebraic part) | `prime_pow_dvd_of_dvd_card_divisors` | Formalized |
| Coincidence classification (Regime 3 content, B2 §6(a)) | `coincidence_classification`, `decouple` | Formalized |
| Exceptional square pairs are killed (B2q §2) | `kill_shifted_square` | Formalized |
| Regime 2 root count and density sum | B2 §5 | Proved (informal), elementary |
| Regime 3 moment bounds | B2 §6 | Proved (informal), **depends on §1 below** |
| Parameter inequalities | §2 below | Proved (informal), elementary |

## 1. Analytic dependency ledger

Each row records the exact input, the hypotheses it needs, our substitution, the uniformity we need, and whether we have checked it against the primary source.

| # | input (source) | hypotheses | our substitution | uniformity needed | checked against source? |
|---|---|---|---|---|---|
| L1 | Henriot 2012, Thm 5 (arXiv 1102.1643), **as corrected by** Henriot 2014 erratum, New Thm 5; used through Li 2026 (arXiv 2606.17926) Prop 8.4 | Q ∈ ℤ[t] primitive, irreducible, no fixed prime divisor; F multiplicative in a Nair–Tenenbaum class; ‖Q‖ ≤ T^δ | Q = f/g, f(t) = (J₀+i+Mt)² − d, g = content; F = τ² | ‖Q‖ = X^{o(1)} ≤ T^δ (I9), leading coefficient M²/g up to X^{o(1)} | **No.** Open audit points 1–2 (B2 §7). Specifically: the normalisation ρ̆(a)/(aκ(a)) ≤ ρ(a)/a, and whether the implied constant depends on the discriminant 4dM² only through 𝔇_C(d) |
| L2 | Li 2026 Lemma 8.5 | as L1 | 𝔇_C(d) = ∏_{p\|2d}(1+1/p)^C | d ≤ X^{o(1)} | **No** (taken as stated by Li) |
| L3 | Shiu 1980, Thm 1 (Brun–Titchmarsh for multiplicative functions) | f ≥ 0 multiplicative, f(p^ν) ≤ A₁^ν, f(n) ≪ n^η; gcd(a, k) = 1; k < y^{1−β}, x^α < y ≤ x | f = τ⁴, so f(p) = 16; progression a + Mt after dividing by g_±; k = M | k = M = X^{o(1)}, y = T | **No.** Audit point 3. Shiu's constant depends on α, β, A₁, η but not on k. This must be confirmed, along with the factor M/φ(M) ≪ log log M |
| L4 | Siegel–Walfisz | modulus 4d ≤ (log Q)^{N} for a fixed N | primes q ∈ [Q, 2Q] with (d/q) = 1 | N = 24 (B2) and N = 36 (B2q), fixed | Standard (Known). Ineffective constant, but harmless because only existence is used |
| L5 | Rankin / de Bruijn: Ψ(x, y) for y = c·log x | — | Ψ(D₁, y) and Ψ(√D₁, y), with y ≈ 69 log log X ≈ 5.75 log D₁ | — | **Partly.** For y = c·log x, de Bruijn (1966) gives log Ψ(x, y) ≍_c log x / log log x, so Ψ = x^{o(1)} = (log X)^{o(1)}. To do: write out the Rankin bound with explicit constants |
| L6 | Chebyshev / Prime Number Theorem: θ(z) ~ z | — | exponent choice ℓ for square kills (B2q) | — | Known. §2.4 uses only θ(z) ≥ z/2 for z ≥ 7 |

**What would break the proof.**
- L1: the normalisation fails, or the constant depends on the leading coefficient by more than X^{o(1)}·(log)^{O(1)}.
- L3: Shiu's constant depends on k.
Either one invalidates Regime 3, and with it `TailHyp`.

## 2. Parameter appendix (Proved, informal, elementary)

Notation: L = log log X; D₁ = (log X)^{12}; y = 48·log₂ log X = (48/log 2)·L ≈ 69.2L; Q = exp((log X)^θ), with θ = 1/2 (B2) or θ = 1/3 (B2q); |k| < m.

**2.1 Exponents of non-square offsets.** ℓ(d) is the least prime not dividing d.
- Every prime ≤ ℓ − 1 divides d, so θ(ℓ − 1) ≤ log d.
- θ(z) ≥ z/2 for all z ≥ 7. This was checked numerically for 7 ≤ z < 2000; for z ≥ 41 it follows from Rosser–Schoenfeld.
- So ℓ(d) ≤ max(8, 2 log d + 1) ≤ 25L for d ≤ D₁ and X large.

Hence I3: ℓ ≤ 25L < y ≈ 69L. (Audit v1 wrote 24L; the +1 was missing. This is harmless.)

**2.2 Decoupling range (I2).** Here d' ≤ D₁, |k| < m, and d < Q^{1/3}.
- 4k²d' < 4m²D₁ = (log X)^{12 + O(1)} < Q.
- |d − d' − k²| < Q^{1/3} + D₁ + m², so its square is < 4Q^{2/3} < Q for X large.

So `coincidence_classification` applies. Every CRT prime dividing the content of f_{i,d} (d < Q^{1/3}) belongs either to the same pair or to an exceptional pair d' = u², d = (u+k)², with k = i − i' ≠ 0. Negative k and u are covered, since the Lean lemma is over ℤ.

**2.3 Kill for exceptional pairs needs q ∤ 2u and q ∤ 2(u+k).** Both 0 < |2u| ≤ 2√D₁ < Q ≤ q and 0 < |2(u+k)| < 2(√D₁ + m) < Q hold. The case u + k = 0 gives d = 0, which is not an offset. So `kill_shifted_square` applies, with e + 1 = ℓ prime and ℓ ∤ (u+k), hence ℓ ∤ (u+k)².

**2.4 Exponents of square offsets (B2q).**
- P_u = ∏_{|k|<m, u+k≠0} |u+k| ≤ (√D₁ + m)^{2m−1}.
- If every prime ≤ z divides P_u, then θ(z) ≤ log P_u, so z ≤ 2 log P_u (using θ(z) ≥ z/2 for z ≥ 7).
- Hence ℓ_u ≤ max(8, 2(2m−1)·log(√D₁ + m) + 1) ≤ 4m·(6L + o(1)) ≤ 25mL.

The earlier text said ℓ ≤ 13mL, via θ(z) ~ z. That is asymptotically true, but 25mL is the bound proved here, using only Chebyshev. The constant does not matter in 2.5. The bound is uniform in u ≤ √D₁ and in m.

**2.5 Modulus size.** There are K = m(|S_ns| + |S_sq|) pairs, where |S_ns| ≤ Ψ(D₁, y) and |S_sq| ≤ Ψ(√D₁, y), both (log X)^{o(1)} by L5.
- B2 (fixed m, θ = 1/2): log M ≤ K·25L·log(2Q) = (log X)^{1/2+o(1)}.
- B2q (θ = 1/3):
  log M ≤ m|S_ns|·25L·log 2Q + m|S_sq|·25mL·log 2Q = m²(log X)^{1/3+o(1)}.
  With m = (log X)^{1/3−ε}, this is (log X)^{1−2ε+o(1)} = o(log X). So M = X^{o(1)} and T = X/M = X^{1−o(1)}.

**2.6 Content for large d (I8).**
- log τ(M²) ≤ K·log(2ℓ_max + 1). This is (log X)^{o(1)} in B2, and m·(log X)^{o(1)} = (log X)^{1/3−ε+o(1)} in B2q.
- For d ≥ Q^{1/3}, log d ≥ (log X)^θ/3.
- So log τ(M²) ≤ (1/4)·log d in both cases, for X large. **This is where ε > 0 is used.**

**2.7 Prime supply (I1).** Siegel–Walfisz gives ≫ Q/(φ(4d)·log Q) ≥ Q·(log X)^{−12−θ}/4 primes in [Q, 2Q] with (d/q) = 1. We need K + (pairs already used) ≤ m·(log X)^{o(1)} ≪ Q of them.

**2.8 Regime sums.**
- Regime 2: m·(log X)^{12+6−48} → 0.
- Regime 3, non-square: m·(log X)^{6−12+o(1)} → 0, given L1/L2.
- Regime 3, square: m·(log X)^{15−18} → 0, given L3.

All three tend to 0 for m ≤ (log X)^{1/3}.

## 3. Statement corrections

See corrections/2026-12-20_b2q-range.md. B2q holds for 0 < ε < 1/3. For ε ≥ 1/3, m(X) is eventually 0 and the statement is empty. This is credited to Jordan's review of c6488f0.


## 4. Source check of L1 and L3 (2026-12-20, later the same day)

**L1, Henriot erratum, New Theorem 5.** Read from the Cambridge PDF. Its text extraction is partly garbled, so the symbols below are inferred where noted.
- The implied constant and c₀ depend **only on g, α, δ, A, B**. The range is x ≥ c₀‖Q‖^δ with x^α < y ≤ x.
  So the leading coefficient M²/g and the discriminant 4dM² enter **only** through ‖Q‖^δ, which is our I9, and through the local factors.
- The erratum's correction concerns primes p | a*D*. The bound (2·5), which replaces ρ̆ by ρ, holds only for p ∤ a*D*.
- **Normalisation, audit point 1: resolved for non-square d.** With d not a square, f/g = ((c+Mt)² − d)/g is irreducible over ℚ, so r = 1.
  Display (0·1) then reduces to "a | R(n)", because the condition on ∏_{j≠i} a_j is vacuous.
  (0·2) is ρ̆(a) = #{n mod aκ(a) : a | R(n)}. That condition depends only on n mod a, so ρ̆(a) = κ(a)·ρ(a). Hence ρ̆(a)/(aκ(a)) = ρ(a)/a **exactly**, for any integer κ(a) ≥ 1.
  Status: Proved (informal, elementary), given our reading of the garbled (0·1). An expert should confirm the wording.
- **Hypotheses for f/g, audit point 2.**
  - primitive (by construction);
  - irreducible (d is not a square);
  - no fixed prime divisor: a fixed prime would have to be ≤ deg = 2, and p = 2 is not fixed because c + Mt alternates parity (M is odd);
  - F = τ² is in the Nair–Tenenbaum class, since it is submultiplicative and τ² ≪ n^ε.
  Status: Proved (informal).
- **Still open in L1:** evaluating the main term at p | 2d, where ρ(p^ν) can be as large as about 2p^{ν/2}. We take this from Li's Lemma 8.5 (row L2), which we have not yet checked against its source.

**L3, Shiu 1980, Theorem 1.** Checked against the restatement in arXiv 2508.17217 (Thm 1.1), not the original paper:
- f ≥ 0 multiplicative, f(p^l) ≤ A₁^l, f(n) ≤ A₂(ε)n^ε;
- (a, k) = 1, k < y^{1−α}, x^κ ≤ y ≤ x;
- bound ≪ y/(φ(k) log x) · exp(Σ_{p≤x, p∤k} f(p)/p).
- The stated dependence is on α, κ, ε, A₁, A₂ only, not on k or a.

Our use:
- f = τ⁴ (A₁ = 16), so the bound is ≪ (k/φ(k))·(log x)^{15} per term.
- k = M/g_± = X^{o(1)} < y^{1−α}.
- Coprimality: g_± = gcd(A, M) for L = A + Mt, so (A/g_±, M/g_±) = 1.

Status: consistent with the uniformity we need. The original paper has not been read.

**Net:** of the three open audit points in B2 §7:
- point 1 is resolved for the case where it is used (irreducible Q);
- point 2 is checked;
- point 3 is checked against a secondary source.

What remains: the original Shiu paper and an outside expert. (L2 is removed by §5.)

## 5. Removing L2 (Li Lemma 8.5): an elementary local bound (2026-12-20)

Li's §8 is not reachable from our environment: the HTML is truncated, and arxiv.org PDFs are blocked. So we replace L2 with a crude bound that we prove ourselves. It is enough for Regime 3 as it stands, with A = 12.

**Lemma (local factor at p | 2d). Proved (informal, elementary).** Let p be a prime with p ∤ M (true for p | 2d, since every CRT prime q exceeds Q > 2d). Then p ∤ g, and ρ_{f/g}(p^ν) = #{x mod p^ν : x² ≡ d (mod p^ν)} ≤ 4·p^{⌊ν/2⌋}.

*Proof.* t ↦ c + Mt is a bijection mod p^ν. Write a = v_p(d).
- **ν ≤ a.** Then x² ≡ 0 forces p^{⌈ν/2⌉} | x, which gives p^{⌊ν/2⌋} solutions.
- **ν > a, a odd.** There are no solutions.
- **ν > a, a even.** Write x = p^{a/2}y with p ∤ y. Then y² ≡ d/p^a (mod p^{ν−a}) has ≤ 2 solutions (≤ 4 if p = 2) mod p^{ν−a}. Each lifts to p^{a/2} values of y mod p^{ν−a/2}. So the count is ≤ 4p^{a/2} ≤ 4p^{⌊ν/2⌋}. ∎

*Check.* A brute-force count for p ≤ 7, p^ν ≤ 2·10⁴, d < 400 found the maximum of ρ/(4p^{⌊ν/2⌋}) to be 0.5, with 0 violations.

**Consequence.** The p-factor of Σ_{a≤x} τ(a)²ρ(a)/a is at most
Σ_ν (ν+1)²·4p^{⌊ν/2⌋−ν} ≤ C₀ = 1 + Σ_{ν≥1} 4(ν+1)²·2^{⌊ν/2⌋−ν} = 229,
an absolute constant, uniform in a = v_p(d). The factor (1 − ρ(p)/p) is ≤ 1. So the product over p | 2d is ≤ 229^{ω(2d)} = d^{o(1)}.

The Regime 3 non-square sum is then Σ_{d>D₁} (log X)^{6+o(1)}·d^{o(1)}/d² = (log X)^{6−12+o(1)} → 0, which is I6 unchanged. **L2 is no longer needed.** Li's sharper 𝔇_C(d) would only improve constants.

**Update (same day).** The bound has been sharpened to ρ(p^ν) ≤ **2**·p^{⌊ν/2⌋}, uniformly for all p including 2. The proof is one step: if x₀ and y are both roots, p^ν | (y − x₀)(y + x₀), so p^{⌈ν/2⌉} divides one factor; each of the two residue classes mod p^{⌈ν/2⌉} holds p^{⌊ν/2⌋} values below p^ν. This is **Formalized** as `sqrt_count_le` (lean/E414/LocalFactor.lean). The local constant becomes C₀ = 1 + Σ 2(ν+1)²2^{⌊ν/2⌋−ν} = 115.

**Regime 2 root count is also Formalized.** `sqrt_count_le_of_root`: given any root x₀ ≠ 0 with e = v_p(2x₀) ≤ ν, there are at most 2p^e roots mod p^ν. When v_p(d) = a < ν, this gives e = a/2 + [p = 2], hence ≤ 4p^{a/2}, the bound B2 §5 uses. Python check: 0 violations across all roots for p ≤ 7, p^ν ≤ 5000, −50 ≤ d < 300.

## 6. Line-by-line audit of the elementary counting (2026-12-20)

**Regime 2** (B2 §5). For fixed (i, d), take the largest prime p | d with p > y, so b = p − 1 ≥ y.
- **r ∤ M.** #{t ∈ (T, 2T] : r^b | f(t)} ≤ ρ(r^b)(T/r^b + 1).
  - Here a = v_r(d) ≤ log₂ D₁ < y ≤ b. So `sqrt_count_le_of_root` (Formalized) gives ρ(r^b) ≤ 4r^{a/2} ≤ 4D₁^{1/2}.
  - Since Σ_{r≥2} r^{−b} ≤ 2·2^{−b}, the main term over all (i, d) is ≤ T·m·D₁·8D₁^{1/2}·2^{−y} = T·8m(log X)^{12+6−48}. This is I4. ✓
  - The +1 terms come only from r ≤ (25X²)^{1/y} = X^{o(1)}. Their total is m·D₁^{3/2}·4·X^{o(1)} = o(T). This is I5. ✓
  - *Correction:* B2 §5 wrote the density as 8·2^{a/2−b} per d. Because a = v_r(d) depends on r, the clean uniform bound is r^{a/2} ≤ D₁^{1/2}. The resulting inequality is the same I4.
- **r = q, a CRT prime with exponent ℓ_q in M.** As t varies, n = J₀ + i + Mt covers the residues ≡ J₀ + i (mod q^ℓ) uniformly mod q^b. Since q ∤ d, x² ≡ d has ≤ 2 roots mod q^b. So the count is ≤ 2(T·q^{ℓ−b} + 1). This needs b > ℓ, which holds by I3 for B2.
  - **B2q:** square-offset exponents can exceed y. If q^b were forced on the whole class, then q | (J₀+i)² − d. With d ≤ D₁ < Q^{1/3}, `coincidence_classification` (Formalized) makes (i, d) an exceptional square pair, so d would be a square. A rough d has a prime factor p > y; such a d can still be a square, but every exceptional pair is killed outright by `kill_shifted_square` (Formalized). So that pair contributes 0. ✓

**Content step** (B2 §6(a)), d ∈ (D₁, Q^{1/3}).
- Every prime dividing g = gcd(M², 2M(J₀+i), (J₀+i)² − d) divides M, so it is a CRT prime q_{i',d'}.
- `coincidence_classification` forces d' = u'², d = (u'+k)², k = i − i'. Since d > D₁ ≥ d', it is not the same pair.
- For fixed (i, d), u' = √d − k is determined by i', so **at most m** CRT primes divide g, not m² as B2 §6 wrote.
- On the class, v_q(f(t)) = ℓ − 1 exactly (the computation in `kill_shifted_square`). Hence τ(g)² ≤ (25L)^{2m} = (log X)^{o(1)} for fixed m. ✓ (This sharpens B2 §6(a).)

**Regime 3 sums.**
- Non-square: Σ_{d>D₁} (log X)^{6+o(1)}·115^{ω(2d)}·τ(g)²/d². Here 115^{ω(2d)} = d^{O(1/log log d)}, so the sum is (log X)^{6−12+o(1)} → 0. ✓
- Square: Σ_{u>D₁^{1/2}} (log X)^{15+o(1)}/u⁴ = (log X)^{−3+o(1)} → 0. ✓
- Shiu's range: k = M/g_± ≤ X^{o(1)} < y^{1−α}, with y = MT ≈ X. ✓

**Conclusion of the audit.** We found no error that affects the argument. There are two presentation corrections (the a-dependence in Regime 2, and m versus m² in the content step), and both are improvements. The proof of B2 now rests on Henriot (erratum, New Thm 5) and Shiu (Thm 1). Every other step is either Formalized or elementary, and has been audited here.

## 7. Audit of B2q: what changes when m grows (2026-12-20)

Setting: m = (log X)^{1/3−ε}, 0 < ε < 1/3, and Q = exp((log X)^{1/3}).
- **Content for D₁ < d < Q^{1/3}.**
  - In B2 we bounded τ(g)² ≤ (25L)^{2m}. With growing m that bound is exp((log X)^{1/3−ε+o(1)}), which is **not** polylogarithmic, so B2's route would fail.
  - B2q avoids it: every exceptional pair is killed outright (`kill_shifted_square`, Formalized, with ℓ_u ∤ u+k for all |k| < m), and every other pair has g = 1 (`coincidence_classification`). ✓
- **Content for d ≥ Q^{1/3}.**
  - τ(g)² ≤ τ(M²)² = exp(O(K·log(25mL))), with K = m(log X)^{o(1)}. That is exp((log X)^{1/3−ε+o(1)}) = d^{o(1)}, because log d ≥ (log X)^{1/3}/3.
  - **This is exactly where ε > 0 enters.** ✓
- **Regime sums** pick up a factor m: m·(log X)^{−30}, m·(log X)^{−6+o(1)}, m·(log X)^{−3+o(1)}. All tend to 0 for m ≤ (log X)^{1/3}. ✓
- **Henriot range:** ‖Q‖ ≈ M² = exp(O(m²(log X)^{1/3+o(1)})) = X^{o(1)}. ✓
- **Shiu range:** k ≤ M = X^{o(1)}. ✓
- **Decoupling (I2):** 4m²D₁ < Q and (Q^{1/3} + D₁ + m²)² < Q. ✓
- **Regime 2 at CRT primes with ℓ_u > y:** handled in §6 (classification, then the pair is killed). ✓

**Conclusion.** B2q passes the same audit and rests on the same two analytic inputs. If both hold, **d(k) ≥ (log k)^{1/3−ε} for infinitely many k**. Status: candidate, Proved (informal). Not expert-checked.

## 8. Removing L1 and L3 (2026-12-20)

See theory/R3_elementary.md. Regime 3 now needs only:
- a pointwise Landreau-type inequality: Lay 2018, Thm 1.1, τ(n) ≤ 8τ(e)^7 for some e | n with e ≤ n^{1/4}. It is elementary, and we checked it numerically for n ≤ 10⁸;
- the local root count `sqrt_count_le_val` (Formalized, lean/E414/RootCount.lean);
- Mertens.

The price is (log X)^{2^{28}} in place of (log X)^{6} or (log X)^{15}. We absorb it with D₁ = (log X)^{K}, K = 2^{28} + 3, and y = 2K log₂ log X. R3_elementary §5 rechecks every constraint in §2 for the new D₁ and y.

| # | status after §8 |
|---|---|
| L1 Henriot | **no longer used** |
| L2 Li Lemma 8.5 | no longer used (§5) |
| L3 Shiu | **no longer used** |
| L4 Siegel–Walfisz | still used (textbook) |
| L5 smooth numbers | Rankin's trick, elementary; R3_elementary §5 table |
| L6 Chebyshev | still used (textbook) |
| L7 (new) Lay 2018 Thm 1.1 | elementary; statement and proof outline read on ar5iv; numerically checked for n ≤ 10⁸. **Superseded the same day** by our own `landreau_weak` (Formalized, τ(n) ≤ 64τ(e)⁸ with e⁴ ≤ n), with K = 2^{32}+3 (R3_elementary §8) |
