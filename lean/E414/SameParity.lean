import E414.OrbitTail

/-! Universal merging is equivalent to merging within each parity class.
The bridge is the single cross-parity merge h 4 = 7 = h (h 3). -/
namespace Erdos414

def SameParityMeet : Prop :=
  ∀ a b : ℕ, 0 < a → 0 < b → a % 2 = b % 2 → Meets a b

theorem h_three : h 3 = 5 := by decide
theorem h_four : h 4 = 7 := by decide
theorem h_five : h 5 = 7 := by decide

/-- The orbits of 3 and 4 coincide from 7 on. -/
theorem bridge (t : ℕ) : h^[t+1] 4 = h^[t+2] 3 := by
  rw [Function.iterate_succ_apply, Function.iterate_succ_apply,
    Function.iterate_succ_apply, h_four, h_three, h_five]

/-- Same-parity merging forces every odd start to hit a square:
otherwise the orbit of 7 would be eventually odd (via 3) and
eventually even (via 4). -/
theorem odd_hits_of_same_parity (H : SameParityMeet) : OddHits := by
  intro m hm
  by_contra hn
  push Not at hn
  obtain ⟨i, j, hij⟩ := H m 3 (by omega) (by norm_num) (by omega)
  obtain ⟨u, v, huv⟩ := H (2*m) 4 (by omega) (by norm_num) (by omega)
  -- follow the orbit of 4 for v + j + 1 steps, in two ways
  have e1 : h^[v+j+1] 4 = 2 * h^[u+j+1] m := by
    rw [show v+j+1 = (j+1)+v by omega, Function.iterate_add_apply, ← huv,
      ← Function.iterate_add_apply, shadow_avoiding hm hn,
      show j+1+u = u+j+1 by omega]
  have e2 : h^[v+j+1] 4 = h^[(v+2)+i] m := by
    rw [bridge, show v+j+2 = (v+2)+j by omega, Function.iterate_add_apply, ← hij,
      ← Function.iterate_add_apply]
  have hp := orbit_parity_const m hn ((v+2)+i)
  omega

theorem all_meet_iff_same_parity : AllMeet ↔ SameParityMeet := by
  refine ⟨fun H a b ha hb _ => H a b ha hb, fun H => ?_⟩
  exact all_meet_iff_four.mpr ⟨odd_hits_of_same_parity H,
    fun a b ha hb h4a h4b => H a b ha hb (by omega)⟩

end Erdos414
