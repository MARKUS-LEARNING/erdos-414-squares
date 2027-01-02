import E414.EdgeLoss

namespace Erdos414.ReverseCut

def Covered (L H : ℕ) : Prop :=
  ∀ x : ℕ, 0 < x → x ≤ L → x%2 = 0 → ∃ i : ℕ, h^[i] x ≤ H ∧ IsSquare (h^[i] x)

/-- B marks possible failures above L. A nonsquare even step jumping
over H or entering B must itself be marked. Only inspect x+W > L. -/
def Barrier (L H W : ℕ) (B : ℕ → Prop) : Prop :=
  ∀ x : ℕ, 0 < x → x < H → L < x+W → x%2 = 0 → ¬ IsSquare x →
    (H < h x ∨ (L < h x ∧ B (h x))) → L < x ∧ B x

variable {L H W : ℕ} {B : ℕ → Prop}

/-- Every failure is marked. The tested interval suffices even when
the orbit starts arbitrarily far below it. -/
theorem marked (lh : L ≤ H) (width : 19680*L ≤ W^4) (sq : IsSquare H)
    (cut : Barrier L H W B) (fuel : ℕ) {x : ℕ} (pos : 0 < x)
    (le : x ≤ H) (fail : NoSquareBy 0 H x) (room : H ≤ x+fuel) :
    L < x ∧ B x := by
  induction fuel generalizing x with
  | zero =>
    have eq : x = H := by omega
    subst x
    exact (fail.2 ⟨0,le,sq⟩).elim
  | succ n ih =>
    have ns : ¬ IsSquare x := fun s => fail.2 ⟨0,le,s⟩
    have lt : x < H := lt_of_le_of_ne le (fun e => ns (e.symm ▸ sq))
    have inc := lt_h pos
    have bad : H < h x ∨ (L < h x ∧ B (h x)) := by
      by_cases step : h x ≤ H
      · have next : NoSquareBy 0 H (h x) := by
          refine ⟨(h_mod_two ns).trans fail.1,?_⟩
          rintro ⟨i,hit⟩
          exact fail.2 ⟨i+1,by rw [Function.iterate_succ_apply]; exact hit⟩
        exact Or.inr (ih (pos.trans inc) step next (by omega))
      exact Or.inl (by omega)
    refine cut x pos lt ?_ fail.1 ns bad
    by_contra! far
    have cap : h x ≤ L := by
      have bound : x.divisors.card ≤ W := by
        by_contra! big
        have := Nat.pow_lt_pow_left big (show 4 ≠ 0 by decide)
        have small := tau_fourth pos
        omega
      exact (Nat.add_le_add_left bound x).trans far
    rcases bad with over | back
    · omega
    · exact (not_lt_of_ge cap) back.1

theorem exact_cut (lh : L ≤ H) (width : 19680*L ≤ W^4) (sq : IsSquare H) :
    Covered L H ↔ ∃ B : ℕ → Prop, Barrier L H W B := by
  constructor
  · intro cover
    refine ⟨NoSquareBy 0 H,?_⟩
    intro x pos lt _ even ns bad
    have miss : NoSquareBy 0 H x := by
      refine ⟨even,?_⟩
      rintro ⟨i,le,s⟩
      cases i with
      | zero => exact ns s
      | succ j =>
        rw [Function.iterate_succ_apply] at le s
        rcases bad with over | back
        · have rise : h x ≤ h^[j] (h x) :=
            (iterate_strictMono (pos.trans (lt_h pos))).monotone (Nat.zero_le j)
          omega
        exact back.2.2 ⟨j,le,s⟩
    exact ⟨lt_of_not_ge (fun e => miss.2 (cover x pos e even)),miss⟩
  · rintro ⟨B,cut⟩ x pos le even
    by_contra miss
    exact (not_lt_of_ge le) (marked lh width sq cut H pos (le.trans lh) ⟨even,miss⟩ (by omega)).1

theorem recurrence_iff :
    (∀ x : ℕ, 0 < x → SquareRecurs x) ↔
    ∀ N : ℕ, ∃ L H W : ℕ, N ≤ L ∧ L ≤ H ∧ 19680*L ≤ W^4 ∧
      IsSquare H ∧ ∃ B : ℕ → Prop, Barrier L H W B := by
  constructor
  · intro all N
    have finite : ∀ n : ℕ, ∃ t : ℕ, Covered n t := by
      intro n
      induction n with
      | zero => exact ⟨0,fun x pos le => by omega⟩
      | succ n ih =>
        obtain ⟨t,c⟩ := ih
        obtain ⟨j,_,s⟩ := all (n+1) (by omega) 0
        refine ⟨max t (h^[j] (n+1)),?_⟩
        intro x pos le even
        by_cases small : x ≤ n
        · obtain ⟨i,a,b⟩ := c x pos small even
          exact ⟨i,a.trans (le_max_left _ _),b⟩
        have eq : x = n+1 := by omega
        subst x
        exact ⟨j,le_max_right _ _,s⟩
    obtain ⟨t,c⟩ := finite N
    obtain ⟨j,_,s⟩ := all (N+t+1) (by omega) 0
    have rise : N+t+1 ≤ h^[j] (N+t+1) :=
      (iterate_strictMono (show 0 < N+t+1 by omega)).monotone (Nat.zero_le j)
    have w : 19680*N ≤ (19680*N)^4 := Nat.le_self_pow (by decide) _
    refine ⟨N,h^[j] (N+t+1),19680*N,le_rfl,?_,w,s,?_⟩
    · omega
    apply (exact_cut (show N ≤ h^[j] (N+t+1) by omega) w s).mp
    intro x pos le even
    obtain ⟨i,a,b⟩ := c x pos le even
    exact ⟨i,by omega,b⟩
  · intro many a ha n
    let x := h^[n] a
    have pos : 0 < x := iterate_pos ha n
    obtain ⟨L,H,W,le,lh,w,s,cut⟩ := many (2*x)
    have cover := (exact_cut lh w s).mpr cut
    by_contra hn
    push Not at hn
    have avoid (i : ℕ) : ¬ IsSquare (h^[i] x) := by
      unfold x
      rw [← Function.iterate_add_apply]
      exact hn (i+n) (by omega)
    by_cases ev : x%2 = 0
    · obtain ⟨i,_,sq⟩ := cover x pos (by omega) ev
      exact avoid i sq
    have odd : x%2 = 1 := by omega
    obtain ⟨i,_,sq⟩ := cover (2*x) (by omega) le (by omega)
    rw [shadow_avoiding odd avoid] at sq
    have hp := orbit_parity_const x avoid i
    exact not_isSquare_of_mod_four (by omega) sq

end Erdos414.ReverseCut
