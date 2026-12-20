# Depth d(k) ≥ log k · exp(−A·log log k / log log log k) infinitely often (candidate)

**Status: Proved (informal), candidate.** Date 2026-12-20.
- Builds on theory/D_proof_v2.md, with the correction corrections/2026-12-20_v2-layer-cake.md.
- Not expert-reviewed. Do not announce.

**Theorem R′.** There is an absolute A > 0 such that for all large X, some J ∈ [X, 3X] has J², …, (J+m−1)² all feederless, with

m = ⌊log X · exp(−A·L/log L)⌋, L = log log X.

**Corollary D′.** d(k) ≥ log k·exp(−A log log k/log log log k) = (log k)^{1−o(1)} for infinitely many k.
- The heuristic order is ≍ log k: observed run lengths are geometric with ratio about 1/3.
- So the loss is now only a factor (log k)^{o(1)}.

## 1. The one change: polylogarithmic CRT primes

In v2, Q = exp((log X)^{ε/2}). That size was forced by **Siegel–Walfisz**, whose range needs Q huge compared with the modulus 4d′. v2 §1.3 (Lemma P) replaced Siegel–Walfisz, and Lemma P only needs √a·(log Q)^{O(1)} = o(Q²) and log log a = o(log Q). So we can take

**Q = (log X)^{C}, with C = K₀ + 10, K₀ = 2^{33}, D₁ = (log X)^{K₀}.**

Since log Q = C·L, the modulus is now log M ≍ m·(polylog of L)·exp(O(L/log L)), instead of m·(log X)^{ε/2}. That is the whole gain.

## 2. Every place Q enters, rechecked

| place in v2 | requirement | with Q = (log X)^{K₀+10} |
|---|---|---|
| Lemma P (supply ≥ Q/9 split primes in (Q, Q⁴] for a = d′ ≤ D₁, and a = 2) | √a·(log Q⁴)² = o(Q² log Q), log log a = o(log Q) | √D₁ = (log X)^{K₀/2} ≪ Q² ✓; log log D₁ ≈ log L ≪ C·L ✓ |
| Disjoint prime sets, R = Q/(18𝒦) ≥ 1 | Q ≥ 18𝒦 | 𝒦 ≤ m(log X)^{o(1)} ≤ (log X)^{1+o(1)} ✓ |
| Kills (F4, F5): q odd, q ∤ d, q > 2(√D₁ + m) | Q > 2(√D₁ + log X) | ✓ |
| R2, r = q: q > D₁ ≥ d, ℓ_q < y | Q > D₁ | ✓ (C > K₀) |
| R2, r = q: density summed, 𝒦mD₁·2Q^{−(y−ℓ)} | → 0 | Q^{−(y−ℓ)} ≤ (log X)^{−C} ✓ |
| §6.3 λ_q ≤ log d/log Q | used only inside B | B ≤ (3 log X)⁵ (main and boundary terms) ✓ |
| §6.4 averaging (F12, F13): 𝒦·B·k/R → 0, k = ⌈3 log(max d)/log Q⌉ ≤ log X | 18𝒦²Bk/Q → 0 | 𝒦²Bk ≤ (log X)^{2+5+1+o(1)} ≪ (log X)^{K₀+10} ✓ |
| §6.3 boundary terms (now averaged, see §3) | E_choice ∏_{q∈G}(3 log X)⁵ = 1 + o(1) | the same F13 bound with B′ = (3 log X)⁵ ✓ |
| modulus: T = X/M ≥ X^{2/3} | log M ≤ (1/3) log X | §4 ✓ |

## 3. The layer-cake boundary terms, without "X^{o(1)}"

v2 bounded the boundary terms of §6.3 by (3 log X)^{5|G|}·d^{1/2}/T with |G| ≤ 𝒦, which is X^{o(1)}/T. With Q polylog and m ≍ log X/(log X)^{o(1)}, that pointwise bound (log X)^{5𝒦} is no longer X^{o(1)}. Instead:
- The boundary term is d^{1/2}·∏_{q∈G}(3 log X)⁵/T.
- G ⊆ {q_π : q_π | W_π}, so this is a product of the same shape as Γ.
- Put it into F13 as an extra target, with B′ = (3 log X)⁵ and weight d^{1/2}/T. After averaging it is ≤ (1 + o(1))·d^{1/2}/T.
- Since d ≤ X^{O(1/L)}, the sum over targets is ≤ m·X^{O(1/L)}/T → 0.

All targets go into **one** application of F13 (`exists_good_choice_sum`, Formalized), so a single prime choice handles all of them.

## 4. Modulus size and the choice of m

- 𝒦 ≤ m·(|S_ns| + |U|·|𝓛|).
- Rankin with y = c·log D₁ gives |S_ns|, |U| ≤ Ψ(D₁, y) ≤ exp(c₁·L/log L), with c₁ = c₁(K₀).
- |𝓛| ≤ z ≤ (K₀/2 + 2)L, and every exponent is ≤ (2K₀ + 1)L.

Hence

log M ≤ 𝒦·(2K₀+1)L·log(Q⁴) ≤ m·exp(c₁L/log L)·O_{K₀}(L³).

With m = ⌊log X·exp(−A L/log L)⌋ and A = 2c₁ + 1, this is ≤ log X·exp(−L/log L)·O(L³) = o(log X). So T ≥ X^{2/3} for X large.


## 4a. The smooth-number bound needed in §4 (Proved (informal), elementary)

Rankin's trick with σ = 1/log log x gives only Ψ(x, c log x) ≤ exp(O(log x·log log log x/log log x)). That is enough for v2, but it would put an extra log log L into the exponent of the near-log bound. Lattice-point counting gives the sharp order.

**Lemma S.** For y ≥ 2 and n = π(y):

Ψ(x, y) ≤ (log x + θ(y))^n / (n!·∏_{p≤y} log p).

*Proof.*
- Send each y-smooth k = ∏ p^{a_p} ≤ x to the unit cube ∏_p [a_p, a_p + 1).
- Different k give disjoint cubes.
- Every point u of these cubes satisfies Σ u_p log p ≤ log x + θ(y).
- So the cubes lie in a simplex of volume (log x + θ(y))^n/(n!·∏ log p). ∎

**With y = c·log x** (c fixed; here c = 2/ln 2 relative to log D₁):
- θ(y) ≤ 2y.
- n ≍ y/log y, by Chebyshev.
- log n! ≥ n log n − n.
- Σ_{p≤y} log log p ≥ (n − √y)·(log log y − log 2).

So log Ψ ≤ n·[log((1 + 4c) log x) − log n + 1 − log log y + log 2] + √y·log log y = O_c(n) = O_c(log x/log log x).

In §4, log x = log D₁ = K₀L. This gives |S_ns|, |U| ≤ exp(c₁ L/log L), as used.

**Check (Observed), y = 2 ln x:**

| x | y | n | exact Ψ(x, y) | Lemma S bound |
|---|---|---|---|---|
| 10⁶ | 27.6 | 9 | 11,654 | 3.4·10⁵ |
| 10⁹ | 41.4 | 13 | 467,495 | 9.1·10⁷ |
| 10¹² | 55.3 | 16 | 12,036,382 | 8.3·10⁹ |

The bound holds in every case. The true count is consistent with exp(O(log x/log log x)).

## 5. Regime sums with the larger m (corrected K₀ = 2^{33})

- **R1:** 0.
- **R2:** 8m(log X)^{−K₀/2} + o(1) → 0.
- **R3:** with the d^{1/4} loss from the correction, m·(log X)^{2^{32}}·Σ_{d>D₁} d^{−7/4+o(1)} = m·(log X)^{2^{32} − (3/4)K₀ + o(1)} = m·(log X)^{−2^{31}+o(1)} → 0.
- **Exceptional pairs:** 0, as in v2 §6.4. This holds since P > √D₁ + m, and m ≤ log X keeps z ≍ L.

So the expected number of feeders in the block is o(1). ∎ (informal)

## 6. Self-audit

1. **Is Lemma P really uniform enough?** For each kill we need Q/9 split primes in (Q, Q⁴] for a ≤ (log X)^{K₀}, with Q = (log X)^{K₀+10}. The error terms in the Lemma P proof are O(N log log a) and O(√a(log N)²ω(2a)), against a main term 2N log Q with N = Q² = (log X)^{2K₀+20}. ✓
2. **The point most at risk** is §3: averaging the boundary terms instead of bounding them pointwise. F13 is exactly the statement needed, and it is Formalized.
3. **Rankin's constant c₁ = c₁(K₀)** is huge but fixed. "X large" is astronomically large, which does not matter for "infinitely many k".
4. **What would change our mind:** a step that needs Q ≥ exp((log X)^{δ}) for some δ > 0. We searched v2 for every use of Q (table §2) and found none.

## 7. Novelty

We did not find any lower bound for d(k) of this strength in the sources listed in D_proof_v2 §10.
