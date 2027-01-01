import E414.Counting

/-! Finite square-shift certificates and corrected depth estimates.
The analytic sieve and its asymptotic evaluation are separate inputs. -/

namespace Erdos414
open Finset

/-- Repeated powers of a selected prime are allowed. -/
theorem pattern_tau (n : ℕ) (hn : n ≠ 0) (s : Finset ℕ)
    (hs : s ⊆ n.primeFactors) : 2 ^ s.card ≤ n.divisors.card := by
  rw [Nat.card_divisors hn]
  calc
    2 ^ s.card = ∏ _p ∈ s, (2 : ℕ) := by simp
    _ ≤ ∏ p ∈ s, (n.factorization p + 1) := by
      apply Finset.prod_le_prod
      intro p hp
      obtain ⟨hprime, hdvd, _⟩ := Nat.mem_primeFactors.mp (hs hp)
      have := hprime.factorization_pos_of_dvd hn hdvd
      omega
    _ ≤ _ := Finset.prod_le_prod_of_subset_of_one_le hs (by intros; omega)

/-- Among primes in P record all divisors of the value except those dividing c. -/
def shiftPattern (P : Finset ℕ) (k c : ℕ) : Finset ℕ :=
  (k ^ 2 - c ^ 2).primeFactors.filter (fun p => p ∈ P ∧ ¬ p ∣ c)

def squareShifts (k : ℕ) : Finset ℕ :=
  (Icc 1 (2 * k - 2)).filter (fun c =>
    c ^ 2 ≤ 2 * k - 2 ∧ c ^ 2 ≤ (k ^ 2 - c ^ 2).divisors.card)

def patternShifts (P s : Finset ℕ) (k : ℕ) : Finset ℕ :=
  (Icc 1 (2 * k - 2)).filter (fun c =>
    c ^ 2 ≤ 2 * k - 2 ∧ c ^ 2 ≤ 2 ^ s.card ∧ shiftPattern P k c = s)

theorem pattern_active (P s : Finset ℕ) (k : ℕ) :
    patternShifts P s k ⊆ squareShifts k := by
  intro c hc
  obtain ⟨hi, hbound, hsize, heq⟩ := mem_filter.mp hc
  refine mem_filter.mpr ⟨hi, hbound, hsize.trans (pattern_tau _ ?_ _ ?_)⟩
  · have hc1 := (mem_Icc.mp hi).1
    have hc2 := (mem_Icc.mp hi).2
    have hk : 2 ≤ k := by omega
    have hsum : c ^ 2 + 2 ≤ 2 * k := by omega
    have hlt : c ^ 2 < k ^ 2 := by nlinarith [Nat.mul_le_mul_right k hk]
    exact Nat.sub_ne_zero_of_lt hlt
  · rw [← heq]
    exact filter_subset _ _

/-- Each pair (k,c) is charged at most once. -/
theorem pattern_count_le (P : Finset ℕ) (F : Finset (Finset ℕ)) (k : ℕ) :
    ∑ s ∈ F, (patternShifts P s k).card ≤ (squareShifts k).card := by
  have hdis : Set.PairwiseDisjoint (↑F : Set (Finset ℕ)) (fun s => patternShifts P s k) := by
    intro s _ t _ hne
    apply Finset.disjoint_left.mpr
    intro c hs ht
    exact hne ((mem_filter.mp hs).2.2.2.symm.trans (mem_filter.mp ht).2.2.2)
  rw [← Finset.card_biUnion hdis]
  apply card_le_card
  intro c hc
  obtain ⟨s, _, hs⟩ := mem_biUnion.mp hc
  exact pattern_active P s k hs

theorem pattern_interval_le (P : Finset ℕ) (F : Finset (Finset ℕ)) (X : ℕ) :
    ∑ s ∈ F, ∑ k ∈ Ioc X (2 * X), (patternShifts P s k).card ≤
      ∑ k ∈ Ioc X (2 * X), (squareShifts k).card := by
  rw [sum_comm]
  exact sum_le_sum fun k _ => pattern_count_le P F k

/-- Each class contributes its own endpoint. -/
theorem count_with_endpoint (E M x a n R : ℕ) (d : ℤ) (hE : 0 < E)
    (hr : rho E d ≤ R) :
    ((Ico a (a+n)).filter (fun t : ℕ =>
      (E : ℤ) ∣ ((x + M*t : ℕ) : ℤ)^2 - d)).card ≤
      R * (n / (E / Nat.gcd E M)) + R := by
  have h := (count_interval_le_gen E M x d hE n a).trans (Nat.mul_le_mul_right _ hr)
  simpa only [Nat.mul_add, Nat.mul_one] using h

theorem pool_rounding (Q K : ℕ) (h : 18 * K ≤ Q) :
    K * (Q / (18 * K) + 1) ≤ Q / 9 := by
  have ht := Nat.div_mul_le_self Q (18 * K)
  apply (Nat.le_div_iff_mul_le (by decide : 0 < 9)).mpr
  nlinarith

/-- Upper bound for the weighted first moment of an additive cost. -/
theorem pattern_moment (P : Finset ℕ) (w g : ℕ → ℝ)
    (hw : ∀ p, 0 ≤ w p) (hg : ∀ p, 0 ≤ g p) :
    (∑ s ∈ P.powerset, (∏ p ∈ s, w p) * (∑ p ∈ s, g p)) ≤
      (∏ p ∈ P, (1 + w p)) * (∑ p ∈ P, w p * g p) := by
  induction P using Finset.induction_on with
  | empty => simp
  | @insert a P ha ih =>
    rw [sum_powerset_insert ha, prod_insert ha, sum_insert ha]
    have he :
        (∑ s ∈ P.powerset, (∏ p ∈ insert a s, w p) * (∑ p ∈ insert a s, g p)) =
        w a * g a * (∏ p ∈ P, (1 + w p)) +
        w a * (∑ s ∈ P.powerset, (∏ p ∈ s, w p) * (∑ p ∈ s, g p)) := by
      rw [prod_one_add, mul_sum, mul_sum, ← sum_add_distrib]
      apply sum_congr rfl
      intro s hs
      have h : a ∉ s := fun h => ha (mem_powerset.mp hs h)
      rw [prod_insert h, sum_insert h]
      ring
    rw [he]
    have hz : 0 ≤ ∏ p ∈ P, (1 + w p) :=
      prod_nonneg fun p _ => add_nonneg zero_le_one (hw p)
    have ht := mul_le_mul_of_nonneg_left ih (hw a)
    have hu := mul_nonneg (mul_nonneg (sq_nonneg (w a)) (hg a)) hz
    linarith only [ih, ht, hu]

theorem pattern_mass (P : Finset ℕ) (w g : ℕ → ℝ)
    (hw : ∀ p, 0 ≤ w p) (hg : ∀ p, 0 ≤ g p)
    (hcost : ∑ p ∈ P, w p * g p ≤ 1 / 2) :
    (∏ p ∈ P, (1 + w p)) / 2 ≤
      ∑ s ∈ P.powerset.filter (fun s => (∑ p ∈ s, g p) ≤ 1), ∏ p ∈ s, w p := by
  have hz : 0 ≤ ∏ p ∈ P, (1 + w p) :=
    prod_nonneg fun p _ => add_nonneg zero_le_one (hw p)
  have hm := (pattern_moment P w g hw hg).trans (mul_le_mul_of_nonneg_left hcost hz)
  have ht : (∏ p ∈ P, (1 + w p)) ≤
      (∑ s ∈ P.powerset.filter (fun s => (∑ p ∈ s, g p) ≤ 1), ∏ p ∈ s, w p) +
      ∑ s ∈ P.powerset, (∏ p ∈ s, w p) * (∑ p ∈ s, g p) := by
    rw [prod_one_add, sum_filter, ← sum_add_distrib]
    apply sum_le_sum
    intro s _
    have hws : 0 ≤ ∏ p ∈ s, w p := prod_nonneg fun p _ => hw p
    have hgs : 0 ≤ ∑ p ∈ s, g p := sum_nonneg fun p _ => hg p
    split_ifs with h
    · exact le_add_of_nonneg_right (mul_nonneg hws hgs)
    · rw [zero_add]
      exact le_mul_of_one_le_right hws (le_of_not_ge h)
  linarith only [hm, ht]

/-- Conditional finite reduction from a bound for each retained pattern. -/
theorem square_shift_lower_of_sieve (X : ℕ) (P : Finset ℕ) (w g : ℕ → ℝ)
    (hw : ∀ p, 0 ≤ w p) (hg : ∀ p, 0 ≤ g p)
    (hcost : ∑ p ∈ P, w p * g p ≤ 1 / 2)
    (A : ℝ) (hA : 0 ≤ A)
    (hsieve : ∀ s ∈ P.powerset, (∑ p ∈ s, g p) ≤ 1 →
      A * (∏ p ∈ s, w p) ≤
        ((∑ k ∈ Ioc X (2 * X), (patternShifts P s k).card : ℕ) : ℝ)) :
    A * ((∏ p ∈ P, (1 + w p)) / 2) ≤
      ((∑ k ∈ Ioc X (2 * X), (squareShifts k).card : ℕ) : ℝ) := by
  let F := P.powerset.filter (fun s => (∑ p ∈ s, g p) ≤ 1)
  refine (mul_le_mul_of_nonneg_left (pattern_mass P w g hw hg hcost) hA).trans ?_
  rw [mul_sum]
  have hn := (Nat.cast_le (α := ℝ)).mpr (pattern_interval_le P F X)
  rw [Nat.cast_sum] at hn
  refine le_trans ?_ hn
  apply sum_le_sum
  intro s hs
  exact hsieve s (mem_filter.mp hs).1 (mem_filter.mp hs).2

/-- Index c by i = c - 1, excluding multiples of the selected primes. -/
def eligibleShifts (s : Finset ℕ) (H : ℕ) : Finset ℕ :=
  range H \ s.biUnion (fun p => (range H).filter (fun i => p ∣ i + 1))

theorem eligible_count (s : Finset ℕ) (H : ℕ) :
    H - ∑ p ∈ s, H / p ≤ (eligibleShifts s H).card := by
  let B := s.biUnion (fun p => (range H).filter (fun i => p ∣ i + 1))
  have sub : B ⊆ range H := by
    intro i hi
    obtain ⟨p, _, hp⟩ := mem_biUnion.mp hi
    exact (mem_filter.mp hp).1
  have hb : B.card ≤ ∑ p ∈ s, H / p :=
    card_biUnion_le.trans (sum_le_sum fun p _ => (Nat.card_multiples H p).le)
  change H - _ ≤ (range H \ B).card
  rw [card_sdiff_of_subset sub, card_range]
  omega

theorem count_of_column_bound (P s : Finset ℕ) (H X L : ℕ)
    (hsize : H ^ 2 ≤ 2 ^ s.card) (hX : H ^ 2 ≤ 2 * X)
    (hcol : ∀ i ∈ eligibleShifts s H, L ≤
      ((Ioc X (2*X)).filter (fun k => shiftPattern P k (i+1) = s)).card) :
    (H - ∑ p ∈ s, H / p) * L ≤ ∑ k ∈ Ioc X (2*X), (patternShifts P s k).card := by
  let C := eligibleShifts s H
  let I := Ioc X (2*X)
  calc
    _ ≤ C.card * L := Nat.mul_le_mul_right _ (eligible_count s H)
    _ = ∑ _i ∈ C, L := by simp
    _ ≤ ∑ i ∈ C, ((I.filter (fun k => shiftPattern P k (i+1) = s)).card) :=
      sum_le_sum hcol
    _ = ∑ k ∈ I, ((C.filter (fun i => shiftPattern P k (i+1) = s)).card) := by
      simp only [card_eq_sum_ones, sum_filter]
      rw [sum_comm]
    _ ≤ _ := by
      apply sum_le_sum
      intro k hk
      apply card_le_card_of_injOn (fun i => i + 1)
      · intro i hi
        obtain ⟨hc, he⟩ := mem_filter.mp hi
        have hiH := mem_range.mp (mem_sdiff.mp hc).1
        have hkX := (mem_Ioc.mp hk).1
        have hi2 : (i+1)^2 ≤ H^2 := Nat.pow_le_pow_left hiH 2
        have hlin : i+1 ≤ (i+1)^2 := by nlinarith
        have hsq : (i+1)^2 ≤ 2*k-2 := by omega
        have hin : i+1 ∈ Icc 1 (2*k-2) := mem_Icc.mpr ⟨by omega, hlin.trans hsq⟩
        exact mem_filter.mpr ⟨hin, hsq, hi2.trans hsize, he⟩
      · intro i _ j _ hij
        exact Nat.add_right_cancel hij

/-- Individual sieve columns and numerical bounds imply a finite Euler-product lower bound. -/
theorem square_shift_lower_of_columns (X : ℕ) (P : Finset ℕ) (w g : ℕ → ℝ)
    (hw : ∀ p, 0 ≤ w p) (hg : ∀ p, 0 ≤ g p)
    (hcost : ∑ p ∈ P, w p * g p ≤ 1 / 2)
    (A : ℝ) (hA : 0 ≤ A)
    (hdata : ∀ s ∈ P.powerset, (∑ p ∈ s, g p) ≤ 1 →
      ∃ H L : ℕ, H ^ 2 ≤ 2 ^ s.card ∧ H ^ 2 ≤ 2 * X ∧
        A * (∏ p ∈ s, w p) ≤ (((H - ∑ p ∈ s, H / p) * L : ℕ) : ℝ) ∧
        ∀ i ∈ eligibleShifts s H, L ≤
          ((Ioc X (2*X)).filter (fun k => shiftPattern P k (i+1) = s)).card) :
    A * ((∏ p ∈ P, (1 + w p)) / 2) ≤
      ((∑ k ∈ Ioc X (2 * X), (squareShifts k).card : ℕ) : ℝ) := by
  apply square_shift_lower_of_sieve X P w g hw hg hcost A hA
  intro s hs hc
  obtain ⟨H, L, hsize, hX, hrate, hcol⟩ := hdata s hs hc
  exact hrate.trans (Nat.cast_le.mpr (count_of_column_bound P s H X L hsize hX hcol))

end Erdos414
