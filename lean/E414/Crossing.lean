import E414.AnnularDynamics
import E414.Feeders
/-!
# The crossing identity

`a k` counts the shifts `1 ≤ j ≤ 2k-1` with `τ(k² - j) ≥ j` (Li's entry set before deduplication).
`crossCount y` counts the `m < y` whose step `m ↦ h m = m + τ m` reaches `y` or beyond.

Main theorem (`a_eq_crossCount`): `a k = crossCount (k^2)` for every `k ≥ 1`.
`a_eq_a'` shows that the shift `j = 2k-1` never counts (`τ(c²) ≤ 2c-1`), so `a k` is also the
count over `1 ≤ j ≤ 2k-2`, the definition used in `theory/sigma_a_constant.md`.
So `∑_{k ≤ K} a k = ∑_{k ≤ K} crossCount (k^2)`: the sum of the `a k` is the total number of
`h`-steps that cross a square, counted at the square they cross. The proof uses that a step
from below `(k-1)²` never reaches `k²` (`h_lt_succ_sq`).
-/

namespace Erdos414
open Finset

/-- Number of shifts `1 ≤ j ≤ 2k-1` with `τ(k² - j) ≥ j`. -/
def a (k : ℕ) : ℕ :=
  ((Finset.Icc 1 (2 * k - 1)).filter (fun j => j ≤ (k ^ 2 - j).divisors.card)).card

/-- Number of `m < y` with `h m ≥ y`: the steps that pass over or land on `y`. -/
def crossCount (y : ℕ) : ℕ :=
  ((Finset.range y).filter (fun m => y ≤ h m)).card

theorem a_eq_crossCount {k : ℕ} (hk : 1 ≤ k) : a k = crossCount (k ^ 2) := by
  unfold a crossCount
  have hsq : (k - 1) ^ 2 + (2 * k - 1) = k ^ 2 := by
    obtain ⟨c, rfl⟩ : ∃ c, k = c + 1 := ⟨k - 1, by omega⟩
    simp only [Nat.add_sub_cancel]
    have : 2 * (c + 1) - 1 = 2 * c + 1 := by omega
    rw [this]; ring
  apply Finset.card_nbij' (fun j => k ^ 2 - j) (fun m => k ^ 2 - m)
  · intro j hj
    simp only [Finset.coe_filter, Finset.mem_Icc, Set.mem_ofPred_eq] at hj
    simp only [Finset.coe_filter, Finset.mem_range, Set.mem_ofPred_eq]
    obtain ⟨⟨h1, h2⟩, h3⟩ := hj
    refine ⟨by omega, ?_⟩
    unfold h; omega
  · intro m hm
    simp only [Finset.coe_filter, Finset.mem_range, Set.mem_ofPred_eq] at hm
    simp only [Finset.coe_filter, Finset.mem_Icc, Set.mem_ofPred_eq]
    obtain ⟨h1, h2⟩ := hm
    have hge : (k - 1) ^ 2 ≤ m := by
      by_contra hlt
      push Not at hlt
      have := h_lt_succ_sq hlt
      have e : k - 1 + 1 = k := by omega
      rw [e] at this; omega
    have hm' : k ^ 2 - (k ^ 2 - m) = m := by omega
    refine ⟨⟨by omega, by omega⟩, ?_⟩
    rw [hm']; unfold h at h2; omega
  · intro j hj
    simp only [Finset.coe_filter, Finset.mem_Icc, Set.mem_ofPred_eq] at hj
    have : j ≤ k ^ 2 := by omega
    show k ^ 2 - (k ^ 2 - j) = j
    omega
  · intro m hm
    simp only [Finset.coe_filter, Finset.mem_range, Set.mem_ofPred_eq] at hm
    show k ^ 2 - (k ^ 2 - m) = m
    omega

/-- Summed form: `∑_{k=1}^{K} a k = ∑_{k=1}^{K} crossCount (k²)`. -/
theorem sum_a_eq_sum_crossCount (K : ℕ) :
    ∑ k ∈ Finset.Icc 1 K, a k = ∑ k ∈ Finset.Icc 1 K, crossCount (k ^ 2) :=
  Finset.sum_congr rfl (fun _ hk => a_eq_crossCount (Finset.mem_Icc.mp hk).1)

/-- The shift `j = 2k-1` (the step from `(k-1)²`) never counts, so `a k` equals the count over
`1 ≤ j ≤ 2k-2` used in `theory/`. -/
theorem a_eq_a' {k : ℕ} (hk : 2 ≤ k) :
    a k = ((Finset.Icc 1 (2 * k - 2)).filter (fun j => j ≤ (k ^ 2 - j).divisors.card)).card := by
  unfold a
  congr 1
  ext j
  simp only [Finset.mem_filter, Finset.mem_Icc]
  constructor
  · rintro ⟨⟨h1, h2⟩, h3⟩
    refine ⟨⟨h1, ?_⟩, h3⟩
    by_contra hj
    have hj' : j = 2 * k - 1 := by omega
    have hsq : k ^ 2 - j = (k - 1) ^ 2 := by
      obtain ⟨c, rfl⟩ : ∃ c, k = c + 1 := ⟨k - 1, by omega⟩
      subst hj'
      simp only [Nat.add_sub_cancel]
      have : 2 * (c + 1) - 1 = 2 * c + 1 := by omega
      rw [this]
      have : (c + 1) ^ 2 = c ^ 2 + (2 * c + 1) := by ring
      omega
    rw [hsq] at h3
    have := card_divisors_sq_le (u := k - 1) (by omega)
    rw [← sq] at this
    omega
  · rintro ⟨⟨h1, h2⟩, h3⟩
    exact ⟨⟨h1, by omega⟩, h3⟩

end Erdos414
