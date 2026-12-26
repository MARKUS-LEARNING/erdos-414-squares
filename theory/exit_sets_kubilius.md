# Lower bounds at the K log K scale with explicit log log losses (2026-12-22)

**Status: Proved (informal), candidate.** Not expert-reviewed. Sharpens Theorem 3 of `exit_sets_note.md` (frozen) and adds a lower bound for Σa_k. Written in the thread "Review all work, pursue a breakthrough".

| | Statement | Before | Now |
|---|---|---|---|
| Thm 3′ | Σ_{k≤K} \|E_k\| ≫ K log K / (log log K)^{3/2} | K(log K)^{1−o(1)} (Thm 3) | explicit loss (log log K)^{3/2} |
| Thm 5 | Σ_{k≤K} a_k ≫ K log K / log log K | K(log K)^{1−o(1)} (via \|E_k\| ≤ a_k) | explicit loss log log K |
| Cor | K log K / log log K ≪ Σa_k ≪ K log K · log log K | | with Thm 4′ (`active_deficits_loglog.md`) |
| Thm 3″ (addendum 2026-12-25) | Σ_{k≤K} \|E_k\| ≫ K log K / log log K | Thm 3′ | removes the √(log log K) block ceiling |

So the true order of Li's active-deficit moment A(K) = Σa_k is now pinned to within a factor (log log K)² (both bounds Proved (informal), candidate). Li (2606.17926) proved K ≪ A(K) ≪ K(log K)³.

## Idea in one paragraph
Theorem 3 lost (log K)^{o(1)} because it only knew the distribution of ω* (simple primes of k² − j) at the exponential scale: tilted moments at *real* y. Here we compare with the independent (Kubilius) model at *complex* w on the circle |w| = 2. Cauchy's formula then gives the probability of each single value of ω*, with an error 2^{−V}(log K)^{−10}. The model is a sum of independent Bernoulli variables, where a local limit theorem is elementary. The price is a smaller prime range, z = K^{1/(C log log K)}, so the model mean is log log z = log log K − log log log K − O(1), which costs one factor log log K.

## Notation
- L = log log K, C₁ a large absolute constant (below), z = K^{1/(C₁L)}.
- For j ≥ 1: P_j = odd primes p ≤ z with p ∤ j; δ_p = (1 + (j/p))(p − 1)/p² (Legendre symbol).
- X_j(k) = ω*_j(k) = #{p ∈ P_j : p ∥ k² − j}, with k uniform on [1, K].
- S_j = Σ_{p∈P_j} B_p, the B_p independent Bernoulli(δ_p). M_j(w) = E w^{S_j} = ∏_{p∈P_j}(1 + (w − 1)δ_p).
- Lemma F (`exit_sets_note.md` §4): E_k τ(k² − j)⁴ ≪ (log K)^{C_F} j^{o(1)}, C_F = 2^{33}. We take C₁ = 4C_F + 200.

## Lemma L (comparison with the model, complex tilt)
Uniformly for 1 ≤ j ≤ (log K)² and complex |w| = 2: |E_k w^{X_j} − M_j(w)| ≪ (log K)^{−10}. Consequently, for every V ≥ 0,

  |P(X_j = V) − P(S_j = V)| ≪ 2^{−V}(log K)^{−10},  |P(X_j ≥ V) − P(S_j ≥ V)| ≪ 2^{1−V}(log K)^{−10}.

*Proof.* Let S(k) be the set of p ∈ P_j with p ∥ k² − j, s(k) = ∏_{p∈S(k)} p, and G = {s(k) ≤ K^{1/4}}. For T ⊆ P_j write e = ∏T. Then w^{X} = Σ_{T⊆S(k)} (w − 1)^{|T|}, and |w − 1| ≤ 3.
1. *On G* every T ⊆ S(k) has e ≤ K^{1/4}. So E[w^X 1_G] = Σ_{e≤K^{1/4}} (w−1)^{|T|}P(T ⊆ S) − Σ_{e≤K^{1/4}}(w−1)^{|T|}P(T ⊆ S, not G).
2. *First sum.* By (2.1) of `exit_sets_note.md` (Formalized: PeriodCount, Window), P(T ⊆ S) = δ_T + θ·2^{|T|}e/K. The error totals ≤ K^{−3/4}Σ_{e≤K^{1/4}}6^{ω(e)} ≤ K^{−1/2+o(1)}. The missing terms of M_j(w) satisfy, by Rankin with σ = 1/log z,
   |Σ_{e>K^{1/4}}(w−1)^{|T|}δ_T| ≤ K^{−σ/4}∏_{p≤z}(1 + 3δ_p p^σ) ≪ (log K)^{−C₁/4}(log z)^{6e}.
3. *Second sum and the off-G part.* Both are at most E[Σ_{T⊆S(k)}3^{|T|}1_{not G}] = E[4^X 1_{not G}] ≤ (E 16^X)^{1/2}P(not G)^{1/2}. Since τ(k² − j) ≥ 2^X, 16^X ≤ τ⁴, so E 16^X ≪ (log K)^{C_F + 1} by Lemma F.
4. *P(not G).* Off G, s(k) has a divisor e ∈ (K^{1/4}/z, K^{1/4}] all of whose primes are simple (greedy, primes ≤ z). By (2.1) and Rankin (σ = 1/log z),
   P(not G) ≤ (K^{1/4}/z)^{−σ}∏(1 + δ_p p^σ) + K^{−1}Σ_{e≤K^{1/4}}2^{ω(e)}e ≪ (log K)^{−C₁/4}(log z)^{2e} + K^{−1/2}log K.
5. With C₁ = 4C_F + 200, steps 2–4 total ≪ (log K)^{−10} (step 3: exponent (C_F+1)/2 − C₁/8 + e < −10). Cauchy's formula on |w| = 2 gives the pointwise statement; summing the geometric series gives the tail statement. ∎

*Remark (prior art for the method).* Comparing (ν_p(h(n)))_{p≤y} with independent variables is the Kubilius model. Gorodetsky, *A Kubilius model for sieve-theoretic sequences* (arXiv 2608.14190, Thm 2.3, Cor 2.5), bounds the total-variation distance for polynomial values h(n), with constants depending on h through κ and B; for h = n² − j one can take κ = 2 uniformly. That would also give Lemma L (in total variation, which suffices below) and allow z = K^{c log L/L}, improving both theorems by a factor log log log K. We have not checked his constants line by line, so the proof above uses only our own lemmas.

## Lemma M (the model; elementary)
Let Q_j be the 2-tilt of S_j: Q_j(m) = 2^m P(S_j = m)/M_j(2). It is again a sum of independent Bernoulli(q_p), q_p = 2δ_p/(1 + δ_p), with mean m_j and variance σ_j² = Σq_p(1 − q_p). Then
1. P(S_j ≥ V) = M_j(2)·E_{Q_j}[2^{−S}1{S≥V}] ≥ M_j(2)2^{−V}Q_j(V).
2. If σ_j ≥ σ₀ (an absolute constant), then Q_j(m) ≥ c/σ_j for every integer m with |m − m_j| ≤ 2σ_j.

*Proof of 2.* A sum of independent Bernoulli variables has a log-concave, hence unimodal, mass function, and its mode is within 1 of its mean (Darroch 1964). Berry–Esseen (third moment ≤ σ_j²) gives Q_j([m_j + 2σ_j, m_j + 3σ_j]) ≥ 0.01 once σ_j ≥ σ₀, so some point there has mass ≥ 0.01/(σ_j + 1). By unimodality every point between the mode and that point has at least that mass; the same on the left. ∎

## Lemma Λ (good shifts are a positive proportion; uses Siegel–Walfisz)
There are absolute A₀, c₀ > 0 such that for N ≥ N₀ and log z ≥ (8N)^{1/3}, at least c₀N integers j ∈ [N, 2N) are *good*: j is not a square, Σ_{p|j}1/p ≤ A₀, and |Σ_{p≤z, p odd}(j/p)/p| ≤ A₀.

*Proof.*
1. For odd n, j ↦ (j/n) is a character mod n, non-principal unless n is a square; for fixed non-square j, n ↦ (j/n)1[n odd] is a non-principal character mod 8j (quadratic reciprocity). For non-square j put L̃_j = Σ_{n odd}(j/n)/n = ∏_{p odd}(1 − (j/p)/p)^{−1} > 0. Squares j are excluded from all averages below; there are O(√N) of them.
2. *Moments.* Truncate at X = N^{0.9} (Pólya–Vinogradov in n: tail ≪ √j log j/X). Average over j ∈ [N, 2N): square n = m² give Σ_{m odd}φ(m)/m³·(1 + o(1)) =: c₁ ≥ 1; non-square n give ≪ Σ_{n≤X}√n log n/(nN) = o(1) (Pólya–Vinogradov in j). So avg L̃_j = c₁ + o(1). The same with n₁n₂ gives avg L̃_j² ≤ C₂ (square products: Σ_m τ(m²)/m² < ∞; the rest ≪ X log X/N = o(1)).
3. Paley–Zygmund (valid because L̃_j > 0): ≥ N/(4C₂) of the j have L̃_j ≥ c₁/2 ≥ 1/2. Chebyshev: ≤ C₂N/A² have L̃_j > A. Markov: avg Σ_{p|j}1/p = O(1). Squares: O(√N). Choosing A₀ large leaves ≥ N/(8C₂) good-candidate j.
4. For non-square j, log L̃_j = Σ_{p odd}(j/p)/p + O(1) (Euler product at s = 1; Known), and |Σ_{p>z}(j/p)/p| = O(1) by Siegel–Walfisz, since the conductor is ≤ 4j ≤ 8N ≤ (log z)^3, inside the Siegel–Walfisz range. Hence |Σ_{p≤z}(j/p)/p| ≤ log(2A) + O(1). ∎

**Good j are typical.** For good j, Mertens gives log M_j(2) = Σ_{p∈P_j}log(1 + δ_p) = log log z + O(A₀), m_j = 2 log log z + O(A₀), σ_j² = 2 log log z + O(A₀).

## Theorem 5 (Proved (informal), candidate): Σ_{k≤K} a_k ≫ K log K / log log K
*Proof.*
1. Put ℓ = log log z, σ* = √ℓ, I = {V : |V − 2ℓ| ≤ σ*}, B_V = [2^{V−1}, 2^V). Every j ∈ B_V with V ∈ I has j ≤ (log z)^{1.39}2^{σ*} ≤ (log K)².
2. For k > (log K)²: if j ∈ B_V and X_j(k) ≥ V, then τ(k² − j) ≥ 2^{X_j} ≥ 2^V > j and j ≤ 2k − 2, so j is active. Hence a_k ≥ Σ_{V∈I}#{j ∈ B_V : X_j(k) ≥ V}.
3. Take expectations and apply Lemma L: E a_k ≥ Σ_{V∈I}Σ_{j∈B_V}P(S_j ≥ V) − O(|I|(log K)^{−10}).
4. For good j ∈ B_V (Lemma Λ with N = 2^{V−1} ≤ (log K)²; log z = log K/(C₁L) ≥ (8N)^{1/3}): |V − m_j| ≤ σ* + O(A₀) ≤ 2σ_j, so by Lemma M, P(S_j ≥ V) ≥ c M_j(2)2^{−V}/σ_j ≫ log z·2^{−V}/√ℓ.
5. Summing over the ≥ c₀2^{V−1} good j ∈ B_V gives ≫ log z/√ℓ for each V ∈ I; summing over the |I| ≍ √ℓ values of V gives E a_k ≫ log z = log K/(C₁L). ∎

## Theorem 3′ (Proved (informal), candidate): Σ_{k≤K}|E_k| ≫ K log K / (log log K)^{3/2}
*Proof.* Take the single block V = ⌊2ℓ⌋ and S = {j < 2^V : X_j(k) ≥ V}. Lemmas A and B (Formalized, `ExitSets.lean`) give |E_k| ≥ |S| for k > 2^V. Steps 3–4 above give E|S| ≥ Σ_{j∈B_V, good}P(S_j ≥ V) − O((log K)^{−10}) ≫ log z/√ℓ ≍ log K/L^{3/2}. ∎

## Self-audit (where to look hardest)
1. **Lemma L, step 3.** The bound |Σ_{T⊆S(k), e≤K^{1/4}}(w−1)^{|T|}1_{not G}| ≤ 4^{X} uses only |w − 1| ≤ 3 and Σ_{T⊆S}3^{|T|} = 4^{|S|}. Lemma F is needed uniformly in j ≤ (log K)², which `exit_sets_note.md` §4 provides (j^{o(1)}).
2. **Lemma Λ, step 4.** Uses Siegel–Walfisz, so the implied constants are ineffective, as in Theorems 3 and 4′. (A Siegel zero would affect only j with one fixed squarefree kernel, O(√N) of them, so an effective version via Page's theorem looks possible; not checked.)
3. **Lemma M.** Darroch's mode theorem and Berry–Esseen are Known; uniformity in j holds because the constants are absolute.
4. **The Lemma-B ceiling.** Lemma B counts distinct overshoots inside one 2-adic block, and one block carries only a 1/√ℓ share of the tilted mass. So this mechanism cannot give more than K log K/√(log log K) for Σ|E_k|. Reaching K log K needs control of overshoot collisions across blocks. Data: Σ|E_k|/Σa_k = 0.81, 0.82, 0.83, 0.83 at K = 10³, 5·10³, 10⁴, 2·10⁴ (`data/annular/exitsets_k20000.txt`), which suggests Σ|E_k| ≍ K log K is true (Conjectured).
5. **Not claimed.** Σa_k ≍ K log K is not claimed: the gap is (log log K)². The lower loss is the prime range z; the upper loss is the harmonic sum in Theorem 4′.

## Novelty
We did not find Theorems 5 or 3′ in Li 2606.17926, Mian–Siddique 2609.22298, trureturing#25602, or by web search. The comparison method is classical (Kubilius; Tenenbaum; for polynomial values Gorodetsky 2608.14190, found in this session and credited above). Only "we did not find it".

## Self-audit, 2026-12-25 (before merge)
A second pass trying to break the proofs. Repairs made in place (file not yet merged):
1. C₁ = 4C_F + 100 left step 3 of Lemma L at (log K)^{−9.3}, short of the stated (log K)^{−10}; now C₁ = 4C_F + 200. Harmless.
2. Lemma Λ: L̃_j is only defined (and positive) for non-square j; Paley–Zygmund needs positivity. Now stated; squares are O(√N) and excluded. The character n ↦ (j/n) is mod 8j, not 4j, when j is even. Harmless.
3. Checked and found sound: the greedy divisor in step 4; the R_T endpoint (2.1); Cauchy's formula bound; Darroch + Berry–Esseen in Lemma M; the moment computations of Lemma Λ (PV in n for truncation, PV in j for averaging, X = N^{0.9}); the small-k cut in Theorem 5; τ ≥ 2^{X}.
4. Literature (searched again 2026-12-25: Li 2606.17926 html, web): Li proves only linear lower bounds (Prop 7.5: Σa_k ≥ 3K, Σ|E_k| ≥ 9K/4). We did not find a superlinear lower bound elsewhere.

## Addendum 2026-12-25: Theorem 3″, Σ|E_k| ≫ K log K / log log K (Proved (informal), candidate)

This removes the √(log log K) "Lemma-B ceiling" of Theorem 3′ by using *all* blocks V ∈ I and controlling repeated overshoots across blocks. With Theorem 4′: K log K/log log K ≪ Σ|E_k| ≤ Σa_k ≪ K log K·log log K.

Throughout, C₁ is replaced by C₁′ = 2^{70} (needed for the eighth moment below); Theorem 5's proof works for any C₁ ≥ 4C_F + 200, so it is unchanged.

**Lemma C (cross-block collisions are 2-adically rigid; elementary).** Let j ∈ B_V and j′ ∈ B_{V′} with V′ < V, and suppose 2^V | τ(k² − j) and 2^{V′} | τ(k² − j′). If τ(k² − j) − j = τ(k² − j′) − j′, then j′ = j mod 2^{V′}.
*Proof.* Reduce the equality mod 2^{V′}: −j ≡ −j′. Since 0 < j′ < 2^{V′}, j′ is the least positive residue of j. ∎
(**Formalized:** `overshoot_cross_block`, `overshoot_same_block` in `lean/E414/BlockCollision.lean`, standard axioms. Checked numerically: 150 random k ∈ [10⁴, 2·10⁴], all j ≤ 1023 with ω* ≥ V(j) (all odd simple primes): 493 elements, 25 equal-overshoot pairs, all cross-block, all obeying Lemma C, 0 violations. Exploratory, sympy.)

**Lemma L2 (joint upper moment).** For non-square 1 ≤ j′ < j ≤ (log K)²,
  E_k[2^{X_j + X_{j′}}] ≪ M_j(2)M_{j′}(2)∏_{p | j−j′}(1 + 2/p) + (log K)^{−10}.
*Proof.* As Lemma L with w = 2 for the pair. Expand 2^{X_j+X_{j′}} = Σ_{T⊆S_j(k), T′⊆S_{j′}(k)} 1. A prime in T ∩ T′ must divide j − j′ (if p ∤ j − j′, k² ≡ j and k² ≡ j′ mod p are incompatible). The CRT density of {T ⊆ S_j, T′ ⊆ S_{j′}} is ≤ ∏_{T∖T′}δ_p(j)∏_{T′∖T}δ_p(j′)∏_{T∩T′}(2/p), and summing gives ≤ ∏_{p∤j−j′}(1 + δ_p(j) + δ_p(j′))∏_{p|j−j′}(1 + δ_p(j) + δ_p(j′) + 2/p) ≤ M_j(2)M_{j′}(2)∏_{p|j−j′}(1 + 2/p). The period count for a pair is ≤ 4^{|T|+|T′|}ee′ (two residues per p and condition, mod p²), so the split at G = {s_j s_{j′} ≤ K^{1/4}} works as before. Off G, Cauchy–Schwarz needs E[τ(k²−j)⁸] ≪ (log K)^{2^{65}}j^{o(1)}: Lemma F's proof with Landreau to the 8th power (τ⁸ ≤ 64⁸τ(e)^{64}, then τ(e)^{65} ≤ τ_{2^{65}}(e)). P(not G) ≤ 2 max P(s > K^{1/8}) ≪ (log K)^{−C₁′/8+O(1)}. ∎

**Size of M_j(2) for every non-square j** (not only good j): M_j(2) ≪ log z·exp(Σ_{p≤z}(j/p)/p) ≪ log z·L(1, χ_j)·O(1) ≪ log z·log j (Siegel–Walfisz for the tail p > z, and L(1, χ) ≪ log q). Square j are excluded from S below.

**Proof of Theorem 3″.**
1. Let S(k) = {non-square j : j ∈ B_V for some V ∈ I, X_j(k) ≥ V}. For j ∈ S, Lemma A gives 2^{V(j)} | τ(k² − j) > j, so j is active (k > (log K)²).
2. By Lemma B, equal overshoots never occur inside one block. By Lemma C, an equal-overshoot pair across blocks V′ < V is (j, j mod 2^{V′}). So the overshoot map on S has image of size ≥ |S| − P(k)**Formalized** (`card_le_overshoots_add_collisions`, CollisionCount.lean, 2026-12-26). , where P(k) = #{(j, V′) : j ∈ S, V′ ∈ I, V′ < V(j), j mod 2^{V′} ∈ S ∩ B_{V′}} (each component of the collision graph with c vertices has ≥ c − 1 edges).
3. E|S| ≫ log z: this is steps 3–5 of Theorem 5 (only good, hence non-square, j were used).
4. E P(k) ≤ Σ_{V∈I}Σ_{V′<V, V′∈I}Σ_{j∈B_V} P(X_j ≥ V, X_{j′} ≥ V′) with j′ = j mod 2^{V′}. By Markov and Lemma L2, each term is ≪ 2^{−V−V′}(log z·L)²·(log log K)². The j-sum has 2^{V−1} terms; the V′-sum is ≪ 2^{−min I}; |I| ≪ √ℓ. Total ≪ (log z)²L⁴·2^{−(2ℓ−√ℓ)}√ℓ = (log z)^{2 − 2log 2 + o(1)} = (log z)^{0.614+o(1)}.
5. Hence E|E_k| ≥ E|S| − E P(k) ≫ log z = log K/(C₁′L). ∎

**Where Conjecture E (Σ|E_k| ≥ cΣa_k) gets stuck.** Theorem 3″ and Theorem 5 match at K log K/log log K, but both lose the factor log log K from the prime range z = K^{1/(C L)}, and Theorem 4′ loses another log log K above. Conjecture E itself would need a lower bound for |E_k| comparable to a_k for the *same* k-average, i.e. control of all active j, not only those certified by simple small primes. The obstruction is the large primes of k² − j (between z and K): our method sees them only through crude moments, so it cannot show that most active j are "2-adically certified". Data: in the 150-k check above, S has 493 elements, i.e. 3.3 per k, against mean a_k = 20.6 on k ∈ [10⁴, 2·10⁴) (data/annular/exitsets_k20000.txt). So at this scale the certified j are only about 16% of the active ones, and the method is far from capturing a_k numerically even though it matches its order up to log log K. An honest next target is the constant-level statement Σ|E_k| ≥ cΣa_k restricted to j certified by primes ≤ K^{c}, which needs the Kubilius comparison at fixed u (Gorodetsky's theorem may supply it).

### Self-audit of Theorem 3″ (2026-12-25, second pass)
1. **Lemma C** is a one-line congruence and holds whatever primes certify the blocks. Second, independent program `code/annular/exitsets/p36/collide.c` (C sieve with full factorization; checks Lemma A's 2^V | τ for every element of S and Lemma C for every equal-overshoot pair): k ∈ (10⁴, 2·10⁴]: 33,801 elements, 1,787 pairs; k ∈ (10⁶, 10⁶+2000]: 10,625 elements, 520 pairs; k ∈ (10⁷, 10⁷+500]: 3,149 elements, 138 pairs. **0 violations** in 2,445 pairs. It also reproduces the sympy count (3.38 vs 3.29 elements per k near 1.5·10⁴). Data `data/annular/p36/lemmaC_check.txt`.
2. **Joint moment, simplification.** The eighth moment and C₁′ = 2^{70} are unnecessary: off G, E[4^{X_j}4^{X_{j′}}] ≤ E[τ_j²τ_{j′}²] ≤ (Eτ_j⁴ + Eτ_{j′}⁴)/2 by AM–GM, so Lemma F suffices and C₁ = 4C_F + 200 works throughout. (The earlier version was correct but wasteful.)
3. **Checked and sound:** primes in T ∩ T′ must divide j − j′; their joint density is ≤ 2/p (at most 2p residues mod p² have p | x² − j); the pair period count ≤ 2^{|T∪T′|}lcm(e, e′); the collision-graph bound (components ≥ vertices − edges); the exponent 2 − 2 log 2 < 1 in step 4; squares excluded from S, so the principal-character case never enters L2.
4. **Observed (not used in the proof):** equal-overshoot pairs are 5.3%, 4.9%, 4.4% of |S| at k ≈ 1.5·10⁴, 10⁶, 10⁷, slowly falling as the proof predicts ((log z)^{−0.39} heuristically). The certified share |S|/a_k rises from about 16% to about 18% (k ≈ 10⁷: 6.3 vs mean a_k 35.2).
5. **Literature (searched again 2026-12-25):** no superlinear lower bound for Σ|E_k| found beyond our own repository.
