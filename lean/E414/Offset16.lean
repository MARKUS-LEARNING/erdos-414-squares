import E414.Predecessor
import E414.Gates

namespace Erdos414

theorem offset16_coprime {b : ℕ} (lo : 4 < b) (odd : b%2 = 1) :
    Nat.Coprime (b-4) (b+4) := by
  have ho : Odd (b-4) := ⟨(b-4)/2,by omega⟩
  have hc : Nat.Coprime (b-4) 8 :=
    Nat.Coprime.pow_right 3 ((Nat.coprime_two_left.mpr ho).symm)
  let d := Nat.gcd (b-4) (b+4)
  have left : d ∣ b-4 := Nat.gcd_dvd_left _ _
  have right : d ∣ b+4 := Nat.gcd_dvd_right _ _
  have diff := Nat.dvd_sub right left
  rw [show b+4-(b-4) = 8 by omega] at diff
  have one := Nat.dvd_gcd left diff
  rw [hc.gcd_eq_one] at one
  exact Nat.eq_one_of_dvd_one one

theorem offset16_iff {b : ℕ} (lo : 4 < b) (odd : b%2 = 1) :
    h (b^2-16) = b^2 ↔ (b-4).divisors.card * (b+4).divisors.card = 16 := by
  have eq : b^2 = (b-4)*(b+4)+16 := by
    obtain ⟨k,hk⟩ := Nat.exists_eq_add_of_le (show 4 ≤ b by omega)
    rw [hk, Nat.add_sub_cancel_left]
    ring
  unfold h
  rw [eq, Nat.add_sub_cancel, Nat.Coprime.card_divisors_mul (offset16_coprime lo odd)]
  omega

theorem odd_hits_of_offset16
    (g : ∀ B : ℕ, ∃ L b : ℕ, B ≤ L ∧ 4 < b ∧ b%2 = 1 ∧
      Qualified 1 L (b^2-16) ∧ (b-4).divisors.card * (b+4).divisors.card = 16) :
    OddHits := by
  apply odd_hits_of_qualified_feeders
  intro B
  obtain ⟨L,b,le,lo,odd,q,f⟩ := g B
  refine ⟨L,b^2-16,le,q,?_⟩
  rw [(offset16_iff lo odd).mpr f]
  exact ⟨b,pow_two _⟩

/-- Any proposed qualified point must have a chain of earlier terms.
This lower bound works for any offset and uses no information about
the step at the candidate itself. -/
theorem qualified_chain {L n H W : ℕ} (pos : 0 < L)
    (gap : ∀ x, L ≤ x → x < H → ¬ IsSquare x)
    (q : Qualified (L%2) L n) (lt : n < H) (width : 19680*H ≤ W^4) :
    ∃ i : ℕ, h^[i] L = n ∧ n ≤ L+i*W := by
  obtain ⟨i,hi⟩ := reaches_qualified pos gap q lt
  have bound : ∀ j : ℕ, j ≤ i → h^[j] L ≤ L+j*W := by
    intro j
    induction j with
    | zero => intro; simp
    | succ j ih =>
      intro hj
      have le : j ≤ i := by omega
      have small : h^[j] L ≤ h^[i] L := (iterate_strictMono pos).monotone le
      have hw : 19680*h^[j] L ≤ W^4 := by omega
      have inc := short_landing hw (iterate_pos pos j) le_rfl
      have prev := ih le
      rw [Function.iterate_succ_apply', Nat.succ_mul]
      omega
  exact ⟨i,hi,hi ▸ bound i le_rfl⟩

/-- With a common landing by the target, one odd ancestor
below the cut suffices. The target may be the feeder itself if the
common landing is early enough. -/
theorem seed_iff_ancestor {a S W v n : ℕ} (even : a^2%2 = 0)
    (width : 19680*S ≤ W^4) (lower : a^2 < S) (upper : S < (a+1)^2)
    (deadline : v ≤ n)
    (joined : ∀ z : ℕ, S < z → z ≤ S+W → z%2 = 1 → ∃ i : ℕ, h^[i] z = v) :
    (∃ i : ℕ, h^[i] (a^2+1) = n) ↔
    ∃ x : ℕ, a^2 < x ∧ x ≤ S ∧ x%2 = 1 ∧ ∃ i : ℕ, h^[i] x = n := by
  constructor
  · exact fun hit => ⟨a^2+1,by omega,by omega,by omega,hit⟩
  rintro ⟨x,lo,le,odd,i,hi⟩
  obtain ⟨t,ht⟩ := odd_suffix_transfer width upper joined (S+1) lo le odd (by omega)
  obtain ⟨j,hj⟩ := odd_suffix_transfer width upper joined (S+1) (y := a^2+1)
    (by omega) (by omega) (by omega) (by omega)
  have bound : t ≤ i := by
    by_contra! bad
    have lt : h^[i] x < h^[t] x := iterate_strictMono (show 0 < x by omega) bad
    rw [hi,ht] at lt
    exact (not_lt_of_ge deadline) lt
  exact ⟨i-t+j,by rw [Function.iterate_add_apply,hj,← ht,← Function.iterate_add_apply,
    Nat.sub_add_cancel bound,hi]⟩

/-- One ancestor reaching the direct predecessor, together with local
merging by the upper square, captures every odd landing at the lower
square. No weighted loss hypothesis is needed. -/
theorem odd_gate_of_offset16 {a S W v x : ℕ} (lo : 4 < a+1) (odd : (a+1)%2 = 1)
    (width : 19680*S ≤ W^4) (room : a^2+W ≤ S) (upper : S < (a+1)^2)
    (deadline : v ≤ (a+1)^2)
    (joined : ∀ z : ℕ, S < z → z ≤ S+W → z%2 = 1 → ∃ i : ℕ, h^[i] z = v)
    (start : a^2 < x) (le : x ≤ S) (par : x%2 = 1)
    (path : ∃ i : ℕ, h^[i] x = (a+1)^2-16)
    (direct : (a+1-4).divisors.card * (a+1+4).divisors.card = 16) :
    OddGate a := by
  obtain ⟨i,hi⟩ := path
  have hit : h^[i+1] x = (a+1)^2 := by
    rw [Function.iterate_succ_apply',hi,(offset16_iff lo odd).mpr direct]
  have even : a^2%2 = 0 := by rw [pow_two,Nat.mul_mod,show a%2 = 0 by omega]
  have lower : a^2 < S := start.trans_le le
  have seed := (seed_iff_ancestor even width lower upper deadline joined).mpr
    ⟨x,start,le,par,i+1,hit⟩
  obtain ⟨u,hu⟩ := (suffix_seed_iff even width lower upper deadline joined).mp seed
  refine ⟨by rw [pow_two,Nat.mul_mod,odd],?_⟩
  intro m pos small cross ho
  have inc := short_landing (S := a^2) (W := W) (by omega) pos small
  obtain ⟨j,hj⟩ := odd_suffix_transfer width upper joined (S+1) cross
    (inc.trans room) ho (by omega)
  exact ⟨u+j,by rw [Function.iterate_add_apply,hj,hu]⟩

/-- A local first miss beyond a full crossing window is the global first
miss. If it lies below the target, it has no positive predecessor. -/
theorem first_miss_of_window {S W v m : ℕ} (width : 19680*S ≤ W^4)
    (room : S+W < m) (below : m < v)
    (good : ∀ y : ℕ, S < y → y < m → ∃ i : ℕ, h^[i] y = v)
    (miss : Miss v m) :
    (∀ a : ℕ, 0 < a → a < m → ∃ i : ℕ, h^[i] a = v) ∧
    (∀ x : ℕ, 0 < x → h x ≠ m) := by
  have earlier : ∀ a : ℕ, 0 < a → a < m → ∃ i : ℕ, h^[i] a = v := by
    intro a pos lt
    by_cases le : a ≤ S
    · exact prefix_of_window width (fun y hy small => good y hy (small.trans_lt room)) pos le
    exact good a (by omega) lt
  refine ⟨earlier,?_⟩
  intro x pos step
  have lt := lt_h pos
  obtain ⟨i,hi⟩ := earlier x pos (by omega)
  cases i with
  | zero => change x = v at hi; omega
  | succ i =>
    rw [Function.iterate_succ_apply,step] at hi
    exact miss ⟨i,hi⟩

end Erdos414
