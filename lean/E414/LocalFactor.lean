/-
  LocalFactor.lean — the elementary local bound that replaces Li's Lemma 8.5
  (theory/B2_ledger.md §5): for any prime p, any ν and any integer d,
  #{x mod p^ν : x^2 ≡ d (mod p^ν)} ≤ 2 p^⌊ν/2⌋.
-/
import Mathlib

namespace Erdos414

/-- If `p^ν ∣ a * b` then `p^⌈ν/2⌉` divides `a` or `b`. -/
theorem pow_half_dvd_of_dvd_mul {p : ℕ} [hp : Fact p.Prime] {ν : ℕ} {a b : ℤ}
    (h : (p : ℤ) ^ ν ∣ a * b) : (p : ℤ) ^ (ν - ν / 2) ∣ a ∨ (p : ℤ) ^ (ν - ν / 2) ∣ b := by
  by_contra hc
  push Not at hc
  obtain ⟨ha, hb⟩ := hc
  rw [padicValInt_dvd_iff] at ha hb
  push Not at ha hb
  have hab : a * b ≠ 0 := mul_ne_zero ha.1 hb.1
  rw [padicValInt_dvd_iff] at h
  rcases h with h | h
  · exact hab h
  · rw [padicValInt.mul ha.1 hb.1] at h
    omega

/-- **Square-root count.** For a prime `p`, the congruence `x^2 ≡ d (mod p^ν)` has at most
`2 p^⌊ν/2⌋` solutions `x ∈ [0, p^ν)`. -/
theorem sqrt_count_le (p : ℕ) [hp : Fact p.Prime] (ν : ℕ) (d : ℤ) :
    ((Finset.range (p ^ ν)).filter
      (fun x : ℕ => (p : ℤ) ^ ν ∣ (x : ℤ) ^ 2 - d)).card ≤ 2 * p ^ (ν / 2) := by
  classical
  set S := (Finset.range (p ^ ν)).filter (fun x : ℕ => (p : ℤ) ^ ν ∣ (x : ℤ) ^ 2 - d)
  rcases S.eq_empty_or_nonempty with hS | ⟨x0, hx0⟩
  · rw [hS]; simp
  have hx0' := (Finset.mem_filter.mp hx0).2
  set c := ν - ν / 2 with hc
  have hpc : 0 < p ^ c := pow_pos hp.out.pos _
  -- every solution is ≡ ±x0 mod p^c
  set A := S.filter (fun y : ℕ => (p : ℤ) ^ c ∣ (y : ℤ) - x0)
  set B := S.filter (fun y : ℕ => (p : ℤ) ^ c ∣ (y : ℤ) + x0)
  have hcov : S ⊆ A ∪ B := by
    intro y hy
    have hy' := (Finset.mem_filter.mp hy).2
    have hprod : (p : ℤ) ^ ν ∣ ((y : ℤ) - x0) * ((y : ℤ) + x0) := by
      have := dvd_sub hy' hx0'
      have e : (y : ℤ) ^ 2 - d - ((x0 : ℤ) ^ 2 - d) = ((y : ℤ) - x0) * ((y : ℤ) + x0) := by ring
      rwa [e] at this
    rcases pow_half_dvd_of_dvd_mul hprod with h | h
    · exact Finset.mem_union_left _ (Finset.mem_filter.mpr ⟨hy, h⟩)
    · exact Finset.mem_union_right _ (Finset.mem_filter.mpr ⟨hy, h⟩)
  -- each class has at most p^(ν/2) elements below p^ν: y ↦ y / p^c is injective on it
  have hν : p ^ ν = p ^ c * p ^ (ν / 2) := by rw [← pow_add]; congr 1; omega
  have key : ∀ T : Finset ℕ, T ⊆ Finset.range (p ^ ν) →
      (∀ y ∈ T, ∀ z ∈ T, y % p ^ c = z % p ^ c) → T.card ≤ p ^ (ν / 2) := by
    intro T hT hmod
    have := Finset.card_le_card_of_injOn (fun y => y / p ^ c) (t := Finset.range (p ^ (ν / 2)))
      (by
        intro y hy
        have := Finset.mem_range.mp (hT hy)
        simp only [Finset.coe_range, Set.mem_Iio]
        rw [Nat.div_lt_iff_lt_mul hpc]; rw [hν] at this; linarith [mul_comm (p ^ c) (p ^ (ν / 2))])
      (by
        intro y hy z hz hyz
        simp only at hyz
        rw [← Nat.div_add_mod y (p ^ c), ← Nat.div_add_mod z (p ^ c), hyz, hmod y hy z hz])
    simpa using this
  have hmodnat : ∀ y z : ℕ, (p : ℤ) ^ c ∣ (y : ℤ) - z → y % p ^ c = z % p ^ c := by
    intro y z h
    have : (z : ℤ) ≡ y [ZMOD ((p ^ c : ℕ) : ℤ)] := (Int.modEq_iff_dvd).mpr (by exact_mod_cast h)
    exact ((Int.natCast_modEq_iff).mp this).symm
  have hA : A.card ≤ p ^ (ν / 2) := by
    apply key A (fun y hy => (Finset.mem_filter.mp (Finset.mem_filter.mp hy).1).1)
    intro y hy z hz
    apply hmodnat
    have := dvd_sub (Finset.mem_filter.mp hy).2 (Finset.mem_filter.mp hz).2
    simpa using this
  have hB : B.card ≤ p ^ (ν / 2) := by
    apply key B (fun y hy => (Finset.mem_filter.mp (Finset.mem_filter.mp hy).1).1)
    intro y hy z hz
    apply hmodnat
    have := dvd_sub (Finset.mem_filter.mp hy).2 (Finset.mem_filter.mp hz).2
    simpa using this
  calc S.card ≤ (A ∪ B).card := Finset.card_le_card hcov
    _ ≤ A.card + B.card := Finset.card_union_le _ _
    _ ≤ 2 * p ^ (ν / 2) := by omega


/-- **Refined square-root count** (used in Regime 2).  If `x₀` is a root of
`x^2 ≡ d (mod p^ν)` with `e := v_p(2 x₀) ≤ ν` (and `x₀ ≠ 0`), then there are at most
`2 p^e` roots below `p^ν`.  For `v_p(d) = a < ν` one has `e = a/2 + [p = 2]`, giving the
bound `≤ 4 p^{a/2}` used in theory/B2_feederless_runs.md §5. -/
theorem sqrt_count_le_of_root (p : ℕ) [hp : Fact p.Prime] (ν : ℕ) (d : ℤ) {x0 : ℕ}
    (hx0 : (p : ℤ) ^ ν ∣ (x0 : ℤ) ^ 2 - d) (hx0ne : x0 ≠ 0)
    (he : padicValInt p (2 * (x0 : ℤ)) ≤ ν) :
    ((Finset.range (p ^ ν)).filter
      (fun x : ℕ => (p : ℤ) ^ ν ∣ (x : ℤ) ^ 2 - d)).card ≤ 2 * p ^ (padicValInt p (2 * (x0 : ℤ))) := by
  classical
  set e := padicValInt p (2 * (x0 : ℤ)) with he_def
  set S := (Finset.range (p ^ ν)).filter (fun x : ℕ => (p : ℤ) ^ ν ∣ (x : ℤ) ^ 2 - d)
  set c := ν - e with hc
  have hpc : 0 < p ^ c := pow_pos hp.out.pos _
  have h2x0 : (2 * (x0 : ℤ)) ≠ 0 := by positivity
  -- the two cofactors cannot both be divisible by p^(e+1)
  have hmin : ∀ y : ℤ, ¬ ((p : ℤ) ^ (e + 1) ∣ y - x0 ∧ (p : ℤ) ^ (e + 1) ∣ y + x0) := by
    rintro y ⟨h1, h2⟩
    have h3 : (p : ℤ) ^ (e + 1) ∣ 2 * (x0 : ℤ) := by
      have := dvd_sub h2 h1
      have e' : y + x0 - (y - x0) = 2 * (x0 : ℤ) := by ring
      rwa [e'] at this
    rw [padicValInt_dvd_iff] at h3
    rcases h3 with h3 | h3
    · exact h2x0 h3
    · omega
  set A := S.filter (fun y : ℕ => (p : ℤ) ^ c ∣ (y : ℤ) - x0)
  set B := S.filter (fun y : ℕ => (p : ℤ) ^ c ∣ (y : ℤ) + x0)
  have hcov : S ⊆ A ∪ B := by
    intro y hy
    have hy' := (Finset.mem_filter.mp hy).2
    have hprod : (p : ℤ) ^ ν ∣ ((y : ℤ) - x0) * ((y : ℤ) + x0) := by
      have := dvd_sub hy' hx0
      have e' : (y : ℤ) ^ 2 - d - ((x0 : ℤ) ^ 2 - d) = ((y : ℤ) - x0) * ((y : ℤ) + x0) := by ring
      rwa [e'] at this
    by_contra hn
    simp only [Finset.mem_union, Finset.mem_filter, A, B, not_or, not_and] at hn
    have na := hn.1 hy
    have nb := hn.2 hy
    rw [padicValInt_dvd_iff] at na nb
    push Not at na nb
    rw [padicValInt_dvd_iff] at hprod
    rcases hprod with h0 | h0
    · exact (mul_ne_zero na.1 nb.1) h0
    rw [padicValInt.mul na.1 nb.1] at h0
    -- one of the valuations is ≤ e
    have : padicValInt p ((y : ℤ) - x0) ≤ e ∨ padicValInt p ((y : ℤ) + x0) ≤ e := by
      by_contra hh; push Not at hh
      apply hmin y
      constructor
      · exact (padicValInt_dvd_iff _ _).mpr (Or.inr (by omega))
      · exact (padicValInt_dvd_iff _ _).mpr (Or.inr (by omega))
    omega
  have hν : p ^ ν = p ^ c * p ^ e := by rw [← pow_add]; congr 1; omega
  have key : ∀ T : Finset ℕ, T ⊆ Finset.range (p ^ ν) →
      (∀ y ∈ T, ∀ z ∈ T, y % p ^ c = z % p ^ c) → T.card ≤ p ^ e := by
    intro T hT hmod
    have := Finset.card_le_card_of_injOn (fun y => y / p ^ c) (t := Finset.range (p ^ e))
      (by
        intro y hy
        have := Finset.mem_range.mp (hT hy)
        simp only [Finset.coe_range, Set.mem_Iio]
        rw [Nat.div_lt_iff_lt_mul hpc]; rw [hν] at this; linarith [mul_comm (p ^ c) (p ^ e)])
      (by
        intro y hy z hz hyz
        simp only at hyz
        rw [← Nat.div_add_mod y (p ^ c), ← Nat.div_add_mod z (p ^ c), hyz, hmod y hy z hz])
    simpa using this
  have hmodnat : ∀ y z : ℕ, (p : ℤ) ^ c ∣ (y : ℤ) - z → y % p ^ c = z % p ^ c := by
    intro y z h
    have : (z : ℤ) ≡ y [ZMOD ((p ^ c : ℕ) : ℤ)] := (Int.modEq_iff_dvd).mpr (by exact_mod_cast h)
    exact ((Int.natCast_modEq_iff).mp this).symm
  have hA : A.card ≤ p ^ e := by
    apply key A (fun y hy => (Finset.mem_filter.mp (Finset.mem_filter.mp hy).1).1)
    intro y hy z hz; apply hmodnat
    have := dvd_sub (Finset.mem_filter.mp hy).2 (Finset.mem_filter.mp hz).2
    simpa using this
  have hB : B.card ≤ p ^ e := by
    apply key B (fun y hy => (Finset.mem_filter.mp (Finset.mem_filter.mp hy).1).1)
    intro y hy z hz; apply hmodnat
    have := dvd_sub (Finset.mem_filter.mp hy).2 (Finset.mem_filter.mp hz).2
    simpa using this
  calc S.card ≤ (A ∪ B).card := Finset.card_le_card hcov
    _ ≤ A.card + B.card := Finset.card_union_le _ _
    _ ≤ 2 * p ^ e := by omega

end Erdos414
