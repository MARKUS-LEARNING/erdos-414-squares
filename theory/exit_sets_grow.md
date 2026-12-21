# Li's exit sets grow: |E_k| → ∞ for almost all k (2026-12-21)

**Setting** (Li, arXiv 2606.17926, §7–8).
- The exit set at level k is E_k = {τ(k² − j) − j : 1 ≤ j ≤ 2k − 2, τ(k² − j) ≥ j}.
- Li proves 9K/4 + O(1) ≤ Σ_{k≤K} |E_k| ≪ K(log K)³ (Prop 7.5, Thm 8.3).
- Remark 8.25 says the linear bound Σ|E_k| = O(K) "remains open".
- Remark 8.15 suggests K log K as the natural scale for Σ a_k.

## Prior art (read this first)

The qualitative statement (Theorem 1 below) was **pre-registered by someone else before us**: GitHub issue the-omega-institute/trureturing#25602, by user ElonSG, opened 2 Nov 2026, titled "refute Eric Li's Remark 8.25 linear first-moment bound".
- It gives a proof *outline* using the same 2-adic mechanism, applied to square shifts j = h², where k² − h² = (k − h)(k + h).
- As far as we can see, it says no Lean proof exists and no review has been done.
- We found it only after deriving the argument below; the credit for Theorem 1 belongs there. We could not read any comments (GitHub sign-in wall).

What this note adds, as far as we found:
- a **Formalized** core (Lemmas A and B);
- the quantitative Theorem 2, Σ|E_k| ≥ K(log K)^{log 2 − o(1)};
- the density-one lower normal order |E_k| ≥ (log k)^{log 2 − o(1)};
- data that independently reproduces Mian–Siddique's exit-set measurements.

## Lemmas

**Lemma A (Formalized, `two_pow_dvd_card_divisors`).** If n has V primes p with p ∥ n, then 2^V | τ(n).

**Lemma B (Formalized, `card_le_exitSet`).** Let S ⊆ [1, 2k − 2] be a set of deficits with j < 2^V, k² − j ≠ 0 and 2^V | τ(k² − j) for every j ∈ S. Then |S| ≤ |E_k|.
- *Why:* each j ∈ S is active, since τ ≥ 2^V > j. If two overshoots agree, then j − j′ = τ_j − τ_{j′} ≡ 0 (mod 2^V) with |j − j′| < 2^V, so j = j′.
- `exitSet` in `lean/E414/ExitSets.lean` is Li's definition verbatim. `#eval` gives |E_100| = 7 and |E_315| = 11, matching the C program.

**Lemma C (Turán–Kubilius for p ∥ k² − j; Proved (informal), elementary).**
- *Setup.* Let z = K^{1/10}. P_j is the set of primes p ≤ z with p ∤ 2j. Put ω*_j(k) = #{p ∈ P_j : p ∥ k² − j} and δ_p = ρ_j(p)(p − 1)/p², where ρ_j(p) = 1 + (j/p).
- *Counting.* There are ρ_j(p)(p − 1) classes mod p² with p ∥ k² − j, using ρ_j(p²) = ρ_j(p) by Hensel.
- *Mean.* Σ_{k≤K} 1[p ∥ ·] = Kδ_p + O(p²), and, by CRT mod p²q², pairs give Kδ_pδ_q + O(p²q²).
- *Variance.* Hence Σ_{k≤K} (ω*_j − μ_j)² ≤ Kμ_j + O(z⁶), with μ_j = Σ_{p∈P_j} δ_p.
- *Chebyshev.* #{k ≤ K : ω*_j(k) < μ_j − t} ≤ (Kμ_j + O(K^{0.6}))/t².

**Size of μ_j.** μ_j = log log z + Σ_{p≤z} χ_j(p)/p + O(1 + log log(3j)), where χ_j is the quadratic character (j/·).
- *(a) Fixed non-square j.* Σ_p χ_j(p)/p converges (Known: L(1, χ) ≠ 0, Dirichlet). So μ_j = log log K + O_j(1). For a square j = s², χ_j is principal and μ_j = 2 log log K + O(1).
- *(b) Uniformly for j ≤ log K.* Take log y = (log K)^ε. By Siegel–Walfisz (Known; moduli 4j ≤ (log y)^{2/ε}) and partial summation, |Σ_{y<p≤z} χ_j(p)/p| = O(1). So μ_j ≥ (1 − ε) log log K − O_ε(1).

## Theorem 1 (Proved (informal); prior outline: trureturing#25602)

For every fixed J, #{k ≤ K : |E_k| < J} = o(K). Hence (1/K) Σ_{k≤K} |E_k| → ∞, so **Σ_{k≤K} |E_k| ≠ O(K)**, which settles Li's Remark 8.25 in the negative. The same holds for a_k ≥ |E_k|.

*Proof.*
1. Let V = ⌈log₂(J + 1)⌉. For each j ≤ J, (a) gives μ_j → ∞.
2. By Lemma C with t = μ_j/2, #{k ≤ K : ω*_j(k) < V} = O(K/μ_j) = o(K).
3. Discard these k for all j ≤ J (a finite union, still o(K)), and also discard k ≤ J.
4. For the remaining k, every j ≤ J has ω(k² − j) ≥ ω*_j ≥ V primes to exponent 1. So 2^V | τ(k² − j) by Lemma A.
5. Lemma B with S = [1, J] gives |E_k| ≥ J. ∎

## Theorem 2 (Proved (informal); quantitative)

For every ε > 0 and K large:
- |E_k| ≥ (log K)^{log 2 − ε} for all but o(K) of the k ≤ K, and
- Σ_{k≤K} |E_k| ≥ K(log K)^{log 2 − ε}.

Here log 2 ≈ 0.693. This puts the normal order of log|E_k|/log log k in [log 2, 3], using Li's Cor 8.19 for the upper end.

*Proof.*
1. Let V = ⌊(1 − 3ε) log log K⌋ and J = 2^V − 1 ≤ log K.
2. For j ≤ J, (b) gives μ_j − V ≥ ε log log K for K large. So Lemma C gives P_k(ω*_j < V) ≤ η := O(1/(ε² log log K)).
3. Let S_k = {j ≤ J : ω*_j(k) ≥ V}. Then E_k|S_k| ≥ J(1 − η).
4. Since |S_k| ≤ J, Markov applied to J − |S_k| gives P_k(|S_k| < J/2) ≤ 2η = o(1).
5. By Lemmas A and B, |E_k| ≥ |S_k|, because all deficits in S_k are below 2^V.
6. And J/2 ≥ (log K)^{(1−3ε)log 2}/4. ∎

*Remark.* Pushing V up to about 2μ would need lower bounds for large deviations of ω(k² − j) (Sathe–Selberg type), uniformly in j. Heuristically that gives Σ|E_k| ≫ K log K/√(log log K), close to Li's suggested K log K. Not attempted here.

## Data (Observed, k ≤ 2·10⁴; `code/annular/exitsets/exitset.c`, `data/annular/exitsets_k20000.txt`)

| K | Σa_k/(K ln K) | Σ\|E_k\|/(K ln K) | mean \|E_k\| |
|---|---|---|---|
| 10 | 1.694 | 1.303 | 3.33 |
| 1000 | 1.858 | 1.510 | 10.44 |
| 5000 | 1.903 | 1.564 | 13.32 |
| 20000 | 1.932 | 1.599 | 15.84 |

- The K = 10 and 5000 rows reproduce Mian–Siddique §6 (1.69 → 1.90 and 1.30 → 1.56) **exactly**, with code independent of theirs.
- A sympy re-walk (`divisor_count`) agrees on 548 levels: all k < 400 plus 150 random k ≤ 2·10⁴.
- The 2-adic certificate J*(k) (the largest J with 2^{min v₂ τ} > 2J on [1, J]) satisfies |E_k| ≥ J* at every k ≤ 2·10⁴, as Lemma B requires.
- J* is small at this height: mean 1.85 on [10⁴, 2·10⁴]. That fits a log log growth rate. The mechanism is a proof device, not an explanation of the true size of about 1.6·ln k.

## What would change our mind

- A level set of positive upper density on which |E_k| stays bounded would contradict Theorem 1. The data shows none.
- Theorem 1's only non-elementary input is Dirichlet's L(1, χ) ≠ 0.
- Theorem 2 also uses Siegel–Walfisz, which has ineffective constants.
