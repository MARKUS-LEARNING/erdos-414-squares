import E414.SplitGate
import E414.ReverseCut

namespace Erdos414.LaneCut
open SplitGate

/-- Stop on reaching or passing H, or on entering residue two.
All earlier terms must be multiples of four below H. -/
inductive Stop (H : ℕ) : ℕ → ℕ → Prop
  | done {x : ℕ} (endpt : H ≤ x ∨ x%4 = 2) : Stop H x x
  | step {x u : ℕ} (lt : x < H) (four : x%4 = 0)
      (tail : Stop H (h x) u) : Stop H x u

variable {a H x u : ℕ}

theorem terminates (pos : 0 < x) (even : x%2 = 0)
    (clean : ∀ z : ℕ, x ≤ z → z < H → ¬ IsSquare z)
    (fuel : ℕ) (room : H ≤ x+fuel) : ∃ u, Stop H x u := by
  induction fuel generalizing x with
  | zero => exact ⟨x,.done (Or.inl (by omega))⟩
  | succ n ih =>
    by_cases fin : H ≤ x ∨ x%4 = 2
    · exact ⟨x,.done fin⟩
    have inc := lt_h pos
    have next := (h_mod_two (clean x le_rfl (by omega))).trans even
    obtain ⟨u,t⟩ := ih (pos.trans inc) next
      (fun z le => clean z (inc.le.trans le)) (by omega)
    exact ⟨u,.step (by omega) (by omega) t⟩

/-- Before the stop, the target cannot have been visited. -/
theorem stop_test (pos : 0 < x) (t : Stop H x u) :
    x ≤ u ∧ (H ≤ u ∨ u%4 = 2) ∧ (Visits x H ↔ Visits u H) := by
  induction t with
  | done endpt => exact ⟨le_rfl,endpt,Iff.rfl⟩
  | @step y v lt _ _ ih =>
    have inc := lt_h pos
    obtain ⟨le,fin,eq⟩ := ih (pos.trans inc)
    refine ⟨inc.le.trans le,fin,Iff.trans ?_ eq⟩
    constructor
    · rintro ⟨i,hi⟩
      cases i with
      | zero => exact (lt.ne hi).elim
      | succ j => exact ⟨j,by rw [Function.iterate_succ_apply] at hi; exact hi⟩
    · rintro ⟨i,hi⟩
      exact ⟨i+1,by rw [Function.iterate_succ_apply]; exact hi⟩

/-- When D reaches H, failure has exactly three causes. The middle
case needs no further orbit test. No confluence assumption is used. -/
theorem failure_iff (lo : 2*a^2 < x) (gap : 2*(a+1)^2 < H)
    (bound : H ≤ 2*(a+2)^2) (square : IsSquare H)
    (route : Visits (2*(a+1)^2) H) (t : Stop H x u) :
    ¬ Visits x H ↔ H < u ∨ (2*(a+1)^2 < u ∧ u < H) ∨
      (u < 2*(a+1)^2 ∧ ¬ Visits (u/2) ((a+1)^2)) := by
  obtain ⟨le,fin,eq⟩ := stop_test (show 0 < x by omega) t
  rw [eq]
  rcases lt_trichotomy H u with high|same|low
  · have no : ¬ Visits u H := by
      rintro ⟨i,hi⟩
      have rise : u ≤ h^[i] u := (iterate_strictMono (show 0 < u by omega)).monotone
        (Nat.zero_le i)
      omega
    exact iff_of_true no (Or.inl high)
  · subst u
    have hit : Visits H H := ⟨0,rfl⟩
    refine iff_of_false (fun f => f hit) ?_
    omega
  have parity : u%4 = 2 := by omega
  obtain ⟨m,rfl⟩ : ∃ m : ℕ, u = 2*m := ⟨u/2,by omega⟩
  have div : 2*m/2 = m := by omega
  rw [double_gap gap bound square (show a^2 < m by omega) (by omega),div]
  rcases lt_trichotomy m ((a+1)^2) with before|atD|after
  · simp [route,show 2*m < 2*(a+1)^2 by omega,show ¬ H < 2*m by omega,
      show ¬ 2*(a+1)^2 < 2*m by omega]
  · have hit : Visits m ((a+1)^2) := ⟨0,atD⟩
    refine iff_of_false (fun f => f ⟨hit,route⟩) ?_
    omega
  · have no : ¬ Visits m ((a+1)^2) := by
      rintro ⟨i,hi⟩
      have rise : m ≤ h^[i] m := (iterate_strictMono (show 0 < m by omega)).monotone
        (Nat.zero_le i)
      omega
    exact iff_of_true (fun h => no h.1) (Or.inr (Or.inl ⟨by omega,low⟩))

end Erdos414.LaneCut
