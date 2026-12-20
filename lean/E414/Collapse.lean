import E414.Highway
/-!
# Feederless squares freeze parity (collapse-depth reduction)

If no number is sent by `h` onto a square inside the window `[A, B)`, then any orbit that
starts at a non-square `x ≥ A` keeps the parity of `x` for as long as it stays below `B`.
Consequently two such orbits of opposite parity cannot meet below `B`.
-/

namespace Erdos414

/-- `h` never decreases. -/
theorem le_h (n : ℕ) : n ≤ h n := Nat.le_add_right _ _

theorem iterate_mono_le (x : ℕ) {s t : ℕ} (hst : s ≤ t) : h^[s] x ≤ h^[t] x := by
  induction t with
  | zero => simp at hst; subst hst; rfl
  | succ t ih =>
    rcases Nat.of_le_succ hst with h1 | h1
    · rw [Function.iterate_succ_apply']; exact (ih h1).trans (le_h _)
    · rw [h1]

/-- **Parity freeze.** In a window `[A, B)` whose squares have no `h`-preimage ("feeders"),
an orbit started at a non-square `x ≥ A` keeps its parity while below `B`. -/
theorem parity_freeze {A B x : ℕ}
    (hfeed : ∀ n, A ≤ h n → h n < B → ¬ IsSquare (h n))
    (hxA : A ≤ x) (hx : ¬ IsSquare x) :
    ∀ t, h^[t] x < B → (h^[t] x % 2 = x % 2 ∧ ¬ IsSquare (h^[t] x)) := by
  intro t
  induction t with
  | zero => intro _; exact ⟨rfl, hx⟩
  | succ t ih =>
    intro hB
    rw [Function.iterate_succ_apply'] at hB ⊢
    have hle : h^[t] x < B := lt_of_le_of_lt (le_h _) hB
    obtain ⟨hp, hns⟩ := ih hle
    have hA : A ≤ h (h^[t] x) :=
      hxA.trans ((iterate_mono_le x (Nat.zero_le t)).trans (le_h _))
    exact ⟨(h_mod_two hns).trans hp, hfeed _ hA hB⟩

/-- **No merging across parity.** Two orbits started at non-squares of opposite parity in a
feederless window never share a value below `B`. -/
theorem no_merge {A B x y : ℕ}
    (hfeed : ∀ n, A ≤ h n → h n < B → ¬ IsSquare (h n))
    (hxA : A ≤ x) (hyA : A ≤ y) (hx : ¬ IsSquare x) (hy : ¬ IsSquare y)
    (hpar : x % 2 ≠ y % 2) (s t : ℕ) (hB : h^[s] x < B) :
    h^[s] x ≠ h^[t] y := by
  intro heq
  have h1 := (parity_freeze hfeed hxA hx s hB).1
  have h2 := (parity_freeze hfeed hyA hy t (heq ▸ hB)).1
  exact hpar (h1.symm.trans (heq ▸ h2))

end Erdos414
