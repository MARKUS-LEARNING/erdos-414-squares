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
