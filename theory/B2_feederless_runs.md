# Arbitrarily long runs of feederless squares, and unbounded collapse depth (audit v1)

**Status: Proved (informal), audit v1.** Revised 2026-12-20 after two relayed reviews. Version 1 is kept as B2_feederless_runs_v1.md; the change log is in §9.
The analytic inputs are published theorems, used in specialised form:
- Li 2026, Prop. 8.4: Henriot's bound, as corrected by the 2014 erratum.
- Shiu 1980: Brun–Titchmarsh for multiplicative functions in arithmetic progressions.
- Siegel–Walfisz.

Two specialisations still need an expert reading: the normalisation ρ̆/(aκ) ≤ ρ/a, and the content step. **No public claim until an outside expert has reviewed this.**

Credit: the three-regime strategy and the kill lemma come from reviews Jordan relayed on 2026-12-20. Corrections from the second round of reviews are credited in §9.

## 1. Statement

h(n) = n + τ(n). A *feeder* of j² is an n ≥ 1 with h(n) = j², i.e. τ(j² − d) = d with d = j² − n ≥ 1.

**Theorem B2.** For every m ≥ 1 and all large X, at least X·exp(−(log X)^{1/2+o(1)}) integers J ∈ [X, 2X] have J², …, (J+m−1)² all feederless.

**Corollary D.** limsup d(k) = ∞.
Take k = J ≥ 2. `frontier_two_le` (Formalized) assumes no n ∈ ℕ at all with h(n) = (k+i)², i < m. Since h(0) = 0 is not a square ≥ 4, this is exactly "feederless".
Its conclusion is |W_{k,s}| ≥ 2 for all s < m. Li defines d(k) = min{s : |W_{k,s}| = 1}, so d(k) ≥ m.

**Corollary B1.** Infinitely many squares are feederless.

## 2. Elementary facts

- **F1. Formalized** (`feeder_offset_even`, Feeders.lean). Feeder offsets are even, for every j.
- **F2. Proved (routine).** If a prime p divides τ(n), then r^{p−1} | n for some prime r.
- **F3. Formalized** (`card_divisors_ne_of_valuation`, Kill.lean). If v_q(N) = ℓ − 1 and ℓ ∤ d, then τ(N) ≠ d.
- **F3′. Proved (routine), Hensel's lemma.** If q is an odd prime, q ∤ d, (d/q) = 1 and e ≥ 1, then some x satisfies x² ≡ d + q^e (mod q^{e+1}). Any y ≡ x (mod q^{e+1}) then has v_q(y² − d) = e.

## 3. Parameters, and the inequalities they must satisfy

Write L = log log X.

| symbol | value |
|---|---|
| A | 12 |
| D₁ | (log X)^A |
| y | 4A·log₂ log X ≈ 69 L |
| S | even, y-smooth d ≤ D₁; \|S\| ≤ Ψ(D₁, y) = (log X)^{o(1)} by Rankin |
| ℓ(d) | least prime ∤ d, so ℓ(d) ≤ 2 log D₁ = 24 L |
| Q | exp((log X)^{1/2}) |
| q_{i,d} | distinct primes in [Q, 2Q] with (d/q) = 1, one per (i, d) ∈ [0, m) × S; K = m\|S\| of them |
| M | ∏ q_{i,d}^{ℓ(d)}, so log M ≤ K·24L·log 2Q = (log X)^{1/2+o(1)} |
| J₀ | by CRT: J₀ + i ≡ x_{i,d} (mod q^{ℓ(d)}), with 0 ≤ J₀ < M |
| T | X/M; candidates J = J₀ + Mt, t ∈ (T, 2T] |

Each inequality below holds for X large. Each is checked as written.
- **I1 (enough primes).** Siegel–Walfisz applies to the modulus 4d ≤ 4D₁ = 4(log Q)^{24}. It gives ≫ Q/(φ(4d)·log Q) primes in [Q, 2Q] with (d/q) = 1, which is ≥ Q/(4(log X)^{12}·(log X)^{1/2}). That is far more than K = (log X)^{o(1)}. (This corrects v1, which omitted φ(4d).)
- **I2 (decoupling range).** 4m²D₁ < Q, and (Q^{1/3} + D₁ + m²)² < Q.
- **I3.** ℓ_max ≤ 24L < y ≈ 69L.
- **I4 (Regime 2).** 8m·D₁·2^{(1/2)log₂ D₁ − y} = 8m(log X)^{12 + 6 − 48} → 0.
- **I5 (Regime 2 rounding).** (number of r ≤ (5X²)^{1/y})·4D₁^{1/2}/T ≤ X^{O(1/L)}/T → 0.
- **I6 (Regime 3, non-square d).** (log X)^6·(log log X)^{O(1)}·D₁^{−1} = (log X)^{−6+o(1)} → 0.
- **I7 (Regime 3, square d).** (log X)^{15}·D₁^{−3/2} = (log X)^{−3} → 0.
- **I8 (large d).** log τ(M²) ≤ K·log(2ℓ_max + 1) = (log X)^{o(1)}. For d ≥ Q^{1/3} we have log d ≥ (1/3)(log X)^{1/2}, so log τ(M²) ≤ (1/4)·log d.
- **I9 (Henriot/Li range).** ‖P‖ ≤ (M + m)² + d = X^{o(1)} ≤ T^{δ} for any fixed δ > 0.
- **I10 (offset range).** Feeders need d ≤ max_{n ≤ 5X²} τ(n) = X^{O(1/L)} = X^{o(1)}.

## 4. Regime 1: smooth d ≤ D₁

For J ≡ J₀ (mod M), F3′ gives v_q((J+i)² − d) = ℓ(d) − 1. Then F3 gives τ ≠ d for every t. Contribution: 0.

## 5. Regime 2: d ≤ D₁ with a prime factor p > y

By F2, some prime r has r^b | f_{i,d}(t) = (J₀ + i + Mt)² − d, with b = p − 1 ≥ y.
- **r ∤ M.** Then t ↦ J₀ + i + Mt is a bijection mod r^b. Let a = v_r(d) ≤ log₂ D₁ < b. The congruence x² ≡ d (mod r^b) has at most 4r^{a/2} roots. Summing over r gives density ≤ 8·2^{a/2 − b}, which is I4. The rounding terms give I5.
- **r = q ∈ [Q, 2Q] (one of the CRT primes).** Here q ∤ d, since q > D₁. As t varies, J₀ + i + Mt is fixed mod q^{ℓ} and uniform mod q^{b} over that class. So the density of q^b | f is ≤ 2q^{ℓ − b} ≤ 2Q^{−(y − 24L)}, by I3.
  The reviewers' worry was a prime q whose congruence holds for all t. That needs b ≤ ℓ − 1, which is impossible because b ≥ y > ℓ (I3). This is also why the exceptional squares d = (u ± k)² need no special choice of ℓ.

## 6. Regime 3: d > D₁

Markov: P_t(τ(f) = d) ≤ E_t[τ(f)²]/d². Let g be the content of f (as a polynomial in t). Then τ(f) ≤ τ(g)·τ(f/g), and f/g is primitive with no fixed prime divisor: it takes odd values because M is odd and d is even, and a fixed prime divisor would have to be p ≤ deg = 2.

**Content (Proved, elementary).**
- (a) D₁ < d < Q^{1/3}. Suppose q = q_{i',d'} divides (J₀ + i)² − d, and put k = i − i'. Then 4k²d' ≡ (d − d' − k²)² (mod q). Both sides are integers below q (I2), so they are equal, which forces d = (√d' ± k)². Outside these O(m²|S|) square exceptions, g = 1.
  At an exception, v_q is the fixed value ℓ − 1 or 0, so τ(g)² ≤ (24L)^{2m²}.
- (b) d ≥ Q^{1/3}. τ(g)² ≤ τ(M²)² ≤ d^{1/2+o(1)}, by I8.
- The reviewers' worry about d ∈ (D₁, M) with a large g does not arise. For d < Q^{1/3}, part (a) gives g = 1. Every d ≥ Q^{1/3} satisfies log d ≫ log τ(M²) (I8), even though M itself can be larger than d.

**Moment bound, non-square d. Proved, given Li Prop 8.4.**
Li's Prop 8.4 is the erratum-corrected Henriot bound for primitive, irreducible Q with no fixed prime divisor. With ρ̆/(aκ) ≤ ρ/a, as stated in Li, it gives
Σ τ(|Q(t)|)² ≪ T·∏_{p≤T}(1 − ρ(p)/p)·Σ_{a<T} τ(a)²ρ(a)/a, uniformly in the range I9.
- For p ∤ 2dMg we have ρ(p^ν) ≤ 2, because t ↦ c + Mt is invertible mod p. So the Euler factor is (1 − ρ/p)(1 + 4ρ/p + O(p^{−2})) ≤ 1 + 6/p + O(p^{−2}).
- For p | M with p ∤ g there are no roots.
- For the K primes p | g, each p ≥ Q, so each factor is 1 + O(p^{−1/2}).
- For p | 2d, Li's Lemma 8.5 analysis gives the factor 𝔇_C(d) = ∏_{p|2d}(1 + 1/p)^C ≪ (log log X)^C.
- Total: E_t[τ(f/g)²] ≪ (log X)^6·(log log X)^{O(1)}. **No L-function is used** (this replaces v1's L(1, χ_d) step). Combined with the content bounds, this gives I6.

**Moment bound, square d = u². Proved, given Shiu 1980.**
f = L₁L₂ with L_± = J₀ + i ± u + Mt, so τ(f)² ≤ (τ(L₁)⁴ + τ(L₂)⁴)/2.
- Divide each L by g_± = ∏_{q | J₀+i±u} q^{min(v_q, ℓ_q)}. What remains is an arithmetic progression whose residue is coprime to its modulus.
- Shiu's theorem with f = τ⁴ (f(p) = 16) and modulus ≤ M = T^{o(1)} gives E_t[τ(L/g_±)⁴] ≪ (M/φ(M))·(log X)^{15} ≪ (log X)^{15}.
- The g_± factors are handled as in the content step. Summing (log X)^{15}/u⁴ over u > D₁^{1/2} gives I7.

So E_t[number of feeders in the block] → 0, and some t in (T, 2T] has none. ∎

## 7. Audit points still open (for an expert)

1. **The normalisation ρ̆_Q(a)/(aκ(a)) ≤ ρ_Q(a)/a**, as Li states it. Check it against Henriot's 2014 erratum, eq. (0·2).
2. **Li Prop 8.4's hypotheses** (primitive, irreducible, no fixed prime divisor) **for f/g**, where the leading coefficient M²/g is X^{o(1)}.
3. **Shiu's theorem with modulus M = T^{o(1)}**, including the factor M/φ(M).

## 8. Evidence (Observed)

99.77% of 38,964 feeder offsets (j ∈ [5·10⁵, 5.4·10⁵]) are 5-smooth (data/feeders/feeder_offsets_5e5_5.4e5.txt).

## 9. Change log from v1 (reviews of 2026-12-20, relayed by Jordan)

| review point | verdict | change |
|---|---|---|
| Cite Henriot's 2014 erratum (New Theorem 5) | correct | Now cite Li Prop 8.4, which is erratum-corrected |
| Treat square d separately | correct | §6, via Shiu; A raised from 9 to 12 |
| Drop L(1, χ_d) | correct (simpler) | Trivial bound ρ ≤ 2 gives (log)^6 |
| Siegel–Walfisz count is missing φ(4d) | correct | I1 |
| The content τ(g_d)² can blow up for d ∈ (D₀, M) | does not apply here | It applies when Q is polylogarithmic. Here Q = e^{(log X)^{1/2}}: decoupling covers d < Q^{1/3}, and I8 covers the rest |
| Regime 2 breaks at r \| M | does not apply here | Needs b ≤ ℓ − 1, but b ≥ y > ℓ (I3) |
| Linnik is needed for the q's | does not apply here | That is for primes ≡ 1 mod a primorial. Here each q only needs (d/q) = 1, a condition mod 4d ≤ (log Q)^{24} |
| Lean alignment | checked | §1 |
| Use a branch | done | branch `b2-audit` |
