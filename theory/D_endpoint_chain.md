# Regime 3, written out step by step: exact count → endpoint → product → averaging → sum (2026-12-21)

**Status.**
- Proved (informal). Every counting input is Formalized, and each one is named at the step where it is used.
- Written in response to Jordan's review of 21 Dec, points A, B and C.
- It replaces the short §6.3 of D_proof_v2.md and §3 of D_near_log.md. Those files are frozen; see `corrections/2026-12-21_endpoint-term.md`.
- Not expert-reviewed.

**Setting** (D_proof_v2 §6, D_near_log parameters):
- Fix i < m, an even d > D₁, and x₀ = J₀ + i.
- t ranges over an integer interval I of length T ≥ X^{2/3}, uniformly. Put N(t) = (x₀ + Mt)² − d.
- Only t with N(t) ≥ 1 matter, because a feeder n = J² − d is positive.
- G is the set of chosen CRT primes q with q | x₀² − d. It depends on the class, not on t.
- For q ∈ G, ℓ_q ≥ 1 is the exponent with q^{ℓ_q} ∥ M, and λ_q = ⌊v_q(d)/2⌋.
- Every q ∈ G is odd and q > Q.
- Write N = N₁N₂, where N₁ = ∏_{q∈G} q^{v_q(N)}. Chosen primes outside G never divide N(t).
- Since |N| ≤ 16X², every v_q(N) ≤ V := ⌊log(16X²)/log Q⌋ ≤ 3 log X.

## Step 1. The exact count for one tuple of exponents

Take a tuple w = (w_q)_{q∈G}, put E_w = ∏ q^{w_q}, and g_w = gcd(E_w, M) = ∏ q^{min(w_q, ℓ_q)}. By **`count_interval_le_class`** (Formalized), using ⌊T/(E/g)⌋ ≤ T·g/E:

  #{t ∈ I : E_w | N(t)} ≤ ρ_cl(E_w)·(T·g_w/E_w + 1),

so

  **P_t(E_w | N) ≤ ρ_cl(E_w)·g_w/E_w + ρ_cl(E_w)/T.** (1)

Here ρ_cl(E) = `rhoClass E M x₀ d`. The endpoint term is **ρ_cl(E_w)/T, not 1/T**. That is Jordan's point B.

## Step 2. Splitting into primes

**`rhoClass_mul_le`** (Formalized in `lean/E414/ClassMul.lean`, 21 Dec) gives ρ_cl(E_w) ≤ ∏_q ρ_cl(q^{w_q}). With g_w/E_w = ∏ q^{min(w_q,ℓ_q) − w_q}, (1) becomes

  P_t(E_w | N) ≤ ∏_q a_q(w_q) + (1/T)·∏_q b_q(w_q),

where:
- a_q(w) = ρ_cl(q^w)·q^{min(w,ℓ_q) − w} ≤ **min(1, 2q^{λ_q + ℓ_q − w})**. The 1 comes from **`rhoClass_le`**: ρ_cl(q^w) ≤ q^{w − min(w,ℓ_q)}. The second bound comes from **`rhoClass_le_rho`** plus **`sqrt_count_le_val`**: ρ_cl ≤ ρ_d ≤ 2q^{λ_q}, which needs q odd and d ≠ 0.
- b_q(w) = ρ_cl(q^w) ≤ **2q^{λ_q}**, by the same two lemmas.

## Step 3. Layer cake

- Write (v+1)⁴ = Σ_{w=0}^{v} c_w, with c₀ = 1 and c_w = (w+1)⁴ − w⁴.
- Then τ(N₁)⁴ = ∏_{q∈G} Σ_{w_q=0}^{V} c_{w_q}·1[q^{w_q} | N] = Σ_w (∏_q c_{w_q})·1[E_w | N]. This is a finite sum, since every w_q ≤ V.
- Take E_t and insert Step 2. Since a sum over tuples of products is the product of the sums,

  E_t[τ(N₁)⁴] ≤ ∏_{q∈G} A_q + (1/T)·∏_{q∈G} B_q, with A_q = Σ_{w≤V} c_w a_q(w) and B_q = Σ_{w≤V} c_w b_q(w). (2)

**Bounding A_q.** Put u = λ_q + ℓ_q.
- The terms with w ≤ u+1 sum to (u+2)⁴.
- For w = u + j with j ≥ 2, use c_w ≤ (u+j+1)⁴ ≤ (u+2)⁴j⁴ and a_q ≤ 2q^{−j}. So the tail is ≤ 2(u+2)⁴ Σ_{j≥2} j⁴q^{−j} ≤ (u+2)⁴·100/Q².
- So **A_q ≤ 2(λ_q + ℓ_q + 2)⁴**. This is v2's factor, and it is now actually proved: the class restriction is in Lean.

**Bounding B_q.** B_q ≤ 2q^{λ_q} Σ_{w≤V} c_w = 2(V+1)⁴q^{λ_q} ≤ (3 log X)⁵·q^{λ_q} for X large.

**Collecting.** ∏_{q∈G} q^{λ_q} ≤ ∏_{q|d} q^{v_q(d)/2} = d^{1/2}. Hence

  **E_t[τ(N₁)⁴] ≤ Γ + d^{1/2}·Γ′/T,** where Γ = ∏_{q∈G} 2(λ_q+ℓ_q+2)⁴ and Γ′ = ∏_{q∈G} (3 log X)⁵. (3)

- λ_q ≤ log(16X²)/(2 log Q) and ℓ_q ≤ (2K₀+1)L.
- So both factors are ≤ 1 + B* with **B* = (3 log X)⁵** for X large.

## Step 4. Cauchy–Schwarz, and averaging over prime choices

- Markov gives P_t(τ(N) = d) ≤ E[τ(N)²]/d². Since gcd(N₁, N₂) = 1, Cauchy–Schwarz gives
  P_t(τ(N) = d) ≤ (E τ(N₁)⁴)^{1/2}(E τ(N₂)⁴)^{1/2}/d².
- From (3), using √(x+y) ≤ √x + √y and Γ, Γ′ ≥ 1:
  (E τ(N₁)⁴)^{1/2} ≤ Γ + d^{1/4}Γ′T^{−1/2}.
- From D_proof_v2 §6.2: (E τ(N₂)⁴)^{1/2} ≤ C(log X)^{2^{32}}·d^{o(1)} + X^{1/4+o(1)}T^{−1/2}. The d^{o(1)} is ∏_{p|2d} C(v_p(d)+3)^{33} ≤ exp(O(log d/log log d)), uniformly in d.
- Each q ∈ G is q_π for exactly one kill π, and q_π | W_π(i, d) (D_proof_v2 §6.4 and F6/F5). Hence, for every choice σ,
  Γ_{i,d}(σ), Γ′_{i,d}(σ) ≤ ∏_π (1 + B*·1[q_π | W_π(i,d)]).
- **Exceptional pairs W_π = 0.**
  - Non-square π would need d = d′ ≤ D₁ < d, which is impossible.
  - For diagonal π, (i, d) is killed for every t by F5, so it contributes 0.
- Otherwise 0 < |W_π| ≤ d³ ≤ Q^k, with k = ⌈3 log(16X²)/log Q⌉ ≤ log X.
- **Averaging.** Apply **`exists_good_choice_sum`** (Formalized) *once*, to two families of targets (i, d):
  - *main* targets with weight ω_{i,d} = C(log X)^{2^{32}} d^{−2+o(1)};
  - *endpoint* targets with weight ω′_{i,d} = C(log X)^{2^{32}} d^{−7/4+o(1)} T^{−1/2}.
- The prime sets E_π are disjoint, each of size R = ⌈Q/(18𝒦)⌉. By F12 each nonzero W_π has fewer than k prime factors ≥ Q, so P(q_π | W_π) ≤ k/R.
- So there is one choice σ with
  Σ ω Γ + Σ ω′ Γ′ ≤ (Σ ω + Σ ω′)·exp(𝒦B*k/R) = (Σ ω + Σ ω′)·exp(18𝒦²B*k/Q).
- With 𝒦 ≤ (log X)^{1+o(1)}, B* = (3 log X)⁵, k ≤ log X and Q = (log X)^{K₀+10}, the exponent is (log X)^{8+o(1)−K₀−10} → 0.

## Step 5. Summing over all positions and offsets

For this σ, the sum over i < m and d > D₁ (with d ≤ 16X²) has four pieces:

- **Main:** Σ ω Γ ≤ (1 + o(1))·C m (log X)^{2^{32}} Σ_{d>D₁} d^{−2+o(1)} = m (log X)^{2^{32}} D₁^{−1+o(1)} → 0, since K₀ > 2^{32} + 2.
- **Endpoint:** Σ ω′ Γ′ ≤ (1 + o(1))·C m (log X)^{2^{32}} T^{−1/2} Σ_d d^{−7/4+o(1)} ≤ X^{−1/3+o(1)} → 0, since T ≥ X^{2/3}.
- **N₂ error cross terms:** the X^{1/4+o(1)}T^{−1/2} part, multiplied by (E τ(N₁)⁴)^{1/2} ≤ Γ + d^{1/4}Γ′T^{−1/2}, goes into the same averaging with weights d^{−2}X^{1/4+o(1)}T^{−1/2}. Its total is ≤ m X^{1/4−1/3+o(1)} → 0.
- **Exceptional pairs:** 0.

So Regime 3 contributes o(1) for the chosen σ. The endpoint term, as Jordan asked, is carried through every step: it costs a factor d^{1/4}T^{−1/2}, which the d-sum and T ≥ X^{2/3} absorb.

## Step 6. Lemma P′, uniform version (Jordan's point C)

**Lemma P′.** There is an absolute Q₀ such that for Q ≥ Q₀ and every non-square a with 2 ≤ a ≤ Q, at least Q/9 primes p ∈ (Q, Q⁴] satisfy (a/p) = 1.

The near-log proof uses a = d′ ≤ D₁ = (log X)^{K₀} ≤ Q, and a = 2. Both are covered with no dependence on K₀. The earlier hypothesis a ≤ (log Q)^C in D_proof_v2 §1.3 was stronger than needed, and it was **not** met by the near-log parameters, where a can be about Q^{K₀/(K₀+10)}. Lemma P′ fixes that mismatch.

*Proof, with every error term written out.* Put N = Q² and S = Σ_{√(2a)<n≤N} log(n² − a).

0. **Lower bound.** n² − a ≥ n²/2 gives S ≥ 2 log N! − 2 log⌈√(2a)⌉! − N log 2 ≥ 4N log Q − 3N. The term √(2a)·log(2a) ≤ 2Q^{1/2} log Q is o(N).
1. **Odd p ≤ Q with p ∤ a.** By `sqrt_count_le_val` with v = 0, ρ(p^ν) ≤ 2. Contribution ≤ Σ_{p≤Q} log p Σ_{ν≤4 log_p Q} 2(N/p^ν + 1) ≤ 2N Σ_{p≤Q} log p/(p−1) + 8π(Q)·log Q ≤ 2N log Q + O(N), by Mertens.
2. **Odd p | a.** Let v = v_p(a).
   - For ν ≤ v, `sqrt_count_le` gives ρ(p^ν) ≤ 2p^{⌊ν/2⌋}.
   - For ν > v, `sqrt_count_le_val` gives ρ(p^ν) ≤ 2p^{⌊v/2⌋}.
   - So Σ_ν ρ(p^ν)/p^ν ≤ 2Σ_{ν≥1} p^{−⌈ν/2⌉} + 2p^{⌊v/2⌋}Σ_{ν>v} p^{−ν} ≤ 10/p.
   - The endpoint part is Σ_ν ρ(p^ν) ≤ (4 log_p Q + 1)·2p^{v/2}.
   - Summing over p | a: ≤ 10N Σ_{p|a} log p/p + 10 log Q·√a·ω(a) ≤ 10N·(log log a + O(1)) + O(Q^{1/2}(log Q)²). By ω(a) ≤ log₂ a, this is **O(N log log Q) = o(N log Q)**, with absolute constants.
3. **p = 2 (stated explicitly, as Jordan asked).**
   - Main part: `sqrt_count_le` holds for every prime, including 2, and gives ρ(2^ν) ≤ 2·2^{⌊ν/2⌋}. So Σ_ν ρ(2^ν)/2^ν ≤ 2Σ_ν 2^{−⌈ν/2⌉} ≤ 4, a contribution ≤ 4N log 2.
   - Endpoint part: this needs ρ(2^ν) ≤ 4·2^{⌊v₂(a)/2⌋}, which is Proved (informal) here. Below.
   - **Proof of the 2-adic bound.** If ν ≤ v, roots satisfy y² ≡ 0 (mod 2^ν), so ρ = 2^{⌊ν/2⌋} ≤ 2^{⌊v/2⌋}. If ν > v and y² ≡ a (mod 2^ν), then v₂(y²) = v, so v is even and y = 2^{v/2}y′ with y′ odd. Then y′² ≡ a/2^v (mod 2^{ν−v}), which has ≤ 4 solutions y′ mod 2^{ν−v}. Each lifts to 2^{v/2} values of y mod 2^ν.
   - **Check (Observed):** exhaustive for ν ≤ 18 and 1 ≤ a < 2²⁰ in C, and for ν ≤ 11, a < 4096 in Python. Zero violations, and the maximum ratio is exactly 1, so the bound is sharp.
   - So the endpoint part is ≤ (4 log₂ Q + 1)·4√a·log 2 = O(Q^{1/2} log Q).
4. **p > Q with ν ≥ 2.** The contribution is ≤ 4N Σ_{p>Q} log p/p² + 2Σ_{ν≥2} θ(N^{2/ν}) = O(N), by Chebyshev.
5. **What is left.** p ∈ (Q, Q⁴] with ν = 1 carry ≥ (2 − o(1))N log Q.
   - Every such p is odd and p ∤ a, because a ≤ Q < p. So p | n² − a forces (a/p) = 1.
   - Each such p contributes ≤ log(Q⁴)·2(N/p + 1) ≤ 9N log Q/Q.
   - So there are at least (2 − o(1))Q/9 ≥ Q/9 such primes.

Every o(·) above depends only on Q, so Q₀ is absolute. ∎

## What is still informal

- **Steps 3–5:** algebra and sums. Short, but not in Lean.
- **The 2-adic root bound:** elementary, and checked exhaustively, but not in Lean.
- **Lemma P′'s analytic inputs:** Mertens, Chebyshev and Stirling. These are textbook.
- **The modulus size:** Lemma S plus §4 of D_near_log.

These remain the expert checklist, together with D_proof_v2 §8.
