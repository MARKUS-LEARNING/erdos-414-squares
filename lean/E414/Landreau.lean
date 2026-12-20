import Mathlib

/-!
# A Landreau-type pointwise divisor inequality (R3_elementary, Lemma L, weak form)

For every `n ≠ 0` there is a divisor `e ∣ n` with `e⁴ ≤ n` and `τ(n) ≤ 64 · τ(e)⁸`.

This is weaker than Lay (2018, Thm 1.1: `τ(n) ≤ 8 τ(e)^7`) but has the same shape, and any
absolute constants suffice for theory/R3_elementary.md. Proof: primes with exponent `a ≥ 4`
contribute `p^⌊a/4⌋` (and `a+1 ≤ (⌊a/4⌋+1)^3`); among the primes with exponent `≤ 3`, take the
smallest quarter (by an induction that removes the minimum and three others each step).
-/

namespace Erdos414

open Finset

/-- From a finset of positive naturals, a subset of about a quarter of its size whose product,
to the fourth power, is at most the product of the whole set. -/
theorem quarter_subset : ∀ (S : Finset ℕ), (∀ p ∈ S, 0 < p) →
    ∃ T ⊆ S, S.card ≤ 4 * T.card + 3 ∧ (∏ p ∈ T, p) ^ 4 ≤ ∏ p ∈ S, p := by
  intro S
  induction hc : S.card using Nat.strong_induction_on generalizing S with
  | _ c ih =>
  intro hpos
  by_cases hsmall : c ≤ 3
  · exact ⟨∅, empty_subset _, by simp; omega, by
      simp only [prod_empty, one_pow]
      exact Nat.one_le_iff_ne_zero.2 (prod_ne_zero_iff.2 fun p hp => (hpos p hp).ne')⟩
  push Not at hsmall
  have hne : S.Nonempty := by rw [← card_pos]; omega
  set p0 := S.min' hne with hp0
  have hp0S : p0 ∈ S := min'_mem S hne
  set S1 := S.erase p0 with hS1
  have hS1c : S1.card = c - 1 := by rw [card_erase_of_mem hp0S, hc]
  obtain ⟨U, hUS1, hUc⟩ := exists_subset_card_eq (s := S1) (n := 3) (by omega)
  set S2 := S1 \ U with hS2
  have hS2c : S2.card = c - 4 := by
    rw [card_sdiff_of_subset hUS1, hS1c, hUc]; omega
  have hS2S : S2 ⊆ S := fun x hx => mem_of_mem_erase (mem_sdiff.1 hx).1
  obtain ⟨T', hT'S2, hT'c, hT'prod⟩ :=
    ih (c - 4) (by omega) S2 hS2c (fun p hp => hpos p (hS2S hp))
  have hp0T' : p0 ∉ T' := by
    intro h
    have := (mem_sdiff.1 (hT'S2 h)).1
    simp [hS1] at this
  refine ⟨insert p0 T', ?_, ?_, ?_⟩
  · intro x hx
    rcases mem_insert.1 hx with rfl | hx
    · exact hp0S
    · exact hS2S (hT'S2 hx)
  · rw [card_insert_of_notMem hp0T']; omega
  · rw [prod_insert hp0T', mul_pow]
    have hU : p0 ^ 3 ≤ ∏ p ∈ U, p := by
      have := Finset.pow_card_le_prod U (fun p => p) p0 (fun x hx =>
        min'_le S x (mem_of_mem_erase (hUS1 hx)))
      simpa [hUc] using this
    have hsplit : ∏ p ∈ S, p = p0 * ((∏ p ∈ S2, p) * ∏ p ∈ U, p) := by
      rw [← mul_prod_erase S (fun p => p) hp0S, ← hS1, prod_sdiff hUS1]
    rw [hsplit]
    calc p0 ^ 4 * (∏ p ∈ T', p) ^ 4 = p0 * p0 ^ 3 * (∏ p ∈ T', p) ^ 4 := by ring
      _ ≤ p0 * (∏ p ∈ U, p) * (∏ p ∈ S2, p) := by gcongr
      _ = p0 * ((∏ p ∈ S2, p) * ∏ p ∈ U, p) := by ring

/-- Number of divisors of a product of powers of distinct primes. -/
theorem card_divisors_prod_prime_pow (s : Finset ℕ) (hs : ∀ p ∈ s, p.Prime) (g : ℕ → ℕ) :
    (∏ p ∈ s, p ^ g p).divisors.card = ∏ p ∈ s, (g p + 1) := by
  induction s using Finset.induction_on with
  | empty => simp
  | insert a s ha ih =>
    have hpa : a.Prime := hs a (mem_insert_self a s)
    have hs' : ∀ p ∈ s, p.Prime := fun p hp => hs p (mem_insert_of_mem hp)
    rw [prod_insert ha, prod_insert ha]
    have hcop : (a ^ g a).Coprime (∏ p ∈ s, p ^ g p) := by
      apply Nat.Coprime.prod_right
      intro p hp
      apply Nat.Coprime.pow
      exact (Nat.coprime_primes hpa (hs' p hp)).2 (fun h => ha (h ▸ hp))
    rw [Nat.Coprime.card_divisors_mul hcop, ih hs', Nat.divisors_prime_pow hpa, card_map,
      card_range]

theorem exp_bound (a : ℕ) (ha : 4 ≤ a) : a + 1 ≤ (a / 4 + 1) ^ 3 := by
  have h1 : 1 ≤ a / 4 := by omega
  have h2 : a < 4 * (a / 4) + 4 := by omega
  set k := a / 4
  nlinarith [h1, h2, sq_nonneg k]

/-- **Lemma L (weak Landreau form), Formalized.** Every `n ≠ 0` has a divisor `e` with
`e⁴ ≤ n` and `τ(n) ≤ 64 τ(e)⁸`. -/
theorem landreau_weak (n : ℕ) (hn : n ≠ 0) :
    ∃ e, e ∣ n ∧ e ^ 4 ≤ n ∧ n.divisors.card ≤ 64 * e.divisors.card ^ 8 := by
  classical
  set F := n.primeFactors
  set f := n.factorization
  have hFp : ∀ p ∈ F, p.Prime := fun p hp => Nat.prime_of_mem_primeFactors hp
  have hfpos : ∀ p ∈ F, 1 ≤ f p := fun p hp =>
    Nat.one_le_iff_ne_zero.2 (Finsupp.mem_support_iff.1 (by simpa [f, F] using hp))
  set S := F.filter (fun p => f p ≤ 3)
  set B := F.filter (fun p => ¬ f p ≤ 3)
  obtain ⟨T, hTS, hTc, hTprod⟩ := quarter_subset S (fun p hp => (hFp p (mem_filter.1 hp).1).pos)
  let g : ℕ → ℕ := fun p => if f p ≤ 3 then (if p ∈ T then 1 else 0) else f p / 4
  have hn_eq : n = ∏ p ∈ F, p ^ f p := by
    exact Nat.prod_primeFactors_pow_factorization hn
  have hgle : ∀ p ∈ F, g p ≤ f p := by
    intro p hp
    simp only [g]
    split_ifs <;> first | omega | exact hfpos p hp
  refine ⟨∏ p ∈ F, p ^ g p, ?_, ?_, ?_⟩
  · -- divisibility
    rw [hn_eq]
    exact prod_dvd_prod_of_dvd _ _ fun p hp => pow_dvd_pow p (hgle p hp)
  · -- size
    have hS_T : ∏ p ∈ S, p ^ (4 * g p) = (∏ p ∈ T, p) ^ 4 := by
      rw [← prod_pow]
      have : ∀ p ∈ S, p ^ (4 * g p) = if p ∈ T then p ^ 4 else 1 := by
        intro p hp
        have : f p ≤ 3 := (mem_filter.1 hp).2
        simp only [g, this, ↓reduceIte]
        split_ifs <;> simp [mul_comm]
      rw [prod_congr rfl this, prod_ite_mem, inter_eq_right.2 hTS]
    calc (∏ p ∈ F, p ^ g p) ^ 4 = ∏ p ∈ F, p ^ (4 * g p) := by
          rw [← prod_pow]; exact prod_congr rfl fun p _ => by ring
      _ = (∏ p ∈ S, p ^ (4 * g p)) * ∏ p ∈ B, p ^ (4 * g p) :=
          (prod_filter_mul_prod_filter_not F (fun p => f p ≤ 3) _).symm
      _ ≤ (∏ p ∈ S, p ^ f p) * ∏ p ∈ B, p ^ f p := by
          apply Nat.mul_le_mul
          · rw [hS_T]
            refine hTprod.trans (prod_le_prod fun p hp => ?_)
            have hp' := mem_filter.1 hp
            exact Nat.le_self_pow (Nat.one_le_iff_ne_zero.1 (hfpos p hp'.1)) p
          · refine prod_le_prod fun p hp => ?_
            have hp' := mem_filter.1 hp
            refine Nat.pow_le_pow_right (hFp p hp'.1).pos ?_
            simp only [g, hp'.2, ↓reduceIte]
            omega
      _ = n := by rw [prod_filter_mul_prod_filter_not, ← hn_eq]
  · -- divisor count
    rw [card_divisors_prod_prime_pow F hFp g]
    have hτn : n.divisors.card = ∏ p ∈ F, (f p + 1) := Nat.card_divisors hn
    rw [hτn, ← prod_filter_mul_prod_filter_not F (fun p => f p ≤ 3),
      ← prod_filter_mul_prod_filter_not F (fun p => f p ≤ 3) (fun p => g p + 1)]
    set b := ∏ p ∈ B, (f p / 4 + 1)
    have hgB : ∏ p ∈ B, (g p + 1) = b :=
      prod_congr rfl fun p hp => by simp only [g, (mem_filter.1 hp).2, ↓reduceIte]
    have hgS : ∏ p ∈ S, (g p + 1) = 2 ^ T.card := by
      have : ∀ p ∈ S, g p + 1 = if p ∈ T then 2 else 1 := by
        intro p hp
        simp only [g, (mem_filter.1 hp).2, ↓reduceIte]
        split_ifs <;> rfl
      rw [prod_congr rfl this, prod_ite_mem, inter_eq_right.2 hTS, prod_const]
    have hnB : ∏ p ∈ B, (f p + 1) ≤ b ^ 3 := by
      rw [← prod_pow]
      exact prod_le_prod fun p hp => exp_bound _ (by have := (mem_filter.1 hp).2; omega)
    have hnS : ∏ p ∈ S, (f p + 1) ≤ 4 ^ S.card :=
      prod_le_pow_card S _ 4 fun p hp => by have := (mem_filter.1 hp).2; omega
    have hb1 : 1 ≤ b := Nat.one_le_iff_ne_zero.2 (prod_ne_zero_iff.2 fun _ _ => by omega)
    rw [hgB, hgS]
    calc (∏ p ∈ S, (f p + 1)) * ∏ p ∈ B, (f p + 1) ≤ 4 ^ S.card * b ^ 3 :=
          Nat.mul_le_mul hnS hnB
      _ ≤ 4 ^ (4 * T.card + 3) * b ^ 8 := by
          gcongr; norm_num
      _ = 64 * (2 ^ T.card * b) ^ 8 := by
          rw [mul_pow, ← pow_mul, pow_add, show (4:ℕ) = 2 ^ 2 by norm_num, ← pow_mul,
            ← pow_mul]
          ring

end Erdos414
