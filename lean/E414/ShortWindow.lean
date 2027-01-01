import E414.OddBand

namespace Erdos414
open Finset

private def cost (p : ℕ) : ℕ :=
  if p = 2 then 41 else if p = 3 then 10 else if p = 5 then 4 else
  if p = 7 then 3 else if p = 11 ∨ p = 13 then 2 else 1

set_option maxHeartbeats 800000 in
private theorem prime_cost {p : ℕ} (hp : p.Prime) (k : ℕ) :
    (k+1)^4 ≤ cost p * p^k := by
  have base (e : ℕ) (he : e < 6) : (e+1)^4 ≤ cost p * p^e := by
    by_cases small : p < 16
    · have table : ∀ q : Fin 16, q.val.Prime → ∀ j : Fin 6,
          (j.val+1)^4 ≤ cost q.val * q.val^j.val := by decide
      exact table ⟨p,small⟩ hp ⟨e,he⟩
    have hc : cost p = 1 := by unfold cost; split_ifs <;> omega
    rw [hc,one_mul]
    have table : ∀ j : Fin 6, (j.val+1)^4 ≤ 16^j.val := by decide
    exact le_trans (table ⟨e,he⟩) (Nat.pow_le_pow_left (by omega) e)
  induction k with
  | zero => exact base 0 (by decide)
  | succ k ih =>
    by_cases h : k < 5
    · exact base _ (by omega)
    have step : (k+1+1)^4 ≤ 2*(k+1)^4 := by
      obtain ⟨x,rfl⟩ := Nat.exists_eq_add_of_le (show 5 ≤ k by omega)
      ring_nf
      omega
    rw [pow_succ p k,← mul_assoc]
    exact step.trans (by rw [mul_comm 2]; exact Nat.mul_le_mul ih hp.two_le)

/-- Explicit all-integer bound. Only the six primes below 16 incur a cost. -/
theorem tau_fourth {n : ℕ} (hn : 0 < n) : n.divisors.card ^ 4 ≤ 19680*n := by
  have budget : (∏ p ∈ n.primeFactors, cost p) ≤ 19680 := by
    let s := n.primeFactors.filter (· < 16)
    have heq : (∏ p ∈ s, cost p) = ∏ p ∈ n.primeFactors, cost p := by
      apply prod_subset (filter_subset _ _)
      intro p hp hs
      have h : 16 ≤ p := by
        by_contra! hlt
        exact hs (mem_filter.mpr ⟨hp,hlt⟩)
      unfold cost
      split_ifs <;> omega
    rw [← heq]
    have sub : s ⊆ range 16 := fun p hp => mem_range.mpr (mem_filter.mp hp).2
    have total : (∏ p ∈ range 16, cost p) = 19680 := by decide
    exact le_trans (prod_le_prod_of_subset_of_one_le sub (by
      intros; unfold cost; split_ifs <;> omega)) total.le
  rw [Nat.card_divisors hn.ne',← prod_pow]
  calc
    _ ≤ ∏ p ∈ n.primeFactors, cost p * p^n.factorization p := by
      exact prod_le_prod (fun p hp => prime_cost (Nat.prime_of_mem_primeFactors hp) _)
    _ ≤ 19680*n := by
      rw [prod_mul_distrib,← Nat.prod_primeFactors_pow_factorization hn.ne']
      exact Nat.mul_le_mul_right _ budget

/-- Every path from below S+1 enters the width-W interval above S. -/
theorem short_landing {S W m : ℕ} (width : 19680*S ≤ W^4)
    (hp : 0 < m) (le : m ≤ S) : h m ≤ S+W := by
  have small : m.divisors.card ≤ W := by
    by_contra! bad
    have big := Nat.pow_lt_pow_left bad (show 4 ≠ 0 by decide)
    have bound := tau_fourth hp
    omega
  exact Nat.add_le_add le small

def WindowJoin (S W v : ℕ) : Prop :=
  ∀ y : ℕ, S < y → y ≤ S+W → ∃ i : ℕ, h^[i] y = v

theorem prefix_of_window {S W v a : ℕ} (width : 19680*S ≤ W^4)
    (join : WindowJoin S W v) (ha : 0 < a) (le : a ≤ S) :
    ∃ i : ℕ, h^[i] a = v := by
  obtain ⟨_,i,hi,hy,rfl⟩ := lands_exists ha le
  rw [Function.iterate_succ_apply'] at hy
  obtain ⟨j,hj⟩ := join _ hy (short_landing width (iterate_pos ha i) hi)
  exact ⟨j+(i+1),by rw [Function.iterate_add_apply,Function.iterate_succ_apply',hj]⟩

theorem all_meet_of_windows
    (g : ∀ B : ℕ, ∃ S W v : ℕ, B ≤ S ∧ 19680*S ≤ W^4 ∧ WindowJoin S W v) :
    AllMeet := by
  intro a b ha hb
  obtain ⟨S,W,v,le,width,join⟩ := g (a+b)
  obtain ⟨i,hi⟩ := prefix_of_window width join ha (by omega)
  obtain ⟨j,hj⟩ := prefix_of_window width join hb (by omega)
  exact ⟨i,j,hi.trans hj.symm⟩

theorem recurs_of_even_windows
    (g : ∀ B : ℕ, ∃ m W r : ℕ, B ≤ m ∧ 19680*(2*m) ≤ W^4 ∧
      ∀ y : ℕ, 2*m < y → y ≤ 2*m+W → y%2 = 0 → ∃ i : ℕ, h^[i] y = r^2)
    {a : ℕ} (ha : 0 < a) : SquareRecurs a := by
  apply recurs_of_shifted_squares _ ha
  intro B
  obtain ⟨m,W,r,le,width,hit⟩ := g B
  exact ⟨m,r^2,le,⟨le_rfl,fun x hp hx gt he => hit _ gt (short_landing width hp hx) he⟩,
    r,pow_two _⟩

theorem odd_square_before_window_target {S W v a : ℕ} (width : 19680*S ≤ W^4)
    (join : WindowJoin S W v) (even : v%2 = 0) (odd : a%2 = 1) (le : a ≤ S) :
    ∃ i : ℕ, IsSquare (h^[i] a) ∧ h^[i] a < v := by
  have hp : 0 < a := by omega
  obtain ⟨d,hd⟩ := prefix_of_window width join hp le
  obtain ⟨i,lt,sq,_⟩ := square_before_even (d := d) odd (by rw [hd]; exact even)
  exact ⟨i,sq,hd ▸ (show h^[i] a < h^[d] a from iterate_strictMono hp lt)⟩

/-- Transfer a common value in the short suffix to any earlier odd
start in the same gap. No parity switch can occur before the cut. -/
theorem odd_suffix_transfer {a S W v : ℕ} (width : 19680*S ≤ W^4)
    (upper : S < (a+1)^2)
    (joined : ∀ z : ℕ, S < z → z ≤ S+W → z%2 = 1 → ∃ i : ℕ, h^[i] z = v)
    (fuel : ℕ) {y : ℕ} (lo : a^2 < y) (le : y ≤ S) (odd : y%2 = 1)
    (hf : S < y+fuel) : ∃ i : ℕ, h^[i] y = v := by
  induction fuel generalizing y with
  | zero => omega
  | succ n ih =>
    have pos : 0 < y := by omega
    have next := gap_step lo (le.trans_lt upper) odd
    have inc := lt_h pos
    have tail : ∃ j : ℕ, h^[j] (h y) = v := by
      by_cases small : h y ≤ S
      · exact ih (lo.trans inc) small next (by omega)
      exact joined _ (by omega) (short_landing width pos le) next
    obtain ⟨j,hj⟩ := tail
    exact ⟨j+1,by rw [Function.iterate_succ_apply,hj]⟩

/-- One short suffix decides the single path as soon as the odd starts
in that suffix coalesce by the upper square. -/
theorem suffix_seed_iff {a S W v : ℕ} (even : a^2%2 = 0)
    (width : 19680*S ≤ W^4) (lower : a^2 < S) (upper : S < (a+1)^2)
    (deadline : v ≤ (a+1)^2)
    (joined : ∀ z : ℕ, S < z → z ≤ S+W → z%2 = 1 → ∃ i : ℕ, h^[i] z = v) :
    (∃ i : ℕ, h^[i] (a^2+1) = (a+1)^2) ↔ ∃ j : ℕ, h^[j] v = (a+1)^2 := by
  obtain ⟨t,ht⟩ := odd_suffix_transfer width upper joined (S+1) (y := a^2+1)
    (by omega) (by omega) (by omega) (by omega)
  constructor
  · rintro ⟨i,hi⟩
    have le : t ≤ i := by
      by_contra! bad
      have lt : h^[i] (a^2+1) < h^[t] (a^2+1) :=
        iterate_strictMono (show 0 < a^2+1 by omega) bad
      rw [hi,ht] at lt
      exact (not_lt_of_ge deadline) lt
    exact ⟨i-t,by rw [← ht,← Function.iterate_add_apply,Nat.sub_add_cancel le,hi]⟩
  · rintro ⟨j,hj⟩
    exact ⟨j+t,by rw [Function.iterate_add_apply,ht,hj]⟩

theorem band_of_suffix {a S W v : ℕ} (width : 19680*S ≤ W^4)
    (lower : a^2+a ≤ S) (upper : S < (a+1)^2) (deadline : v ≤ (a+1)^2)
    (joined : ∀ z : ℕ, S < z → z ≤ S+W → z%2 = 1 → ∃ i : ℕ, h^[i] z = v) :
    OddBandJoin a := by
  exact ⟨v,deadline,fun y lo hi odd =>
    odd_suffix_transfer width upper joined (S+1) lo (by omega) odd (by omega)⟩

end Erdos414
