import E414.Highway

/-!
# Erdős Problem 414: the lower-runner race (Track C, Known: E. Li, arXiv 2606.17926, §9)

Two orbits of `h n = n + τ n` are raced by always advancing the smaller current value.
* `race_gap_step` : the gap recurrence `d' = |d - τ(x)|` (Li, eq. (9.1)).
* `race_gap_parity` : the new gap has the parity of `d + τ(x)`.
* `race_terminates_iff` : the race reaches a diagonal state iff the two orbits meet
  (Li, Lemma 9.1). Starting values must be `≥ 1` (`h 0 = 0`).
-/

namespace Erdos414

open Finset

/-- One race move: advance the strictly smaller coordinate; a diagonal state is fixed. -/
def raceStep (s : ℕ × ℕ) : ℕ × ℕ :=
  if s.1 < s.2 then (h s.1, s.2) else if s.2 < s.1 then (s.1, h s.2) else s

theorem lt_h {n : ℕ} (hn : 0 < n) : n < h n := by
  unfold h
  have : 0 < n.divisors.card := Finset.card_pos.mpr ⟨n, Nat.mem_divisors_self n hn.ne'⟩
  omega

theorem iterate_pos {n : ℕ} (hn : 0 < n) (i : ℕ) : 0 < h^[i] n := by
  induction i with
  | zero => simpa
  | succ i ih => rw [Function.iterate_succ_apply']; exact lt_trans ih (lt_h ih)

theorem iterate_strictMono {n : ℕ} (hn : 0 < n) : StrictMono (fun i => h^[i] n) := by
  apply strictMono_nat_of_lt_succ
  intro i
  simp only [Function.iterate_succ_apply']
  exact lt_h (iterate_pos hn i)

/-- Gap recurrence (Li (9.1)), in `ℤ`: if `x < y` the new gap is `|(y - x) - τ x|`. -/
theorem race_gap_step (x y : ℕ) (hxy : x < y) :
    (((raceStep (x, y)).2 : ℤ) - (raceStep (x, y)).1).natAbs
      = (((y : ℤ) - x) - x.divisors.card).natAbs := by
  simp only [raceStep, hxy, if_true, h]
  congr 1; push_cast; ring

/-- Parity of the new gap: `d' ≡ d + τ(x) (mod 2)`. -/
theorem race_gap_parity (x y : ℕ) (hxy : x < y) :
    (((raceStep (x, y)).2 : ℤ) - (raceStep (x, y)).1).natAbs % 2
      = ((y - x) + x.divisors.card) % 2 := by
  rw [race_gap_step x y hxy]
  have h1 : ((y : ℤ) - x) = ((y - x : ℕ) : ℤ) := by push_cast [hxy.le]; ring
  rw [h1]
  rcases le_total x.divisors.card (y - x) with hc | hc
  · have : (((y - x : ℕ) : ℤ) - x.divisors.card).natAbs = (y - x) - x.divisors.card := by omega
    rw [this]; omega
  · have : (((y - x : ℕ) : ℤ) - x.divisors.card).natAbs = x.divisors.card - (y - x) := by omega
    rw [this]; omega

/-- Every race state is a pair of orbit points. -/
theorem race_iter_form (a b m : ℕ) :
    ∃ i j, raceStep^[m] (a, b) = (h^[i] a, h^[j] b) := by
  induction m with
  | zero => exact ⟨0, 0, rfl⟩
  | succ m ih =>
    obtain ⟨i, j, hij⟩ := ih
    rw [Function.iterate_succ_apply', hij]
    unfold raceStep
    dsimp only
    split_ifs
    · exact ⟨i + 1, j, by rw [Function.iterate_succ_apply']⟩
    · exact ⟨i, j + 1, by rw [Function.iterate_succ_apply']⟩
    · exact ⟨i, j, rfl⟩

/-- Core induction for Lemma 9.1: from indices below a common hit, the race reaches the diagonal. -/
theorem race_reaches {a b : ℕ} (ha : 0 < a) (hb : 0 < b) {I J : ℕ}
    (hw : h^[I] a = h^[J] b) :
    ∀ n i j, (I - i) + (J - j) = n → i ≤ I → j ≤ J →
      ∃ m, (raceStep^[m] (h^[i] a, h^[j] b)).1 = (raceStep^[m] (h^[i] a, h^[j] b)).2 := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    intro i j hn hi hj
    set x := h^[i] a
    set y := h^[j] b
    rcases lt_trichotomy x y with hxy | hxy | hxy
    · -- x < y forces i < I
      have hiI : i < I := by
        rcases lt_or_eq_of_le hi with h' | h'
        · exact h'
        · exfalso
          have hyle : y ≤ h^[J] b := (iterate_strictMono hb).monotone hj
          have : x = h^[I] a := by simp [x, h']
          omega
      obtain ⟨m, hm⟩ := ih ((I - (i + 1)) + (J - j)) (by omega) (i + 1) j rfl hiI hj
      refine ⟨m + 1, ?_⟩
      rw [Function.iterate_succ_apply]
      have : raceStep (x, y) = (h^[i + 1] a, h^[j] b) := by
        simp [raceStep, hxy, x, y, Function.iterate_succ_apply']
      rw [this]; exact hm
    · exact ⟨0, by simpa using hxy⟩
    · have hjJ : j < J := by
        rcases lt_or_eq_of_le hj with h' | h'
        · exact h'
        · exfalso
          have hxle : x ≤ h^[I] a := (iterate_strictMono ha).monotone hi
          have : y = h^[J] b := by simp [y, h']
          omega
      obtain ⟨m, hm⟩ := ih ((I - i) + (J - (j + 1))) (by omega) i (j + 1) rfl hi hjJ
      refine ⟨m + 1, ?_⟩
      rw [Function.iterate_succ_apply]
      have : raceStep (x, y) = (h^[i] a, h^[j + 1] b) := by
        simp [raceStep, hxy, not_lt.mpr hxy.le, x, y, Function.iterate_succ_apply']
      rw [this]; exact hm

/-- **Li, Lemma 9.1.** For `a, b ≥ 1`, the race reaches a diagonal state iff the orbits meet. -/
theorem race_terminates_iff {a b : ℕ} (ha : 0 < a) (hb : 0 < b) :
    (∃ m, (raceStep^[m] (a, b)).1 = (raceStep^[m] (a, b)).2) ↔
      ∃ i j, h^[i] a = h^[j] b := by
  constructor
  · rintro ⟨m, hm⟩
    obtain ⟨i, j, hij⟩ := race_iter_form a b m
    exact ⟨i, j, by rw [hij] at hm; exact hm⟩
  · rintro ⟨I, J, hw⟩
    simpa using race_reaches ha hb hw _ 0 0 rfl (Nat.zero_le _) (Nat.zero_le _)

end Erdos414
