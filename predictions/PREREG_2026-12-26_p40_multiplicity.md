# P40 — pre-registration: collision multiplicity Σ m_o² / Σ a (Conjecture E, multiplicity route)

Frozen 2026-12-26 before any data in the windows below was generated.

Definitions (as in theory/conjecture_E_anatomy.md §3): for each k, j ≥ 1 is *active* if τ(k² − j) ≥ j;
its overshoot is o = τ(k² − j) − j; m_o(k) = number of active j with overshoot o.
Σa = Σ_k a_k, M2 = Σ_k Σ_o m_o(k)².

Exploratory data already seen (not part of this test): k ≤ 1.5·10⁵ (ratio 1.386, max class 7);
windows near 5·10⁵, 10⁷, 10⁸; multiples of 30030 and 720720; squares k = m², m ≤ 1400.
All gave M2/Σa in [1.34, 1.46] and max class ≤ 7.

## Windows (fresh)
- W1: k ∈ (3·10⁷, 3·10⁷ + 500]
- W2: k = 9699690·t (19 primorial), t = 1..300
- W3: k ∈ (10⁹, 10⁹ + 30]
J (largest j scanned) = 27000 for W1, W2 (k² < 9·10¹⁸ needs τ ≤ 10⁵ — see note), 110000 for W3.
Note: J must exceed max τ(k² − j); for W2 k up to 2.9·10⁹, k² < 8.5·10¹⁸, max τ below 10¹⁹ is 103680, so W2 uses J = 110000 too.

## Predictions
- P40a: M2/Σa ∈ [1.30, 1.50] in each of W1, W2, W3.
- P40b: max class size ≤ 8 in every window.
- P40c: |ratio(W1) − 1.386| ≤ 0.08 (no growth of the off-diagonal share with k).

What would change our mind: P40a or P40c failing upward (ratio growing with k) would mean the multiplicity
route to Conjecture E is likely false as stated, and collisions grow with log k.

Method: code/annular/exitsets/p40/msq.c (sieve by primes ≤ k, then cofactor); second method: sympy
divisor_count on a subset of W1 and W3, exact agreement of a, |E|, M2 required.
