import E414.SquareRoute

namespace Erdos414.SplitGate

def Visits (x y : ℕ) : Prop := ∃ i : ℕ, h^[i] x = y

theorem via {x y z : ℕ} (pos : 0 < x) (xy : Visits x y) (le : y ≤ z) :
    Visits x z ↔ Visits y z := by
  obtain ⟨i,hi⟩ := xy
  constructor
  · rintro ⟨j,hj⟩
    have ij : i ≤ j := by
      by_contra! bad
      have badlt : h^[j] x < h^[i] x := iterate_strictMono pos bad
      omega
    exact ⟨j-i,by rw [← hi,← Function.iterate_add_apply,Nat.sub_add_cancel ij,hj]⟩
  · rintro ⟨j,hj⟩
    exact ⟨j+i,by rw [Function.iterate_add_apply,hi,hj]⟩

/-- H is the even target. Odd starts through S+W must merge by the smaller
square within the tested window. Multiples of four only have to change residue
by 2*(S+W). No assumption that either square is hit. -/
structure Tests (a A S W v H : ℕ) : Prop where
  lower : 2*a^2 < A
  room : A+W ≤ 2*S
  upper : S < (a+1)^2
  seed : S%2 = 1
  wide : 2 ≤ W
  width : 19680*S ≤ W^4
  deadline : v ≤ (a+1)^2
  merge : ∀ z : ℕ, S < z → z ≤ S+W → z%2 = 1 → Visits z v
  escape : ∀ z : ℕ, A < z → z ≤ A+W → z%4 = 0 →
    ∃ u : ℕ, Visits z u ∧ u%4 = 2 ∧ u ≤ 2*(S+W)
  gap : 2*(a+1)^2 < H
  next : H ≤ 2*(a+2)^2
  square : IsSquare H

variable {a A S W v H : ℕ}

/-- If the upper square is reached after an entry at 2 mod 4, then
the unique possible doubled square must occur on the path. -/
theorem double_gap (gap : 2*(a+1)^2 < H) (bound : H ≤ 2*(a+2)^2)
    (square : IsSquare H) {m : ℕ} (lo : a^2 < m)
    (odd : m%2 = 1) :
    Visits (2*m) H ↔ Visits m ((a+1)^2) ∧ Visits (2*(a+1)^2) H := by
  have pos : 0 < 2*m := by omega
  constructor
  · rintro ⟨i,hi⟩
    obtain ⟨j,_,lt,r,_,hr⟩ := highway_exit_between (2*m) 0 i (Nat.zero_le _)
      (show (2*m)%4 = 2 by omega) (hi.symm ▸ square)
    have lower : 2*m ≤ h^[j] (2*m) := (iterate_strictMono pos).monotone (Nat.zero_le j)
    have upper : h^[j] (2*m) < h^[i] (2*m) := iterate_strictMono pos lt
    have next := bound
    have eq : r = a+1 := by
      rcases lt_trichotomy r (a+1) with small|same|big
      · have := Nat.pow_le_pow_left (show r ≤ a by omega) 2
        omega
      · exact same
      · have := Nat.pow_le_pow_left (show a+2 ≤ r by omega) 2
        omega
    subst r
    exact ⟨half_of_double_hit lo odd hr,(via pos ⟨j,hr⟩ gap.le).mp ⟨i,hi⟩⟩
  · rintro ⟨⟨i,hi⟩,tail⟩
    exact (via pos ⟨i,double_of_half_hit lo odd hi⟩ gap.le).mpr tail

theorem double_test (g : Tests a A S W v H) {m : ℕ} (lo : a^2 < m)
    (odd : m%2 = 1) :
    Visits (2*m) H ↔ Visits m ((a+1)^2) ∧ Visits (2*(a+1)^2) H :=
  double_gap g.gap g.next g.square lo odd

/-- For any odd input between the previous square and the end of the
window, the answer agrees with the seed. This gives a gap in the possible
backward spans of the smaller square. -/
theorem odd_iff (g : Tests a A S W v H) {x : ℕ} (lo : a^2 < x)
    (hi : x ≤ S+W) (odd : x%2 = 1) :
    Visits x ((a+1)^2) ↔ Visits (S+2) ((a+1)^2) := by
  have xv : Visits x v := by
    by_cases le : x ≤ S
    · exact odd_suffix_transfer g.width g.upper g.merge (S+1) lo le odd (by omega)
    exact g.merge x (by omega) hi odd
  have wide := g.wide
  have seed := g.seed
  have sv := g.merge (S+2) (by omega) (by omega) (by omega)
  exact (via (show 0 < x by omega) xv g.deadline).trans
    (via (show 0 < S+2 by omega) sv g.deadline).symm

/-- Every even start in the outer window gives exactly the same answer.
Only one odd path and one arithmetic continuation remain to test. -/
theorem window_iff (g : Tests a A S W v H) {y : ℕ}
    (start : A < y) (stop : y ≤ A+W) (even : y%2 = 0) :
    Visits y H ↔ Visits (S+2) ((a+1)^2) ∧ Visits (2*(a+1)^2) H := by
  have lower := g.lower
  have room := g.room
  have gap := g.gap
  have upper := g.upper
  have pos : 0 < y := by omega
  obtain ⟨u,hit,par,bound⟩ : ∃ u : ℕ, Visits y u ∧ u%4 = 2 ∧ u ≤ 2*(S+W) := by
    by_cases hz : y%4 = 0
    · exact g.escape y start stop hz
    exact ⟨y,⟨0,rfl⟩,by omega,by omega⟩
  have rise : y ≤ u := by
    obtain ⟨i,hi⟩ := hit
    exact hi ▸ (show y ≤ h^[i] y from (iterate_strictMono pos).monotone (Nat.zero_le _))
  obtain ⟨m,rfl⟩ : ∃ m : ℕ, u = 2*m := ⟨u/2,by omega⟩
  have lo : a^2 < m := by omega
  have odd : m%2 = 1 := by omega
  have small : m ≤ (a+1)^2 := by
    by_cases le : m ≤ S
    · exact le.trans upper.le
    obtain ⟨j,hj⟩ := g.merge m (by omega) (by omega) odd
    have riseM : m ≤ h^[j] m := (iterate_strictMono (show 0 < m by omega)).monotone (Nat.zero_le j)
    exact (riseM.trans_eq hj).trans g.deadline
  rw [via pos hit (show 2*m ≤ H by omega), double_test g lo odd,
    odd_iff g lo (by omega) odd]

/-- Failure rules out the target from the entire prefix, even when the
incoming parity is unknown and earlier squares may already have been hit. -/
theorem exclude_prefix (g : Tests a A S W v H) (width : 19680*A ≤ W^4)
    (evenH : H%2 = 0) (clean : ∀ z : ℕ, A < z → z < H → ¬ IsSquare z)
    (failTest : ¬ (Visits (S+2) ((a+1)^2) ∧ Visits (2*(a+1)^2) H))
    {x : ℕ} (pos : 0 < x) (le : x ≤ A) : ¬ Visits x H := by
  rintro ⟨i,hi⟩
  obtain ⟨_,t,small,cross,rfl⟩ := lands_exists pos le
  have below := g.upper
  have gap := g.gap
  have room := g.room
  have bound : h^[t+1] x ≤ A+W := by
    rw [Function.iterate_succ_apply']
    exact short_landing width (iterate_pos pos t) small
  have hit := (via pos ⟨t+1,rfl⟩ (show h^[t+1] x ≤ H by omega)).mp ⟨i,hi⟩
  obtain ⟨j,hj⟩ := hit
  have p := iterate_pos pos (t+1)
  have par : h^[j] (h^[t+1] x) % 2 = h^[t+1] x % 2 := by
    apply route_parity
    intro k hk
    exact clean _ (cross.trans_le ((iterate_strictMono p).monotone (Nat.zero_le k)))
      ((iterate_strictMono p hk).trans_eq hj)
  rw [hj,evenH] at par
  exact failTest ((window_iff g cross bound par.symm).mp ⟨j,hj⟩)

theorem recurrence
    (many : ∀ B : ℕ, ∃ m a S W v r : ℕ, B ≤ m ∧ 19680*(2*m) ≤ W^4 ∧
      Tests a (2*m) S W v (r^2) ∧ Visits (S+2) ((a+1)^2) ∧ Visits (2*(a+1)^2) (r^2))
    {x : ℕ} (pos : 0 < x) : SquareRecurs x := by
  apply recurs_of_even_windows _ pos
  intro B
  obtain ⟨m,a,S,W,v,r,le,width,g,seed,tail⟩ := many B
  exact ⟨m,W,r,le,width,fun _ lo hi even => (window_iff g lo hi even).mpr ⟨seed,tail⟩⟩

end Erdos414.SplitGate
