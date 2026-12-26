# Conjecture E: where the loss comes from, and a multiplicity route (2026-12-26)

Conjecture E: Σ_{k≤K}|E_k| ≥ c·Σ_{k≤K}a_k for some c > 0. Observed ratio 0.83–0.85 for k ≤ 10⁷.

## 1. The loss, decomposed (Observed; P39 pre-registered and passed at k ≈ 5·10⁵)
The loss a_k − |E_k| counts active deficits whose overshoot o = τ(k² − j) − j repeats.
- **Cross-block, both certified (≈ 36%).** These are pairs (j′, j) with j′ = j mod 2^{v₂(τ_{j′})} (Lemma C).
- **Odd τ-part (≈ 64%).** One deficit has τ(k² − j) with an odd factor, i.e. k² − j has a prime to an even power ≥ 2. Such j are 54–55% of all active deficits, because large τ favours repeated small primes.
- Lemmas B and C force the collisions: in 100% of them min v₂(τ) is below the bit length of the larger j.

## 2. Why the proof method stalls here (Proved (informal) for the certified part; Heuristic for the rest)
- Theorem 3″ counts only deficits certified by V simple primes ≤ z, about 16–18% of the actives.
- The active deficits with an odd τ-part, or certified only through large primes of k² − j, are invisible to the Kubilius comparison. Primes above z are seen only through moments (`route_large_primes.md`).
- So the obstruction is not collisions as such. It is **certification**: the method cannot show that a positive share of actives is controlled.

## 3. A multiplicity route (Conjectured)
Classes of equal overshoot have sizes with a geometric tail, about 0.17 per extra member, and maximum 6 in all data. If Σ_k Σ_o m_o(k)² ≤ C·Σ_k a_k, where m_o(k) is the size of class o, then Cauchy–Schwarz gives Σ|E_k| ≥ (Σa_k)²/Σ_k Σ_o m_o² ≥ Σa_k / C, which is Conjecture E.

- **The needed input** is an upper bound for collision pairs: Σ_k #{j′ < j active : τ_j − j = τ_{j′} − j′} ≪ Σ_k a_k.
- This is an *upper* bound for a correlation of τ at two shifts of k² with an exact difference, so it is not parity-blocked.
- A plausible attack is to fix the difference d = j − j′ and the 2-adic data, and use Lemma C plus a sieve upper bound for τ(k² − j) − τ(k² − j + d) = d.
- **Status:** open. Next test: pre-register Σ_o m_o² / Σa at k ≈ 10⁶ (observed ≈ 1.4 at k ≈ 1.5·10⁴).

## 4. Stress test and an independence picture (2026-12-26)

**Trying to break the multiplicity bound (Observed).** M2/Σa, with M2 = Σ_k Σ_o m_o(k)², stays in
[1.34, 1.46] for every range tried: all k ≤ 1.5·10⁵; windows at 5·10⁵, 2·10⁶, 10⁷, 3·10⁷, 10⁸, 10⁹;
multiples of 30030, 720720 and 9699690; squares k = m². The largest class ever seen has 7 members.
The ratio drifts slightly *down* as k grows. P40 (pre-registered, three fresh windows up to k ≈ 2.9·10⁹)
passed. Nothing we tried makes collisions grow with log k.

**The reduction (Proved (informal), elementary).** Let P(K) be the number of ordered pairs j ≠ j′ of
active deficits of the same k ≤ K with equal overshoot. Then M2 = Σa + P(K), and Cauchy–Schwarz gives
Σ|E_k| ≥ (Σa)²/M2. So **if P(K) ≤ C·Σ_{k≤K} a_k, then Conjecture E holds with c = 1/(1 + C).**

**Why C ≤ 1 under independence (Proved (informal), for the model only).** Suppose the values τ(k² − j)
at different j were independent with one law f. A pair needs τ_j = j + o and τ_{j′} = j′ + o, so
E[P]/n = Σ_j Σ_o f(j+o) Σ_{j′≠j} f(j′+o) ≤ Σ_j Σ_o f(j+o)·P(τ > o) ≤ Σ_j P(τ ≥ j) = E[a].
The key point: for a fixed overshoot o, the values j′ + o are *distinct*, so the probabilities of
hitting them add up to at most 1. So the model's ratio is at most 2.

**The data match the model (Observed; P41 pre-registered and passed).** With f the pooled empirical law
of τ(k² − j), and no fitted constant, the model gives 1.397 vs observed 1.405 (k ≈ 10⁴, seen first) and
1.361 vs 1.348 (k ≈ 2·10⁶, frozen beforehand). So overshoot collisions look like coincidences of
independent τ values. The 2-adic structure (Lemma C) and the odd τ-part are already inside f.

**What a proof needs (open).** An upper bound, on average over k, for the probability that τ takes two
*prescribed exact values* at two shifts of k², uniform enough that the "distinct values add to ≤ 1"
step survives. Rankin's trick (1[τ = s] ≤ (τ/s)^a) loses this exactness: it only gives
P(K) ≪ K(log K)^{O(1)}, far from C·K log K. Upper-bound sieves (Nair–Tenenbaum, Henriot) handle
multiplicative weights, and 1[τ(n) = s] is not multiplicative. Status: **Conjectured** (P(K) ≪ Σa),
now with a zero-parameter model that predicts the constant.
