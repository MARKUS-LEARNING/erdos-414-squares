import Mathlib

/-!
# Overshoot collisions across 2-adic blocks (Theorem 3″, Lemma C)

Elementary core of Theorem 3″ in `theory/exit_sets_kubilius.md`.
An *overshoot* is `t - j` where `t = τ(k² - j) ≥ j`.  If `2^V ∣ t`, `2^{V'} ∣ t'`, `V' ≤ V`,
`j' < 2^{V'}` and the overshoots agree, then `j'` is the least residue of `j` mod `2^{V'}`.
With `V' = V` and both `j, j' < 2^V` this gives `j = j'` (no collision inside one block).
-/

namespace Erdos414

/-- **Cross-block rule (Formalized).** -/
theorem overshoot_cross_block {V V' t t' j j' : ℕ} (hVV : V' ≤ V)
    (ht : 2 ^ V ∣ t) (ht' : 2 ^ V' ∣ t') (hj' : j' < 2 ^ V')
    (hjt : j ≤ t) (hjt' : j' ≤ t') (heq : t - j = t' - j') :
    j' = j % 2 ^ V' := by
  have ht2 : 2 ^ V' ∣ t := (Nat.pow_dvd_pow 2 hVV).trans ht
  obtain ⟨a, rfl⟩ := ht2
  obtain ⟨b, rfl⟩ := ht'
  have key : 2 ^ V' * a + j' = 2 ^ V' * b + j := by omega
  have hmod := congrArg (· % 2 ^ V') key
  simp only [Nat.mul_add_mod] at hmod
  rw [Nat.mod_eq_of_lt hj'] at hmod
  exact hmod

/-- **Same-block rule (Formalized).** Inside one block, equal overshoots force equal shifts. -/
theorem overshoot_same_block {V t t' j j' : ℕ}
    (ht : 2 ^ V ∣ t) (ht' : 2 ^ V ∣ t') (hj : j < 2 ^ V) (hj' : j' < 2 ^ V)
    (hjt : j ≤ t) (hjt' : j' ≤ t') (heq : t - j = t' - j') : j = j' := by
  have := overshoot_cross_block le_rfl ht ht' hj' hjt hjt' heq
  rw [Nat.mod_eq_of_lt hj] at this
  exact this.symm

/-- The cross-block rule stated for divisor counts `τ(k² - j)`, as used in Theorem 3″. -/
theorem exit_overshoot_cross_block {k V V' j j' : ℕ} (hVV : V' ≤ V)
    (ht : 2 ^ V ∣ (k ^ 2 - j).divisors.card) (ht' : 2 ^ V' ∣ (k ^ 2 - j').divisors.card)
    (hj' : j' < 2 ^ V') (hjt : j ≤ (k ^ 2 - j).divisors.card)
    (hjt' : j' ≤ (k ^ 2 - j').divisors.card)
    (heq : (k ^ 2 - j).divisors.card - j = (k ^ 2 - j').divisors.card - j') :
    j' = j % 2 ^ V' :=
  overshoot_cross_block hVV ht ht' hj' hjt hjt' heq

end Erdos414
