import E414.SquareCuts

/-! Reduce universal merging to comparisons against one fixed orbit.
The residue-four return condition is necessary even without any mixing. -/
namespace Erdos414

def FourReturns (a : ℕ) : Prop :=
  ∀ N : ℕ, ∃ i ≥ N, h^[i] a % 4 = 0

def AnchorMix (a : ℕ) : Prop :=
  ∀ b : ℕ, 0 < b → ∃ K : ℕ, ∀ H ≥ K, IsSquare H → ∀ y z : ℕ,
    Lands a H y → Lands b H z → y % 2 = z % 2 → Meets a b

/-- Only compare landings 0 mod 4 on the anchor to 2 mod 4 on a competitor.
This version uses all sufficiently high cuts, not just squares. -/
def CrossFour (a : ℕ) : Prop :=
  ∀ b : ℕ, 0 < b → ∃ K : ℕ, ∀ H ≥ K, ∀ y z : ℕ,
    Lands a H y → Lands b H z → y % 4 = 0 → z % 4 = 2 → Meets a b

theorem four_returns_of_odd_hits (hits : OddHits) (a : ℕ) : FourReturns a := by
  intro N
  obtain ⟨j,hj⟩ := reaches_four_of_odd_hits hits (h^[N] a)
  exact ⟨j+N, by omega, by rw [Function.iterate_add_apply]; exact hj⟩

theorem late_four_landing {a : ℕ} (ha : 0 < a) (hr : FourReturns a) (K : ℕ) :
    ∃ H ≥ K, ∃ y, Lands a H y ∧ y % 4 = 0 := by
  obtain ⟨_,i,_,hi,rfl⟩ := lands_exists ha (show a ≤ a+K by omega)
  obtain ⟨j,hj,hfour⟩ := hr (i+2)
  have hu : K ≤ h^[j-1] a :=
    le_trans (show K ≤ h^[i+1] a by omega)
      ((iterate_strictMono ha).monotone (show i+1 ≤ j-1 by omega))
  have hl : h^[j-1] a < h^[j] a := iterate_strictMono ha (show j-1 < j by omega)
  exact ⟨_,hu,_,⟨j-1,le_rfl,hl,by rw [Nat.sub_add_cancel (show 1 ≤ j by omega)]⟩,hfour⟩

theorem odd_hits_iff_four_returns {a : ℕ} (ha : 0 < a) (cross : CrossFour a) :
    OddHits ↔ FourReturns a := by
  refine ⟨fun h => four_returns_of_odd_hits h a, ?_⟩
  intro hr m hm
  by_contra hn
  push Not at hn
  have two (t : ℕ) : h^[t] (2*m) % 4 = 2 := by
    rw [shadow_avoiding hm hn]
    have hh := orbit_parity_const m hn t
    omega
  obtain ⟨K,hK⟩ := cross (2*m) (by omega)
  obtain ⟨H,hH,y,hy,fy⟩ := late_four_landing ha hr (K+2*m)
  obtain ⟨z,hz⟩ := lands_exists (show 0 < 2*m by omega) (show 2*m ≤ H by omega)
  have fz : z % 4 = 2 := by
    obtain ⟨j,_,_,rfl⟩ := hz
    exact two _
  obtain ⟨i,j,e⟩ := hK H (by omega) y z hy hz fy fz
  obtain ⟨k,hk,hfour⟩ := hr i
  have ht := two ((k-i)+j)
  rw [Function.iterate_add_apply, ← e, ← Function.iterate_add_apply, Nat.sub_add_cancel hk] at ht
  omega

theorem anchor_cross_four {a : ℕ} (ha : 0 < a) (mix : AnchorMix a) : CrossFour a := by
  intro b hb
  obtain ⟨K,hK⟩ := extend_square_cuts ha hb (mix b hb)
  exact ⟨K, fun H hH y z hy hz fy fz => hK H hH y z hy hz (by omega)⟩

theorem all_meet_iff_anchor {a : ℕ} (ha : 0 < a) :
    AllMeet ↔ AnchorMix a ∧ FourReturns a := by
  constructor
  · intro h
    exact ⟨fun b hb => ⟨0, fun _ _ _ _ _ _ _ _ => h a b ha hb⟩,
      four_returns_of_odd_hits (odd_hits_of_all_meet h) a⟩
  rintro ⟨mix,hr⟩
  have hits := (odd_hits_iff_four_returns ha (anchor_cross_four ha mix)).mpr hr
  have meet (b : ℕ) (hb : 0 < b) : Meets a b := by
    by_contra hn
    obtain ⟨K,hK⟩ := extend_square_cuts ha hb (mix b hb)
    obtain ⟨i,avoid⟩ := avoiding_tail_of_pair ha hb ⟨K,hK⟩ hn
    have even : h^[i] a % 2 = 0 := by
      by_contra he
      obtain ⟨t,ht⟩ := hits _ (show h^[i] a % 2 = 1 by omega)
      exact avoid t ht
    obtain ⟨j,avoid'⟩ := avoiding_tail_of_pair hb ha
      ⟨K, fun H hH z y hz hy e => (hK H hH y z hy hz e.symm).symm'⟩ (fun h => hn h.symm')
    have even' : h^[j] b % 2 = 0 := by
      by_contra he
      obtain ⟨t,ht⟩ := hits _ (show h^[j] b % 2 = 1 by omega)
      exact avoid' t ht
    let H := K + h^[i] a + h^[j] b
    obtain ⟨_,p,hp,hp',rfl⟩ := lands_exists (iterate_pos ha i)
      (show h^[i] a ≤ H by unfold H; omega)
    obtain ⟨_,q,hq,hq',rfl⟩ := lands_exists (iterate_pos hb j)
      (show h^[j] b ≤ H by unfold H; omega)
    apply hn
    apply hK H (by unfold H; omega) (h^[p+1] (h^[i] a)) (h^[q+1] (h^[j] b))
    · exact ⟨p+i,by rw [Function.iterate_add_apply]; exact hp,hp',
        by rw [show p+i+1 = p+1+i by omega, Function.iterate_add_apply]⟩
    · exact ⟨q+j,by rw [Function.iterate_add_apply]; exact hq,hq',
        by rw [show q+j+1 = q+1+j by omega, Function.iterate_add_apply]⟩
    · rw [orbit_parity_const _ avoid, orbit_parity_const _ avoid', even, even']
  intro b c hb hc
  obtain ⟨i,j,e⟩ := meet b hb
  obtain ⟨p,q,f⟩ := meet c hc
  exact ⟨p+j,i+q,by rw [Function.iterate_add_apply, Function.iterate_add_apply, ← e, ← f,
    ← Function.iterate_add_apply, ← Function.iterate_add_apply, Nat.add_comm p i]⟩

end Erdos414
