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

/-- Only edges which both start and end at 2 modulo 4 matter for
excluding an odd orbit which avoids all squares. -/
def TwoLane (S T : ℕ) : Prop :=
  ∀ z : ℕ, 0 < z → z ≤ S → S < h z → z % 4 = 2 → h z % 4 = 2 →
    ∃ t : ℕ, h^[t] (h z) = 2*T

/-- Even landings divisible by four can be discarded entirely for OddHits.
A doubled odd avoider would always land in residue two. -/
theorem odd_hits_of_two_lane
    (g : ∀ B : ℕ, ∃ S b : ℕ, B ≤ S ∧ TwoLane S (b^2)) : OddHits := by
  intro a ha
  by_contra hn
  push Not at hn
  obtain ⟨S,b,le,cap⟩ := g (2*a)
  have pos : 0 < 2*a := by omega
  obtain ⟨_,i,hi,hy,rfl⟩ := lands_exists pos le
  have h2 : h^[i+1] (2*a) % 4 = 2 := by
    rw [shadow_avoiding ha hn]
    have hp := orbit_parity_const a hn (i+1)
    omega
  rw [Function.iterate_succ_apply'] at hy h2
  have h0 : h^[i] (2*a) % 4 = 2 := by
    rw [shadow_avoiding ha hn]
    have hp := orbit_parity_const a hn i
    omega
  obtain ⟨t,ht⟩ := cap _ (iterate_pos pos i) hi hy h0 h2
  have hd : h^[t+(i+1)] (2*a) = 2*b^2 := by
    rw [Function.iterate_add_apply,Function.iterate_succ_apply',ht]
  rw [shadow_avoiding ha hn] at hd
  apply hn (t+(i+1))
  have eq : h^[t+(i+1)] a = b^2 := by omega
  rw [eq]
  exact ⟨b,pow_two _⟩

theorem all_meet_of_two_lane (mix : SquareCutMix)
    (g : ∀ B : ℕ, ∃ S b : ℕ, B ≤ S ∧ TwoLane S (b^2)) : AllMeet := by
  by_contra hn
  obtain ⟨a,ha,avoid,_⟩ := (square_cut_rigidity mix).mp hn
  obtain ⟨i,hi⟩ := odd_hits_of_two_lane g a ha
  exact avoid i hi

theorem double_of_half_hit {a y t : ℕ} (lo : a^2 < y) (odd : y % 2 = 1)
    (hit : h^[t] y = (a+1)^2) : h^[t] (2*y) = 2*(a+1)^2 := by
  induction t generalizing y with
  | zero =>
    change y = (a+1)^2 at hit
    exact congrArg (fun z => 2*z) hit
  | succ t ih =>
    have pos : 0 < y := by omega
    have inc : y < h^[t+1] y := iterate_strictMono pos (Nat.zero_lt_succ t)
    have next := gap_step lo (by omega) odd
    rw [Function.iterate_succ_apply] at hit
    rw [Function.iterate_succ_apply,h_two_mul (show Odd y from ⟨y/2,by omega⟩)]
    exact ih (lo.trans (lt_h pos)) next hit

/-- Exact transfer. No hypothesis on takeoffs divisible by four or
on a square at the lower boundary is used. -/
theorem shifted_lane_iff {a : ℕ} (even : a^2 % 2 = 0) :
    TwoLane (2*(a^2-1)) ((a+1)^2) ↔
      ∀ m : ℕ, 0 < m → m ≤ a^2 → a^2 < h m → m % 2 = 1 → h m % 2 = 1 →
        ∃ i : ℕ, h^[i] (h m) = (a+1)^2 := by
  constructor
  · intro cap m hp le gt ho hy
    have eq := h_two_mul (show Odd m from ⟨m/2,by omega⟩)
    obtain ⟨t,ht⟩ := cap (2*m) (by omega) (by omega) (by omega) (by omega) (by omega)
    rw [eq] at ht
    exact half_of_double_hit gt hy ht
  · intro cap z hp le gt hz hy
    obtain ⟨m,ho,rfl⟩ : ∃ m, Odd m ∧ z = 2*m :=
      ⟨z/2,⟨z/4,by omega⟩,by omega⟩
    rw [h_two_mul ho] at gt hy ⊢
    have hi : a^2 < h m := by omega
    have hh : h m % 2 = 1 := by omega
    obtain ⟨t,ht⟩ := cap m (by omega) (by omega) hi (by omega) hh
    exact ⟨t,double_of_half_hit hi hh ht⟩

end Erdos414
