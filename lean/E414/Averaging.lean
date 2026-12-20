import Mathlib

/-!
# Averaging over the choice of CRT primes (D_full_proof §6.4), finite form
-/

namespace Erdos414

open Finset

/-- A nonzero `W` has few prime divisors `≥ Q`: `Q ^ #P ≤ W` for any set `P` of such primes. -/
theorem pow_card_le_of_primes_dvd (P : Finset ℕ) (W Q : ℕ) (hW : W ≠ 0)
    (hP : ∀ p ∈ P, p.Prime ∧ Q ≤ p ∧ p ∣ W) : Q ^ P.card ≤ W := by
  have hdvd : ∏ p ∈ P, p ∣ W :=
    Finset.prod_primes_dvd W (fun p hp => (hP p hp).1.prime) (fun p hp => (hP p hp).2.2)
  calc Q ^ P.card ≤ ∏ p ∈ P, p := Finset.pow_card_le_prod P id Q (fun p hp => (hP p hp).2.1)
    _ ≤ W := Nat.le_of_dvd (Nat.pos_of_ne_zero hW) hdvd

/-- **Exact averaging identity.** Choosing `q i ∈ E i` independently, the total over all choices of
`∏ᵢ (1 + B·[q i ∣ W i])` equals `∏ᵢ (#E i + B·#{q ∈ E i : q ∣ W i})`. -/
theorem sum_choices_prod {ι : Type*} [Fintype ι] [DecidableEq ι] (E : ι → Finset ℕ)
    (W : ι → ℕ) (B : ℝ) :
    ∑ σ ∈ Fintype.piFinset E, ∏ i, (1 + B * (if σ i ∣ W i then 1 else 0))
      = ∏ i, ((E i).card + B * ((E i).filter (· ∣ W i)).card) := by
  rw [← Finset.prod_univ_sum E (fun i q => (1 : ℝ) + B * (if q ∣ W i then 1 else 0))]
  refine Finset.prod_congr rfl fun i _ => ?_
  rw [Finset.sum_add_distrib, ← Finset.mul_sum, Finset.sum_boole]
  simp

/-- **Good choice exists.** If every `W i ≠ 0`, every `q ∈ E i` is a prime `≥ Q`, and
`Q ^ k > W i` for all `i`, then some choice `σ` has
`∏ᵢ (1 + B·[σ i ∣ W i]) ≤ ∏ᵢ (1 + B·k / #E i)`. -/
theorem exists_good_choice {ι : Type*} [Fintype ι] [DecidableEq ι] (E : ι → Finset ℕ)
    (hE : ∀ i, (E i).Nonempty) (W : ι → ℕ) (hW : ∀ i, W i ≠ 0) (Q k : ℕ) (hQ2 : 2 ≤ Q)
    (hEQ : ∀ i, ∀ q ∈ E i, q.Prime ∧ Q ≤ q) (hk : ∀ i, W i < Q ^ k) (B : ℝ) (hB : 0 ≤ B) :
    ∃ σ ∈ Fintype.piFinset E, ∏ i, (1 + B * (if σ i ∣ W i then 1 else 0))
      ≤ ∏ i, (1 + B * k / (E i).card) := by
  -- number of eligible primes dividing W i is < k
  have hcnt : ∀ i, ((E i).filter (· ∣ W i)).card ≤ k := by
    intro i
    by_contra h
    push Not at h
    have h1 := pow_card_le_of_primes_dvd ((E i).filter (· ∣ W i)) (W i) Q (hW i)
      (fun p hp => ⟨(hEQ i p (mem_filter.1 hp).1).1, (hEQ i p (mem_filter.1 hp).1).2,
        (mem_filter.1 hp).2⟩)
    have h2 : Q ^ k ≤ Q ^ ((E i).filter (· ∣ W i)).card := Nat.pow_le_pow_right (by omega) h.le
    have h3 := hk i
    omega
  have hne : (Fintype.piFinset E).Nonempty := Fintype.piFinset_nonempty.2 hE
  set N : ℝ := ((Fintype.piFinset E).card : ℝ)
  have hNpos : 0 < N := Nat.cast_pos.2 hne.card_pos
  have hcardpi : N = ∏ i, ((E i).card : ℝ) := by
    simp [N, Fintype.card_piFinset]
  -- the average of the product is ≤ the bound
  have hsum : ∑ σ ∈ Fintype.piFinset E, ∏ i, (1 + B * (if σ i ∣ W i then 1 else 0))
      ≤ ∑ σ ∈ Fintype.piFinset E, ∏ i, (1 + B * k / (E i).card) := by
    rw [sum_choices_prod, Finset.sum_const, nsmul_eq_mul]
    change _ ≤ N * _
    rw [hcardpi, ← Finset.prod_mul_distrib]
    refine Finset.prod_le_prod₀ (fun i _ => by positivity) fun i _ => ?_
    have hc : (0 : ℝ) < (E i).card := by exact_mod_cast (hE i).card_pos
    rw [mul_add, mul_one, mul_div_assoc', mul_div_cancel_left₀ _ hc.ne']
    gcongr
    exact_mod_cast hcnt i
  exact Finset.exists_le_of_sum_le hne hsum

/-- **Good choice for many targets at once (Formalized).** Targets `τ ∈ Tg` carry weights
`w τ ≥ 0`, multipliers `B τ ≥ 0`, and nonzero integers `W τ i < Q^k` (one per kill `i`). If every
`q ∈ E i` is a prime `≥ Q`, some single choice `σ` satisfies
`Σ_τ w τ ∏ᵢ (1 + B τ·[σ i ∣ W τ i]) ≤ Σ_τ w τ ∏ᵢ (1 + B τ·k / #E i)`.
(If the sets `E i` are pairwise disjoint, every choice uses distinct primes.) -/
theorem exists_good_choice_sum {ι : Type*} [Fintype ι] [DecidableEq ι] {κ : Type*}
    (Tg : Finset κ) (E : ι → Finset ℕ) (hE : ∀ i, (E i).Nonempty) (W : κ → ι → ℕ)
    (hW : ∀ τ i, W τ i ≠ 0) (Q k : ℕ) (hQ2 : 2 ≤ Q)
    (hEQ : ∀ i, ∀ q ∈ E i, q.Prime ∧ Q ≤ q) (hk : ∀ τ i, W τ i < Q ^ k)
    (w B : κ → ℝ) (hw : ∀ τ, 0 ≤ w τ) (hB : ∀ τ, 0 ≤ B τ) :
    ∃ σ ∈ Fintype.piFinset E,
      ∑ τ ∈ Tg, w τ * ∏ i, (1 + B τ * (if σ i ∣ W τ i then 1 else 0))
        ≤ ∑ τ ∈ Tg, w τ * ∏ i, (1 + B τ * k / (E i).card) := by
  have hcnt : ∀ τ i, ((E i).filter (· ∣ W τ i)).card ≤ k := by
    intro τ i
    by_contra h
    push Not at h
    have h1 := pow_card_le_of_primes_dvd ((E i).filter (· ∣ W τ i)) (W τ i) Q (hW τ i)
      (fun p hp => ⟨(hEQ i p (mem_filter.1 hp).1).1, (hEQ i p (mem_filter.1 hp).1).2,
        (mem_filter.1 hp).2⟩)
    have h2 : Q ^ k ≤ Q ^ ((E i).filter (· ∣ W τ i)).card := Nat.pow_le_pow_right (by omega) h.le
    have h3 := hk τ i
    omega
  have hne : (Fintype.piFinset E).Nonempty := Fintype.piFinset_nonempty.2 hE
  have hcardpi : ((Fintype.piFinset E).card : ℝ) = ∏ i, ((E i).card : ℝ) := by
    simp [Fintype.card_piFinset]
  apply Finset.exists_le_of_sum_le hne
  rw [Finset.sum_comm, Finset.sum_const, nsmul_eq_mul, Finset.mul_sum]
  refine Finset.sum_le_sum fun τ _ => ?_
  rw [← Finset.mul_sum, sum_choices_prod, hcardpi, mul_left_comm, ← Finset.prod_mul_distrib]
  refine mul_le_mul_of_nonneg_left ?_ (hw τ)
  refine Finset.prod_le_prod₀ (fun i _ => by have := hB τ; positivity) fun i _ => ?_
  have hc : (0 : ℝ) < (E i).card := by exact_mod_cast (hE i).card_pos
  rw [mul_add, mul_one, mul_div_assoc', mul_div_cancel_left₀ _ hc.ne']
  gcongr
  · exact hB τ
  · exact_mod_cast hcnt τ i

end Erdos414
