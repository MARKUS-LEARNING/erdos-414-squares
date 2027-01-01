import E414.EvenGates
import E414.AnnularDynamics

namespace Erdos414

/-- All landings in residue 2 at S pass through twice the target. -/
def TwoCapture (S T : ℕ) : Prop :=
  ∀ m : ℕ, 0 < m → m ≤ S → S < h m → h m % 4 = 2 →
    ∃ t : ℕ, h^[t] (h m) = 2*T

private theorem gap_step {a y : ℕ} (lo : a^2 < y) (hi : y < (a+1)^2)
    (odd : y % 2 = 1) : h y % 2 = 1 := by
  have ns : ¬ IsSquare y := by
    rintro ⟨r,hr⟩
    have ar : a < r := by
      by_contra! hle
      nlinarith
    nlinarith [Nat.pow_le_pow_left (show a+1 ≤ r from ar) 2]
  exact (h_mod_two ns).trans odd

/-- Inside one gap there is no intervening square to break doubling. -/
theorem half_of_double_hit {a y t : ℕ} (lo : a^2 < y) (odd : y % 2 = 1)
    (hit : h^[t] (2*y) = 2*(a+1)^2) : ∃ i : ℕ, h^[i] y = (a+1)^2 := by
  induction t generalizing y with
  | zero =>
    change 2*y = 2*(a+1)^2 at hit
    exact ⟨0,show y = (a+1)^2 by omega⟩
  | succ t ih =>
    have pos : 0 < y := by omega
    have inc : 2*y < h^[t+1] (2*y) :=
      iterate_strictMono (show 0 < 2*y by omega) (Nat.zero_lt_succ t)
    have next := gap_step lo (by omega) odd
    rw [Function.iterate_succ_apply, h_two_mul (show Odd y from ⟨y/2,by omega⟩)] at hit
    obtain ⟨i,hi⟩ := ih (lo.trans (lt_h pos)) next hit
    exact ⟨i+1,by rw [Function.iterate_succ_apply,hi]⟩

private theorem hit_below_cut {a S : ℕ} (cap : TwoCapture S ((a+1)^2))
    (upper : S < 2*(a+1)^2) (fuel : ℕ) {y : ℕ} (lo : a^2 < y)
    (odd : y % 2 = 1) (le : 2*y ≤ S) (hf : S < 2*y + fuel) :
    ∃ i : ℕ, h^[i] y = (a+1)^2 := by
  induction fuel generalizing y with
  | zero => omega
  | succ n ih =>
    have next := gap_step lo (by omega) odd
    have inc := lt_h (show 0 < y by omega)
    by_cases small : 2*h y ≤ S
    · obtain ⟨i,hi⟩ := ih (lo.trans inc) next small (by omega)
      exact ⟨i+1,by rw [Function.iterate_succ_apply,hi]⟩
    have eq := h_two_mul (show Odd y from ⟨y/2,by omega⟩)
    obtain ⟨t,ht⟩ := cap (2*y) (by omega) le (by omega) (by omega)
    rw [eq] at ht
    obtain ⟨i,hi⟩ := half_of_double_hit (lo.trans inc) next ht
    exact ⟨i+1,by rw [Function.iterate_succ_apply,hi]⟩

/-- The only even takeoff producing an odd landing above a² is a²
itself. The spacing hypothesis handles precisely this boundary case. -/
theorem odd_gate_of_two_capture {a S : ℕ} (par : (a+1)^2 % 2 = 1)
    (space : 2*h (a^2) ≤ S) (upper : S < 2*(a+1)^2)
    (cap : TwoCapture S ((a+1)^2)) : OddGate a := by
  refine ⟨par,?_⟩
  intro m hp le lo odd
  by_cases small : 2*h m ≤ S
  · exact hit_below_cut cap upper (S+1) lo odd small (by omega)
  have lt : m < a^2 := by
    by_contra! hle
    have eq := le_antisymm le hle
    subst m
    omega
  have ns : ¬ IsSquare m := by
    rintro ⟨r,hr⟩
    have ra : r < a := by
      by_contra! hle
      nlinarith
    have hstep := h_lt_succ_sq (y := m) (c := r+1) (by nlinarith)
    by_cases eq : r+1 = a
    · rw [← eq] at par
      rw [pow_two,Nat.mul_mod] at par
      have hm : m % 2 = 1 := by
        rw [hr,Nat.mul_mod]
        have ha : r % 2 = 1 := by
          by_contra hne
          have he : (r+1+1)%2 = 0 := by omega
          rw [he] at par
          contradiction
        rw [ha]
      exact square_flips hp ⟨r,hr⟩ (odd.trans hm.symm)
    exact (not_lt_of_ge (Nat.pow_le_pow_left (show r+1+1 ≤ a by omega) 2)) (lo.trans hstep)
  have hm : m % 2 = 1 := (h_mod_two ns).symm.trans odd
  have eq := h_two_mul (show Odd m from ⟨m/2,by omega⟩)
  have inc := lt_h (show 0 < a^2 by omega)
  obtain ⟨t,ht⟩ := cap (2*m) (by omega) (by omega) (by omega) (by omega)
  rw [eq] at ht
  exact half_of_double_hit lo odd ht

set_option maxHeartbeats 800000 in
/-- Even with a path from 2·5² to 8², the odd gate at 5 does not
capture the extra landing h(48) = 58 above 7². -/
theorem descent_converse_fails :
    OddGate 4 ∧ h (2*5^2) = 56 ∧ h 56 = 8^2 ∧ ¬ TwoCapture (7^2) (5^2) := by
  refine ⟨⟨by decide,?_⟩, by decide, by decide, ?_⟩
  · intro m hp le lo ho
    have check : ∀ x : Fin 17, 4^2 < h x.val → h x.val % 2 = 1 →
        h x.val = 19 ∨ h x.val = 21 := by decide
    rcases check ⟨m,by omega⟩ lo ho with e|e
    · change h m = 19 at e
      rw [e]
      exact ⟨2,by decide⟩
    · change h m = 21 at e
      rw [e]
      exact ⟨1,by decide⟩
  · intro cap
    obtain ⟨t,ht⟩ := cap 48 (by decide) (by decide) (by decide) (by decide)
    have ge : h 48 ≤ h^[t] (h 48) :=
      (iterate_strictMono (show 0 < h 48 by decide)).monotone (Nat.zero_le t)
    rw [ht] at ge
    exact absurd ge (by decide)

end Erdos414
