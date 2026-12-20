import Mathlib
/-!
# The "kill" lemma behind Regime 1 of the B2 argument

If a prime `q` divides `N` to the exact power `e`, then `e + 1` divides `τ(N)`.
So if `ℓ = e + 1` does not divide `d`, then `τ(N) ≠ d`: the number `N = j² - d` cannot be a
feeder of `j²` with offset `d`.
-/

namespace Erdos414

theorem dvd_card_divisors_of_factorization {N q : ℕ} (hN : N ≠ 0) :
    (N.factorization q + 1) ∣ N.divisors.card := by
  rw [Nat.card_divisors hN]
  by_cases hq : q ∈ N.primeFactors
  · exact Finset.dvd_prod_of_mem (fun p => N.factorization p + 1) hq
  · have : N.factorization q = 0 := Finsupp.notMem_support_iff.mp (by simpa using hq)
    rw [this]; exact one_dvd _

/-- **Kill lemma.** If `v_q(N) + 1 = ℓ` and `ℓ ∤ d`, then `τ(N) ≠ d`. -/
theorem card_divisors_ne_of_valuation {N d q ℓ : ℕ} (hN : N ≠ 0)
    (hℓ : N.factorization q + 1 = ℓ) (hnd : ¬ ℓ ∣ d) : N.divisors.card ≠ d := by
  intro h
  apply hnd
  rw [← hℓ, ← h]
  exact dvd_card_divisors_of_factorization hN

end Erdos414
