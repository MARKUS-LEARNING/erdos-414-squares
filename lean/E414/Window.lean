import Mathlib
import E414.SimpleDiv

/-!
# Incomplete periods (corrections/2026-12-21_T2-endpoint.md)

For a predicate of period `P`, any window of length `n` contains at most `(n / P + 1)` times
the number of hits in one period. Used for `p ∥ k² − j` (period `e²`, at most `2^ω(e)·e`
hits per period), which gives the corrected endpoint term `2^ω(e) · e / K` in Lemma T2.
-/

namespace Erdos414
open Finset

/-- Hits in a window shorter than one period inject into one period (via `t ↦ t % P`). -/
theorem count_window_lt (P : ℕ) (hP : 0 < P) (f : ℕ → Prop) [DecidablePred f]
    (hper : ∀ k, f (k + P) ↔ f k) (a n : ℕ) (hn : n ≤ P) :
    ((Ico a (a + n)).filter f).card ≤ ((range P).filter f).card := by
  have hmod : ∀ k, f k ↔ f (k % P) := by
    intro k
    have h : ∀ m r, f (r + m * P) ↔ f r := by
      intro m; induction m with
      | zero => intro r; simp
      | succ m ih => intro r; rw [Nat.succ_mul, ← add_assoc, hper, ih]
    conv_lhs => rw [← Nat.mod_add_div k P, mul_comm]
    exact h _ _
  apply Finset.card_le_card_of_injOn (fun t => t % P)
  · intro t ht
    rw [coe_filter] at ht
    rw [coe_filter]
    exact ⟨mem_range.2 (Nat.mod_lt _ hP), (hmod t).1 ht.2⟩
  · intro t₁ h₁ t₂ h₂ heq
    rw [coe_filter] at h₁ h₂
    have a1 := mem_Ico.1 h₁.1
    have a2 := mem_Ico.1 h₂.1
    have hm : t₁ ≡ t₂ [MOD P] := heq
    rcases le_total t₁ t₂ with h | h
    · have := (Nat.modEq_iff_dvd' h).1 hm
      rcases this with ⟨c, hc⟩
      rcases c with _ | c
      · omega
      · have : P ≤ t₂ - t₁ := by rw [hc]; exact Nat.le_mul_of_pos_right _ (Nat.succ_pos _)
        omega
    · have := (Nat.modEq_iff_dvd' h).1 hm.symm
      rcases this with ⟨c, hc⟩
      rcases c with _ | c
      · omega
      · have : P ≤ t₁ - t₂ := by rw [hc]; exact Nat.le_mul_of_pos_right _ (Nat.succ_pos _)
        omega

/-- **Incomplete-period bound (Formalized).** Any window of length `n` has at most
`(n / P + 1) · #(hits in one period)` hits. -/
theorem count_window_le (P : ℕ) (hP : 0 < P) (f : ℕ → Prop) [DecidablePred f]
    (hper : ∀ k, f (k + P) ↔ f k) :
    ∀ n a : ℕ, ((Ico a (a + n)).filter f).card ≤ (n / P + 1) * ((range P).filter f).card := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    intro a
    by_cases hn : n < P
    · rw [Nat.div_eq_of_lt hn, zero_add, one_mul]
      exact count_window_lt P hP f hper a n hn.le
    · push_neg at hn
      have hsplit : Ico a (a + n) = Ico a (a + P) ∪ Ico (a + P) (a + P + (n - P)) := by
        rw [Ico_union_Ico_eq_Ico (by omega) (by omega)]; congr 1; omega
      rw [hsplit, filter_union]
      refine (card_union_le _ _).trans ?_
      have h1 := count_window_lt P hP f hper a P le_rfl
      have h2 := ih (n - P) (by omega) (a + P)
      have hdiv : (n - P) / P + 1 = n / P := by
        conv_rhs => rw [show n = (n - P) + P by omega]
        rw [Nat.add_div_right _ hP]
      calc _ ≤ ((range P).filter f).card + ((n - P) / P + 1) * ((range P).filter f).card :=
            Nat.add_le_add h1 h2
        _ = (n / P + 1) * ((range P).filter f).card := by rw [hdiv]; ring

/-- The event "every `p ∈ T` divides `k² − j` exactly once" has period `Q` whenever every
`p²` divides `Q` (e.g. `Q = e²`, `e = ∏ p`). -/
theorem simple_all_periodic (T : Finset ℕ) (j : ℤ) (Q : ℕ) (hQ : ∀ p ∈ T, p ^ 2 ∣ Q) (k : ℕ) :
    (∀ p ∈ T, (p : ℤ) ∣ ((k + Q : ℕ) : ℤ) ^ 2 - j ∧ ¬ (p : ℤ) ^ 2 ∣ ((k + Q : ℕ) : ℤ) ^ 2 - j) ↔
    (∀ p ∈ T, (p : ℤ) ∣ (k : ℤ) ^ 2 - j ∧ ¬ (p : ℤ) ^ 2 ∣ (k : ℤ) ^ 2 - j) := by
  have key : ∀ p ∈ T, ∀ m : ℤ, (m ∣ (p : ℤ) ^ 2) →
      (m ∣ ((k + Q : ℕ) : ℤ) ^ 2 - j ↔ m ∣ (k : ℤ) ^ 2 - j) := by
    intro p hp m hm
    obtain ⟨c, hc⟩ := hQ p hp
    have hd : (m : ℤ) ∣ ((k + Q : ℕ) : ℤ) ^ 2 - j - ((k : ℤ) ^ 2 - j) := by
      have : ((k + Q : ℕ) : ℤ) ^ 2 - j - ((k : ℤ) ^ 2 - j) = (Q : ℤ) * (2 * k + Q) := by
        push_cast; ring
      rw [this]
      exact Dvd.dvd.mul_right (hm.trans ⟨c, by exact_mod_cast hc⟩) _
    constructor
    · intro h; have := (Int.dvd_sub h hd); simpa using this
    · intro h; have := Int.dvd_add h hd; simpa using this
  constructor
  · intro h p hp
    obtain ⟨h1, h2⟩ := h p hp
    exact ⟨(key p hp p (Dvd.intro_left _ (by ring))).1 h1,
      fun h3 => h2 ((key p hp _ dvd_rfl).2 h3)⟩
  · intro h p hp
    obtain ⟨h1, h2⟩ := h p hp
    exact ⟨(key p hp p (Dvd.intro_left _ (by ring))).2 h1,
      fun h3 => h2 ((key p hp _ dvd_rfl).1 h3)⟩

/-- **Corrected T2 endpoint, finite form (Formalized).** For `k` in any window of length `K`,
the number of `k` at which every `p ∈ T` is a simple prime factor of `k² − j` is at most
`(K / Q + 1) · R`, where `R` is the number of hits in one period `Q` (all `p² ∣ Q`).
With `Q = e²` and `R ≤ 2^ω(e)·e` this is `2^ω(e)(K/e + e)`, i.e. probability `2^ω(e)(1/e + e/K)`. -/
theorem count_simple_all_window (T : Finset ℕ) (j : ℤ) (Q : ℕ) (hQ0 : 0 < Q)
    (hQ : ∀ p ∈ T, p ^ 2 ∣ Q) (a K : ℕ) :
    ((Ico a (a + K)).filter (fun k : ℕ =>
        ∀ p ∈ T, (p : ℤ) ∣ (k : ℤ) ^ 2 - j ∧ ¬ (p : ℤ) ^ 2 ∣ (k : ℤ) ^ 2 - j)).card
      ≤ (K / Q + 1) * ((range Q).filter (fun k : ℕ =>
        ∀ p ∈ T, (p : ℤ) ∣ (k : ℤ) ^ 2 - j ∧ ¬ (p : ℤ) ^ 2 ∣ (k : ℤ) ^ 2 - j)).card :=
  count_window_le Q hQ0 _ (fun k => simple_all_periodic T j Q hQ k) K a

end Erdos414
