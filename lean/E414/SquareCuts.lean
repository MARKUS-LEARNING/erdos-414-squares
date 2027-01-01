import E414.Rigidity

/-! It suffices to compare the first terms strictly above perfect squares.
No fixed waiting-time estimate is required. -/
namespace Erdos414

def SquareCutMix : Prop :=
  ∀ a b : ℕ, 0 < a → 0 < b → ∃ K : ℕ, ∀ H ≥ K, IsSquare H → ∀ y z : ℕ,
    Lands a H y → Lands b H z → y % 2 = z % 2 → Meets a b

theorem previous_landing {a H y : ℕ} (ha : 0 < a) (hle : a ≤ H)
    (ns : ¬ IsSquare (H+1)) (hy : Lands a (H+1) y) :
    ∃ z, Lands a H z ∧ z % 2 = y % 2 := by
  obtain ⟨i,hi,hy',ey⟩ := hy
  by_cases small : h^[i] a ≤ H
  · exact ⟨y,⟨i,small,by omega,ey⟩,rfl⟩
  have eq : h^[i] a = H+1 := by omega
  cases i with
  | zero =>
    change a = H+1 at eq
    omega
  | succ i =>
    have hlt : h^[i] a < h^[i+1] a := iterate_strictMono ha (Nat.lt_succ_self i)
    refine ⟨H+1,⟨i,by omega,by omega,eq⟩,?_⟩
    rw [← ey, Function.iterate_succ_apply', eq, h_mod_two ns]

theorem extend_square_cuts {a b : ℕ} (ha : 0 < a) (hb : 0 < b)
    (h : ∃ K : ℕ, ∀ H ≥ K, IsSquare H → ∀ y z : ℕ,
      Lands a H y → Lands b H z → y % 2 = z % 2 → Meets a b) :
    ∃ K : ℕ, ∀ H ≥ K, ∀ y z : ℕ,
      Lands a H y → Lands b H z → y % 2 = z % 2 → Meets a b := by
  obtain ⟨K,hK⟩ := h
  let r := a+b+K+1
  have hr : a+b+K+1 ≤ r*r := Nat.le_mul_of_pos_left r (by unfold r; omega)
  refine ⟨r*r,?_⟩
  intro H hH
  induction H, hH using Nat.le_induction with
  | base => exact hK _ (by omega) ⟨r,rfl⟩
  | succ H hH ih =>
    by_cases sq : IsSquare (H+1)
    · exact hK _ (by omega) sq
    intro y z hy hz e
    obtain ⟨u,hu,eu⟩ := previous_landing ha (by omega) sq hy
    obtain ⟨v,hv,ev⟩ := previous_landing hb (by omega) sq hz
    exact ih u v hu hv (eu.trans (e.trans ev.symm))

theorem cut_mix_iff_square : CutMix ↔ SquareCutMix := by
  constructor
  · intro h a b ha hb
    obtain ⟨K,hK⟩ := h a b ha hb
    exact ⟨K,fun H hH _ => hK H hH⟩
  intro h a b ha hb
  exact extend_square_cuts ha hb (h a b ha hb)

theorem square_cut_rigidity (mix : SquareCutMix) : ¬ AllMeet ↔ ShadowSplit :=
  shadow_split_iff (cut_mix_iff_square.mpr mix)

end Erdos414
