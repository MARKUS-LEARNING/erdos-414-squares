import E414.Worlds

/-!
# Every route to #414 (or to "almost all orbits hit squares") needs infinitely many fed squares

Blueprint L2 asks for infinitely many squares `m` with a feeder `n`, `h n = m`.
* `fed_squares_infinite_of_hits` : if infinitely many starts reach a square after ≥ 1 step,
  then infinitely many squares are fed. (So blueprint L3 ⇒ L2.)
* `fed_squares_infinite_of_414` : Erdős #414 (all positive orbits meet) ⇒ infinitely many fed squares.
-/

namespace Erdos414

theorem le_h (n : ℕ) : n ≤ h n := Nat.le_add_right _ _

theorem le_iterate_h (n t : ℕ) : n ≤ h^[t] n := by
  induction t with
  | zero => exact le_rfl
  | succ t ih => rw [Function.iterate_succ_apply']; exact ih.trans (le_h _)

/-- The squares that have a feeder. -/
def fedSquares : Set ℕ := {m | IsSquare m ∧ ∃ n, h n = m}

theorem fed_squares_infinite_of_hits
    (H : {n | ∃ t, 1 ≤ t ∧ IsSquare (h^[t] n)}.Infinite) : fedSquares.Infinite := by
  intro hfin
  obtain ⟨B, hB⟩ := hfin.bddAbove
  apply H
  refine (Set.finite_Iic B).subset ?_
  rintro n ⟨t, ht, hsq⟩
  obtain ⟨s, rfl⟩ : ∃ s, t = s + 1 := ⟨t - 1, by omega⟩
  have hfed : h^[s + 1] n ∈ fedSquares :=
    ⟨hsq, h^[s] n, by rw [Function.iterate_succ_apply']⟩
  exact (le_iterate_h n (s + 1)).trans (hB hfed)

theorem not_isSquare_of_mod4_three (n : ℕ) (hn : n % 4 = 3) : ¬ IsSquare n := by
  rintro ⟨r, rfl⟩
  have : r % 4 = 0 ∨ r % 4 = 1 ∨ r % 4 = 2 ∨ r % 4 = 3 := by omega
  rcases this with h | h | h | h <;> simp [Nat.mul_mod, h] at hn

theorem not_isSquare_of_mod4_two (n : ℕ) (hn : n % 4 = 2) : ¬ IsSquare n := by
  rintro ⟨r, rfl⟩
  have : r % 4 = 0 ∨ r % 4 = 1 ∨ r % 4 = 2 ∨ r % 4 = 3 := by omega
  rcases this with h | h | h | h <;> simp [Nat.mul_mod, h] at hn

/-- **#414 needs infinitely many fed squares (Formalized).** -/
theorem fed_squares_infinite_of_414
    (H : ∀ a b, 0 < a → 0 < b → ∃ i j, h^[i] a = h^[j] b) : fedSquares.Infinite := by
  apply fed_squares_infinite_of_hits
  rcases necessary_square_hitting H with hodd | heven
  · apply Set.infinite_of_injective_forall_mem (f := fun m : ℕ => 4 * m + 3)
    · intro x y hxy; simp only at hxy; omega
    · intro m
      obtain ⟨i, hi⟩ := hodd (4 * m + 3) (by omega)
      exact ⟨i, by
        rcases Nat.eq_zero_or_pos i with rfl | hpos
        · exact absurd hi (not_isSquare_of_mod4_three (4 * m + 3) (by omega))
        · exact hpos, hi⟩
  · apply Set.infinite_of_injective_forall_mem (f := fun m : ℕ => 4 * m + 2)
    · intro x y hxy; simp only at hxy; omega
    · intro m
      obtain ⟨i, hi⟩ := heven (4 * m + 2) (by omega) (by omega)
      exact ⟨i, by
        rcases Nat.eq_zero_or_pos i with rfl | hpos
        · exact absurd hi (not_isSquare_of_mod4_two (4 * m + 2) (by omega))
        · exact hpos, hi⟩

end Erdos414
