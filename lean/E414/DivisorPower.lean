import Mathlib

/-!
# `τ^r ≤ τ_{2^r}` at prime powers (D_full_proof §13, Step 1)

`(ν+1)^r ≤ C(ν + 2^r - 1, ν)`, proved factor by factor:
`(1 + 1/j)^r ≤ 1 + (2^r - 1)/j`, i.e. `(j+1)^r ≤ j^(r-1) (j + 2^r - 1)` for `j ≥ 1`.
-/

namespace Erdos414

/-- Factor inequality: `(j+1)^r ≤ j^(r-1) * (j + 2^r - 1)` for `j ≥ 1`, `r ≥ 1`. -/
theorem factor_ineq (j r : ℕ) (hj : 1 ≤ j) (hr : 1 ≤ r) :
    (j + 1) ^ r ≤ j ^ (r - 1) * (j + 2 ^ r - 1) := by
  -- (j+1)^r = Σ C(r,i) j^(r-i) ≤ j^r + Σ_{i≥1} C(r,i) j^(r-1)
  obtain ⟨s, rfl⟩ : ∃ s, r = s + 1 := ⟨r - 1, by omega⟩
  simp only [Nat.add_sub_cancel]
  rw [add_pow]
  simp only [one_pow, mul_one, Nat.cast_id]
  have h2 : 2 ^ (s + 1) = ∑ i ∈ Finset.range (s + 2), (s + 1).choose i := by
    rw [Nat.sum_range_choose]
  have hpos : 1 ≤ 2 ^ (s + 1) := Nat.one_le_two_pow
  -- bound each term
  have key : ∑ m ∈ Finset.range (s + 1 + 1), j ^ m * (s + 1).choose m
      ≤ ∑ m ∈ Finset.range (s + 1 + 1),
          (if m = s + 1 then j ^ (s + 1) else j ^ s * (s + 1).choose m) := by
    apply Finset.sum_le_sum
    intro m hm
    rw [Finset.mem_range] at hm
    split_ifs with h
    · subst h; simp
    · have : m ≤ s := by omega
      exact Nat.mul_le_mul_right _ (Nat.pow_le_pow_right hj this)
  refine key.trans (le_of_eq ?_)
  rw [Finset.sum_range_succ, if_pos rfl]
  have hrest : ∑ x ∈ Finset.range (s + 1),
      (if x = s + 1 then j ^ (s + 1) else j ^ s * (s + 1).choose x)
      = j ^ s * ∑ x ∈ Finset.range (s + 1), (s + 1).choose x := by
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun x hx => ?_
    rw [if_neg (by rw [Finset.mem_range] at hx; omega)]
  rw [hrest]
  have : ∑ x ∈ Finset.range (s + 1), (s + 1).choose x = 2 ^ (s + 1) - 1 := by
    have hs := Finset.sum_range_succ (fun i => (s + 1).choose i) (s + 1)
    rw [Nat.choose_self, Nat.sum_range_choose] at hs
    omega
  rw [this]
  have : j + 2 ^ (s + 1) - 1 = j + (2 ^ (s + 1) - 1) := by omega
  rw [this]; ring

/-- **`τ(p^ν)^r ≤ τ_{2^r}(p^ν)` (Formalized).** `(ν+1)^r ≤ C(ν + 2^r - 1, ν)`. -/
theorem pow_succ_le_choose (r ν : ℕ) : (ν + 1) ^ r ≤ (ν + 2 ^ r - 1).choose ν := by
  rcases Nat.eq_zero_or_pos r with rfl | hr
  · simp
  induction ν with
  | zero => simp
  | succ ν ih =>
    -- C(ν+1+k-1, ν+1) = C(ν+k-1, ν) * (ν+k) / (ν+1)
    have hk : 1 ≤ 2 ^ r := Nat.one_le_two_pow
    have hrec : (ν + 1 + 2 ^ r - 1).choose (ν + 1) * (ν + 1)
        = (ν + 2 ^ r - 1).choose ν * (ν + 2 ^ r) := by
      have h := Nat.add_one_mul_choose_eq (ν + 2 ^ r - 1) ν
      have e1 : ν + 1 + 2 ^ r - 1 = ν + 2 ^ r - 1 + 1 := by omega
      have e2 : ν + 2 ^ r - 1 + 1 = ν + 2 ^ r := by omega
      rw [e1, ← h, e2, mul_comm]
    have hf := factor_ineq (ν + 1) r (by omega) hr
    -- (ν+2)^r * (ν+1) ≤ (ν+1)^r * (ν + 2^r) ≤ C(ν+k-1,ν) (ν+2^r) = C(..) (ν+1)
    have h1 : (ν + 1 + 1) ^ r * (ν + 1) ≤ (ν + 1) ^ r * (ν + 2 ^ r) := by
      have e3 : ν + 1 + 2 ^ r - 1 = ν + 2 ^ r := by omega
      calc (ν + 1 + 1) ^ r * (ν + 1) ≤ (ν + 1) ^ (r - 1) * (ν + 1 + 2 ^ r - 1) * (ν + 1) :=
            Nat.mul_le_mul_right _ hf
        _ = (ν + 1) ^ r * (ν + 2 ^ r) := by
            rw [e3]
            obtain ⟨s, rfl⟩ : ∃ s, r = s + 1 := ⟨r - 1, by omega⟩
            simp only [Nat.add_sub_cancel, pow_succ]; ring
    have h2 : (ν + 1) ^ r * (ν + 2 ^ r) ≤ (ν + 2 ^ r - 1).choose ν * (ν + 2 ^ r) :=
      Nat.mul_le_mul_right _ ih
    exact Nat.le_of_mul_le_mul_right (h1.trans (h2.trans hrec.ge)) (Nat.succ_pos ν)

end Erdos414
