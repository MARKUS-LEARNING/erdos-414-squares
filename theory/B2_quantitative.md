# Growing feederless runs: m(X) = (log X)^{1/3 − ε}

**Superseded 2026-12-20 by theory/B2_half.md (exponent 1/2 − ε, via diagonal kills).** **Status: Proved (informal), candidate.** Builds on B2_feederless_runs.md (audit v1) and inherits its open audit points (§7 there). Not expert-reviewed. Date: 2026-12-20.

**Candidate Theorem B2q.** Fix 0 < ε < 1/3 (range corrected 2026-12-20; see corrections/2026-12-20_b2q-range.md and theory/B2_ledger.md). For all large X, some J ∈ [X, 2X] has J², …, (J+m−1)² all feederless, where m = ⌊(log X)^{1/3−ε}⌋.

**Corollary.** d(k) ≥ (log k)^{1/3−ε} for infinitely many k (via `frontier_two_le`).
For comparison, the observed mean is about 1.47 ln k (Observed, k ≤ 2·10⁵), so the corollary is consistent with the data.

## 1. Where Jordan's proposals stand

- **m = (log X)^{1/2−ε}.** This relied on "a CRT prime cannot divide a linear factor, since the zero case is excluded". That is not right: the zero case is exactly the exceptional case, and it does occur.
  Take q = q_{i',u'²}, the prime that kills the square offset u'² at index i', with root x ≡ u' (mod q). Then for every k ≠ 0 with 0 ≤ i' + k < m, q divides the linear factor J + i' − u' of f_{i'+k,(u'+k)²}, to the exact power e.
  So each killed square offset creates up to 2m exceptional pairs, and one linear form can carry several CRT primes.
- **m ≈ c·log log X / log log log X** (Jordan's §4). This is correct for the "content penalty" route. The penalty (ℓ+1)^{O(m)} must stay below a power of log X, and that caps m at about L/log L.

## 2. Repair: kill the exceptions instead of paying for them

For each smooth square offset d' = u'² ∈ S, choose ℓ_{d'} to be the least prime that divides **none** of the nonzero numbers u' + k, for |k| < m.

Their product is ≤ (√D₁ + m)^{2m}. So ℓ_{d'} ≤ (1 + o(1))·2m·log(√D₁ + m) ≤ 13 m L.

Then at every exceptional pair (i'+k, d = (u'+k)²), with d ≥ 2:
- f = (J + i' − u')(J + i' + u' + 2k);
- v_q(J + i' − u') = v_q(x − u') = e = ℓ − 1, because q ∤ x + u' ≡ 2u';
- q ∤ J + i' + u' + 2k ≡ 2(u' + k), which is a nonzero integer smaller than q.

So v_q(f) = ℓ − 1 exactly, while ℓ ∤ (u'+k)² = d. The kill lemma (`card_divisors_ne_of_valuation`, **Formalized**) then gives τ(f) ≠ d for every t.

Every exceptional pair is killed outright, so there is no content penalty. This also settles the reviewers' Regime-2 worry for exceptional rough d.

Non-square d' create no exceptions: for k ≠ 0, the decoupling identity 4k²d' = (d − d' − k²)² forces d' to be a square.

## 3. Parameters

Q = exp((log X)^θ) with θ = 1/3. The rest is as in audit v1 (A = 12, D₁ = (log X)^{12}, y = 48 log₂ log X).

- **Modulus.**
  log M ≤ m|S|·24L·(log X)^θ  (non-square kills)  +  m·Ψ(√D₁, y)·13mL·(log X)^θ  (square kills)
       = m²·(log X)^{θ+o(1)}
       = (log X)^{1−2ε+o(1)}
       = o(log X).
  So T = X/M = X^{1−o(1)}.
- **I8 (large-d content).** log τ(M²) ≤ K·log(13mL) = m·(log X)^{o(1)} ≤ (log X)^{1/3−ε+o(1)}. This is ≪ log Q^{1/3} = (log X)^{1/3}/3 ≤ log d for d ≥ Q^{1/3}.
- **Decoupling.** 4m²D₁ < Q and (Q^{1/3} + D₁ + m²)² < Q. ✓
- **Siegel–Walfisz.** Modulus 4d ≤ 4(log X)^{12} = 4(log Q)^{36}. ✓
- **Regime 2.** The extra factor m is harmless: m·(log X)^{12+6−48} → 0. ✓
  For r = q, only f's that q divides are affected, and all of them are killed (§2). So y need not exceed the square ℓ's.
- **Regime 3.** m·(log X)^{6−12+o(1)} → 0 for non-square d, and m·(log X)^{15−18} → 0 for square d (Shiu). ✓

## 4. What would raise 1/3

The exponent comes from balancing two costs:
- the square kills, which need ℓ ≍ mL, so the modulus grows like m²(log X)^θ;
- the large-d content condition, which needs m < (log X)^θ.

Possible improvements: a smaller ℓ for square kills (for example, choosing between the roots ±u' to dodge exceptions), or a bound on τ(M²) that is better than the trivial one. Neither has been tried.

## 5. Open (inherited)

The ρ̆ normalisation in Li's Prop 8.4; Prop 8.4's hypotheses for f/g; Shiu's theorem with modulus T^{o(1)}. A new point to check: Ψ(√D₁, y) = (log X)^{o(1)}, by Rankin.
