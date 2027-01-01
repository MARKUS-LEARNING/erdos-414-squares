import E414.Shifted

namespace Erdos414
open Finset

/-- Pair divisors, counting only odd candidates below a. -/
theorem odd_step_bound {a m : ℕ} (even : a % 2 = 0) (odd : m % 2 = 1)
    (lt : m < a^2) : h m < a^2 + a := by
  let S := (range (a/2)).image (fun i : ℕ => 2*i+1)
  have small (d : ℕ) (hd : d ∣ m) (hl : d < a) : d ∈ S := by
    have ho : d % 2 = 1 := by
      by_contra hn
      obtain ⟨e,he⟩ := hd
      have hz : d % 2 = 0 := by omega
      rw [he,Nat.mul_mod,hz] at odd
      simp at odd
    exact mem_image.mpr ⟨d/2,mem_range.mpr (by omega),by omega⟩
  have sub : m.divisors ⊆ S ∪ S.image (fun e : ℕ => m/e) := by
    intro d hd
    have dvd := Nat.dvd_of_mem_divisors hd
    rw [mem_union]
    by_cases hl : d < a
    · exact Or.inl (small d dvd hl)
    obtain ⟨e,he⟩ := dvd
    have ep : 0 < e := by
      by_contra! hn
      have ez : e = 0 := by omega
      rw [ez,Nat.mul_zero] at he
      omega
    have el : e < a := by
      by_contra! hn
      have ge : a*a ≤ d*e := Nat.mul_le_mul (by omega) hn
      nlinarith
    exact Or.inr (mem_image.mpr ⟨e,small e ⟨d,by rw [he,mul_comm]⟩ el,
      by rw [he,Nat.mul_div_cancel _ ep]⟩)
  have bound : S.card ≤ a/2 := by
    exact card_image_le.trans (le_of_eq (card_range _))
  have hc : m.divisors.card ≤ a := calc
    _ ≤ (S ∪ S.image (fun e : ℕ => m/e)).card := card_le_card sub
    _ ≤ S.card + (S.image (fun e : ℕ => m/e)).card := card_union_le _ _
    _ ≤ S.card + S.card := Nat.add_le_add_left card_image_le _
    _ ≤ a := by omega
  unfold h
  omega

/-- All odd numbers strictly between a² and a²+a merge by (a+1)². -/
def OddBandJoin (a : ℕ) : Prop :=
  ∃ v ≤ (a+1)^2, ∀ y : ℕ, a^2 < y → y < a^2+a → y%2 = 1 →
    ∃ t : ℕ, h^[t] y = v

theorem band_to_lane {a : ℕ} (ha : 2 ≤ a) (even : a%2 = 0)
    (join : OddBandJoin a) (seed : ∃ i : ℕ, h^[i] (a^2+1) = (a+1)^2) :
    TwoLane (2*(a^2-1)) ((a+1)^2) := by
  have par : a^2%2 = 0 := by rw [pow_two,Nat.mul_mod,even]; simp
  obtain ⟨v,le,meet⟩ := join
  obtain ⟨t,ht⟩ := meet (a^2+1) (by omega) (by omega) (by omega)
  obtain ⟨i,hi⟩ := seed
  have hti : t ≤ i := by
    by_contra! bad
    have lt : h^[i] (a^2+1) < h^[t] (a^2+1) :=
      iterate_strictMono (show 0 < a^2+1 by omega) bad
    rw [hi,ht] at lt
    exact (not_lt_of_ge le) lt
  apply (shifted_lane_iff par).mpr
  intro m _ hm lo ho hy
  obtain ⟨l,hl⟩ := meet _ lo (odd_step_bound even ho (by omega)) hy
  exact ⟨(i-t)+l,by rw [Function.iterate_add_apply,hl,← ht,
    ← Function.iterate_add_apply,Nat.sub_add_cancel hti,hi]⟩

def LateBands : Prop :=
  ∀ B : ℕ, ∃ a : ℕ, B ≤ a ∧ 2 ≤ a ∧ a%2 = 0 ∧ OddBandJoin a ∧
    ∃ i : ℕ, h^[i] (a^2+1) = (a+1)^2

theorem odd_hits_of_bands (bands : LateBands) : OddHits := by
  apply odd_hits_of_two_lane
  intro B
  obtain ⟨a,le,ha,even,join,seed⟩ := bands B
  have big : a+1 ≤ a^2 := by nlinarith
  exact ⟨2*(a^2-1),a+1,by omega,band_to_lane ha even join seed⟩

theorem all_meet_of_bands (mix : SquareCutMix) (bands : LateBands) : AllMeet := by
  by_contra hn
  obtain ⟨a,ha,avoid,_⟩ := (square_cut_rigidity mix).mp hn
  obtain ⟨i,hi⟩ := odd_hits_of_bands bands a ha
  exact avoid i hi

end Erdos414
