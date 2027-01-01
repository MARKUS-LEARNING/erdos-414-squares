import E414.SameParity

/-! Conditional rigidity at horizontal cuts. A crossing is labelled by its
landing parity, so a square at the takeoff point has already flipped it. -/
namespace Erdos414

def Lands (a H y : ℕ) : Prop :=
  ∃ i : ℕ, h^[i] a ≤ H ∧ H < y ∧ h^[i+1] a = y

/-- Pair-dependent eventual confluence, without a rate. -/
def CutMix : Prop :=
  ∀ a b : ℕ, 0 < a → 0 < b → ∃ K : ℕ, ∀ H ≥ K, ∀ y z : ℕ,
    Lands a H y → Lands b H z → y % 2 = z % 2 → Meets a b

theorem lands_exists {a H : ℕ} (ha : 0 < a) (hle : a ≤ H) : ∃ y, Lands a H y := by
  classical
  have grows (k : ℕ) : k < h^[k] a := by
    induction k with
    | zero => exact ha
    | succ k ih =>
      rw [Function.iterate_succ_apply']
      exact Nat.lt_of_succ_le (Nat.succ_le_of_lt (lt_of_le_of_lt
        (Nat.succ_le_of_lt ih) (lt_h (iterate_pos ha k))))
  have ex : ∃ k : ℕ, H < h^[k] a := ⟨H, grows H⟩
  have hi := Nat.find_spec ex
  cases e : Nat.find ex with
  | zero =>
    rw [e] at hi
    exact False.elim (hi.not_ge hle)
  | succ i =>
    rw [e] at hi
    exact ⟨_, i, le_of_not_gt (Nat.find_min ex (show i < Nat.find ex by omega)), hi, rfl⟩

theorem Meets.symm' {a b : ℕ} (h : Meets a b) : Meets b a := by
  obtain ⟨i,j,e⟩ := h
  exact ⟨j,i,e.symm⟩

/-- Under CutMix, disjoint paths cannot visit any square sufficiently late.
At a square on the first path the second path crosses both cuts in one step. -/
theorem avoiding_tail_of_pair {a b : ℕ} (ha : 0 < a) (hb : 0 < b)
    (pair : ∃ K : ℕ, ∀ H ≥ K, ∀ y z : ℕ,
      Lands a H y → Lands b H z → y % 2 = z % 2 → Meets a b)
    (hne : ¬ Meets a b) : ∃ i : ℕ, ∀ t : ℕ, ¬ IsSquare (h^[t] (h^[i] a)) := by
  obtain ⟨K, hk⟩ := pair
  obtain ⟨_,i,_,hi,rfl⟩ := lands_exists ha (show a ≤ a+b+K by omega)
  refine ⟨i+1, ?_⟩
  intro t hs
  rw [← Function.iterate_add_apply, show t+(i+1) = (t+i)+1 by omega] at hs
  let r := t+i
  let n := h^[r+1] a
  have hbig : a+b+K < n :=
    hi.trans_le ((iterate_strictMono ha).monotone (show i+1 ≤ r+1 by unfold r; omega))
  obtain ⟨y,j,hj,hy,ey⟩ := lands_exists hb (show b ≤ n-1 by omega)
  have hny : n < y := by
    have : y ≠ n := fun e => hne ⟨r+1,j+1,(ey.trans e).symm⟩
    omega
  have hpre : Lands a (n-1) n := by
    have hr : h^[r] a < n := iterate_strictMono ha (Nat.lt_succ_self r)
    exact ⟨r, by omega, by omega, rfl⟩
  have hpost : Lands a n (h n) := by
    exact ⟨r+1, le_rfl, lt_h (iterate_pos ha _), Function.iterate_succ_apply' h (r+1) a⟩
  have h1 : n % 2 ≠ y % 2 := fun e =>
    hne (hk (n-1) (by omega) n y hpre ⟨j,hj,hy,ey⟩ e)
  have h2 : h n % 2 ≠ y % 2 := fun e =>
    hne (hk n (by omega) _ _ hpost ⟨j,by omega,hny,ey⟩ e)
  have hf : h n % 2 ≠ n % 2 := square_flips (by omega) hs
  omega

theorem avoiding_tail (mix : CutMix) {a b : ℕ} (ha : 0 < a) (hb : 0 < b)
    (hne : ¬ Meets a b) : ∃ i : ℕ, ∀ t : ℕ, ¬ IsSquare (h^[t] (h^[i] a)) :=
  avoiding_tail_of_pair ha hb (mix a b ha hb) hne

/-- A permanently odd orbit and its double exhaust every positive start
under CutMix. The dichotomy is by eventual common tails. -/
theorem two_classes (mix : CutMix) {m : ℕ} (hm : m % 2 = 1)
    (avoid : ∀ t : ℕ, ¬ IsSquare (h^[t] m)) (a : ℕ) (ha : 0 < a) :
    Meets a m ∨ Meets a (2*m) := by
  obtain ⟨K,hK⟩ := mix a m ha (by omega)
  obtain ⟨J,hJ⟩ := mix a (2*m) ha (by omega)
  let H := a+2*m+K+J
  obtain ⟨y,hy⟩ := lands_exists ha (show a ≤ H by unfold H; omega)
  obtain ⟨z,hz⟩ := lands_exists (show 0 < m by omega) (show m ≤ H by unfold H; omega)
  obtain ⟨w,hw⟩ := lands_exists (show 0 < 2*m by omega) (show 2*m ≤ H by unfold H; omega)
  by_cases e : y % 2 = z % 2
  · exact Or.inl (hK H (by unfold H; omega) y z hy hz e)
  right
  apply hJ H (by unfold H; omega) y w hy hw
  obtain ⟨i,_,_,rfl⟩ := hz
  obtain ⟨j,_,_,rfl⟩ := hw
  rw [shadow_avoiding hm avoid]
  rw [orbit_parity_const m avoid] at e
  omega

def ShadowSplit : Prop :=
  ∃ m : ℕ, m % 2 = 1 ∧ (∀ t : ℕ, ¬ IsSquare (h^[t] m)) ∧
    ¬ Meets m (2*m) ∧ (∀ t : ℕ, h^[t] (2*m) = 2*h^[t] m ∧ h^[t] (2*m) % 4 = 2) ∧
    ∀ a : ℕ, 0 < a → Meets a m ∨ Meets a (2*m)

theorem shadow_split_iff (mix : CutMix) : ¬ AllMeet ↔ ShadowSplit := by
  constructor
  · intro hn
    unfold AllMeet at hn
    push Not at hn
    obtain ⟨a,b,ha,hb,hab⟩ := hn
    obtain ⟨i,hi⟩ := avoiding_tail mix ha hb hab
    obtain ⟨j,hj⟩ := avoiding_tail mix hb ha (fun e => hab e.symm')
    let u := h^[i] a
    let v := h^[j] b
    have hu : 0 < u := iterate_pos ha _
    have hv : 0 < v := iterate_pos hb _
    have diff : u % 2 ≠ v % 2 := by
      obtain ⟨K,hk⟩ := mix u v hu hv
      obtain ⟨_,s,hs,hs',rfl⟩ := lands_exists hu (show u ≤ u+v+K by omega)
      obtain ⟨_,t,ht,ht',rfl⟩ := lands_exists hv (show v ≤ u+v+K by omega)
      intro e
      obtain ⟨p,q,he⟩ := hk (u+v+K) (by omega) _ _ ⟨s,hs,hs',rfl⟩ ⟨t,ht,ht',rfl⟩
        (by rw [orbit_parity_const u hi, orbit_parity_const v hj, e])
      exact hab ⟨p+i,q+j,by rw [Function.iterate_add_apply, Function.iterate_add_apply]; exact he⟩
    have ex : ∃ m : ℕ, m % 2 = 1 ∧ ∀ t : ℕ, ¬ IsSquare (h^[t] m) := by
      by_cases h : u % 2 = 1
      · exact ⟨u,h,hi⟩
      · exact ⟨v,by omega,hj⟩
    obtain ⟨m,hm,avoid⟩ := ex
    refine ⟨m,hm,avoid,?_,?_,two_classes mix hm avoid⟩
    · intro e
      obtain ⟨t,ht⟩ := odd_hit_of_double_meets hm e
      exact avoid t ht
    · intro t
      have hodd := orbit_parity_const m avoid t
      rw [shadow_avoiding hm avoid]
      exact ⟨rfl,by omega⟩
  · rintro ⟨m,hm,_,hne,_⟩ H
    exact hne (H m (2*m) (by omega) (by omega))

theorem all_meet_of_cut_mix_recurs (mix : CutMix) {a : ℕ} (ha : 0 < a)
    (recurs : SquareRecurs a) : AllMeet := by
  intro b c hb hc
  have meet (z : ℕ) (hz : 0 < z) : Meets a z := by
    by_contra hn
    obtain ⟨i,hi⟩ := avoiding_tail mix ha hz hn
    obtain ⟨k,hk,hs⟩ := recurs i
    apply hi (k-i)
    rw [← Function.iterate_add_apply, Nat.sub_add_cancel hk]
    exact hs
  obtain ⟨i,j,e⟩ := meet b hb
  obtain ⟨p,q,f⟩ := meet c hc
  refine ⟨p+j,i+q,?_⟩
  rw [Function.iterate_add_apply, Function.iterate_add_apply, ← e, ← f,
    ← Function.iterate_add_apply, ← Function.iterate_add_apply, Nat.add_comm p i]

end Erdos414
