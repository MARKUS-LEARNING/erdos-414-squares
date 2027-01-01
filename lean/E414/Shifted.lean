import E414.GateDescent

namespace Erdos414

/-- A common point by D and one path to D suffice. The takeoff 2m
itself supplies a landing since m is odd. -/
theorem shifted_join_iff {m D : ℕ} (hm : m % 2 = 1) :
    EvenJoin (2*m) D D ↔
      (∃ v, EvenJoin (2*m) D v) ∧ ∃ i : ℕ, h^[i] (h (2*m)) = D := by
  have hp : 0 < 2*m := by omega
  have he : h (2*m) % 2 = 0 := by
    rw [h_two_mul (show Odd m from ⟨m/2,by omega⟩)]
    omega
  constructor
  · exact fun j => ⟨⟨D,j⟩,j.2 _ hp le_rfl (lt_h hp) he⟩
  rintro ⟨⟨v,j⟩,i,hi⟩
  obtain ⟨l,hl⟩ := j.2 _ hp le_rfl (lt_h hp) he
  have hli : l ≤ i := by
    by_contra! hlt
    have bad : h^[i] (h (2*m)) < h^[l] (h (2*m)) :=
      iterate_strictMono (hp.trans (lt_h hp)) hlt
    rw [hi,hl] at bad
    exact (not_lt_of_ge j.1) bad
  refine ⟨le_rfl,?_⟩
  intro x hx le gt ev
  obtain ⟨t,ht⟩ := j.2 x hx le gt ev
  exact ⟨(i-l)+t,by rw [Function.iterate_add_apply,ht,← hl,
    ← Function.iterate_add_apply,Nat.sub_add_cancel hli,hi]⟩

/-- The finite odd stretch, its doubled continuation, and local joining
are separate obligations. No adjacent-square requirement on D. -/
theorem shifted_bridge {m b i j D v : ℕ} (hm : m % 2 = 1)
    (odd : ∀ k ≤ i, h^[k] m % 2 = 1) (seed : h^[i+1] m = b^2)
    (path : h^[j] (2*b^2) = D) (join : EvenJoin (2*m) D v) :
    EvenJoin (2*m) D D := by
  have dbl : ∀ k ≤ i+1, h^[k] (2*m) = 2*h^[k] m := by
    intro k
    induction k with
    | zero => intro; rfl
    | succ k ih =>
      intro hk
      have ok := odd k (by omega)
      rw [Function.iterate_succ_apply',Function.iterate_succ_apply',ih (by omega)]
      exact h_two_mul (show Odd (h^[k] m) from ⟨h^[k] m/2,by omega⟩)
  apply (shifted_join_iff hm).mpr
  refine ⟨⟨v,join⟩,j+i,?_⟩
  rw [Function.iterate_add_apply,← Function.iterate_succ_apply,dbl (i+1) le_rfl,seed,path]

theorem shifted_reach {m D a : ℕ} (g : EvenJoin (2*m) D D)
    (ha : 0 < a) (he : a % 2 = 0) (le : a ≤ 2*m)
    (avoid : ∀ i : ℕ, ¬ IsSquare (h^[i] a)) : ∃ i : ℕ, h^[i] a = D := by
  obtain ⟨_,i,hi,hy,rfl⟩ := lands_exists ha le
  have ho := orbit_parity_const a avoid (i+1)
  rw [Function.iterate_succ_apply'] at ho hy
  obtain ⟨t,ht⟩ := g.2 _ (iterate_pos ha i) hi hy (ho.trans he)
  exact ⟨t+(i+1),by rw [Function.iterate_add_apply,Function.iterate_succ_apply',ht]⟩

/-- A common multiple of four excludes every smaller odd avoider.
It need not itself be a square. -/
theorem odd_hits_of_shifted_four
    (g : ∀ B : ℕ, ∃ m D : ℕ, B ≤ m ∧ EvenJoin (2*m) D D ∧ D % 4 = 0) :
    OddHits := by
  intro a ha
  obtain ⟨m,D,le,join,h4⟩ := g a
  by_contra hn
  push Not at hn
  have avoid (i : ℕ) : ¬ IsSquare (h^[i] (2*a)) := by
    rw [shadow_avoiding ha hn]
    have hp := orbit_parity_const a hn i
    exact not_isSquare_of_mod_four (by omega)
  obtain ⟨i,hi⟩ := shifted_reach join (show 0 < 2*a by omega) (by omega) (by omega) avoid
  rw [shadow_avoiding ha hn] at hi
  have hp := orbit_parity_const a hn i
  omega

theorem all_meet_of_shifted_four (mix : SquareCutMix)
    (g : ∀ B : ℕ, ∃ m D : ℕ, B ≤ m ∧ EvenJoin (2*m) D D ∧ D % 4 = 0) :
    AllMeet := by
  by_contra hn
  obtain ⟨a,ha,avoid,_⟩ := (square_cut_rigidity mix).mp hn
  obtain ⟨i,hi⟩ := odd_hits_of_shifted_four g a ha
  exact avoid i hi

theorem recurs_of_shifted_squares
    (g : ∀ B : ℕ, ∃ m D : ℕ, B ≤ m ∧ EvenJoin (2*m) D D ∧ IsSquare D)
    {a : ℕ} (ha : 0 < a) : SquareRecurs a := by
  intro N
  let x := h^[N] a
  have hx : 0 < x := iterate_pos ha N
  obtain ⟨m,D,le,join,sq⟩ := g x
  by_contra hn
  push Not at hn
  have avoid (i : ℕ) : ¬ IsSquare (h^[i] x) := by
    unfold x
    rw [← Function.iterate_add_apply]
    exact hn (i+N) (by omega)
  by_cases he : x % 2 = 0
  · obtain ⟨i,hi⟩ := shifted_reach join hx he (by omega) avoid
    exact avoid i (hi.symm ▸ sq)
  have ho : x % 2 = 1 := by omega
  have no (i : ℕ) : ¬ IsSquare (h^[i] (2*x)) := by
    rw [shadow_avoiding ho avoid]
    have hp := orbit_parity_const x avoid i
    exact not_isSquare_of_mod_four (by omega)
  obtain ⟨i,hi⟩ := shifted_reach join (show 0 < 2*x by omega) (by omega) (by omega) no
  exact no i (hi.symm ▸ sq)

end Erdos414
