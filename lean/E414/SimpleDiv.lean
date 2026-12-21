import Mathlib
import E414.Counting

/-!
# Lemma C counting core (theory/exit_sets_grow.md): residues with `p ∥ k² − j`

* `count_periodic`: a predicate of period `P` holds on exactly `n` times as many `k < nP` as `k < P`.
* `count_simple_div`: exactly `p·ρ_j(p) − ρ_j(p²)` residues `x mod p²` have `p ∣ x² − j` and `p² ∤ x² − j`.
* `count_pair_le`: for coprime moduli, the joint count is at most the product (CRT injection).
-/

namespace Erdos414

open Finset

/-- **Periodic counting (Formalized).** -/
theorem count_periodic (P n : ℕ) (f : ℕ → Prop) [DecidablePred f]
    (hper : ∀ k, f (k + P) ↔ f k) :
    ((range (n * P)).filter f).card = n * ((range P).filter f).card := by
  have hshift : ∀ m k, f (m * P + k) ↔ f k := by
    intro m
    induction m with
    | zero => intro k; simp
    | succ m ih =>
      intro k
      have : (m + 1) * P + k = (m * P + k) + P := by ring
      rw [this, hper, ih]
  induction n with
  | zero => simp
  | succ n ih =>
    have hc : ∀ N, ((range N).filter f).card = ∑ x ∈ range N, if f x then 1 else 0 := by
      intro N; rw [card_filter]
    rw [hc, show (n + 1) * P = n * P + P by ring, Finset.sum_range_add, ← hc, ih]
    have : (∑ x ∈ range P, if f (n * P + x) then 1 else 0) = ((range P).filter f).card := by
      rw [card_filter]
      apply sum_congr rfl
      intro x _
      simp only [hshift n x]
    rw [this]; ring

/-- **Exact count of simple divisibility (Formalized).** -/
theorem count_simple_div (p : ℕ) (hp : 0 < p) (j : ℤ) :
    ((range (p ^ 2)).filter (fun x : ℕ =>
      (p : ℤ) ∣ (x : ℤ) ^ 2 - j ∧ ¬ (p : ℤ) ^ 2 ∣ (x : ℤ) ^ 2 - j)).card
      = p * rho p j - rho (p ^ 2) j := by
  classical
  set A := (range (p ^ 2)).filter (fun x : ℕ => (p : ℤ) ∣ (x : ℤ) ^ 2 - j)
  set B := (range (p ^ 2)).filter (fun x : ℕ => (p : ℤ) ^ 2 ∣ (x : ℤ) ^ 2 - j)
  have hfilt : (range (p ^ 2)).filter (fun x : ℕ =>
      (p : ℤ) ∣ (x : ℤ) ^ 2 - j ∧ ¬ (p : ℤ) ^ 2 ∣ (x : ℤ) ^ 2 - j) = A \ B := by
    ext x; simp [A, B, mem_filter, mem_sdiff]; tauto
  have hBA : B ⊆ A := by
    intro x hx
    simp only [B, A, mem_filter] at hx ⊢
    exact ⟨hx.1, dvd_trans (dvd_pow_self _ two_ne_zero) hx.2⟩
  rw [hfilt, card_sdiff, inter_eq_left.mpr hBA]
  have hA : A.card = p * rho p j := by
    have hper : ∀ k : ℕ, ((p : ℤ) ∣ ((k + p : ℕ) : ℤ) ^ 2 - j ↔ (p : ℤ) ∣ (k : ℤ) ^ 2 - j) := by
      intro k
      have : ((k + p : ℕ) : ℤ) ^ 2 - j = ((k : ℤ) ^ 2 - j) + (p : ℤ) * (2 * k + p) := by
        push_cast; ring
      rw [this]
      exact (dvd_add_left (dvd_mul_right _ _))
    have := count_periodic p p (fun x : ℕ => (p : ℤ) ∣ (x : ℤ) ^ 2 - j) hper
    simp only [A, sq, rho]
    rw [show p * p = p * p from rfl] at *
    simpa [sq] using this
  have hB : B.card = rho (p ^ 2) j := by
    simp only [B, rho]; push_cast; rfl
  rw [hA, hB]

end Erdos414

namespace Erdos414
open Finset

/-- **Joint count, CRT injection (Formalized).** For coprime `a, b > 0` and any predicates `F`
(depending only on `x mod a`) and `G` (on `x mod b`), the number of `x < ab` satisfying both is at
most the product of the single counts. -/
theorem count_pair_le (a b : ℕ) (ha : 0 < a) (hb : 0 < b) (hab : Nat.Coprime a b)
    (F G : ℕ → Prop) [DecidablePred F] [DecidablePred G]
    (hF : ∀ x, F x ↔ F (x % a)) (hG : ∀ x, G x ↔ G (x % b)) :
    ((range (a * b)).filter (fun x => F x ∧ G x)).card
      ≤ ((range a).filter F).card * ((range b).filter G).card := by
  rw [← card_product]
  apply Finset.card_le_card_of_injOn (fun y => (y % a, y % b))
  · intro y hy
    rw [coe_filter] at hy
    rw [coe_product, Set.mem_prod, coe_filter, coe_filter]
    exact ⟨⟨mem_range.2 (Nat.mod_lt _ ha), (hF y).1 hy.2.1⟩,
      ⟨mem_range.2 (Nat.mod_lt _ hb), (hG y).1 hy.2.2⟩⟩
  · intro y₁ hy₁ y₂ hy₂ heq
    rw [coe_filter] at hy₁ hy₂
    have h1 := mem_range.1 hy₁.1
    have h2 := mem_range.1 hy₂.1
    simp only [Prod.mk.injEq] at heq
    have hm : y₁ ≡ y₂ [MOD a * b] :=
      (Nat.modEq_and_modEq_iff_modEq_mul hab).1 ⟨heq.1, heq.2⟩
    exact Nat.ModEq.eq_of_lt_of_lt hm h1 h2

end Erdos414
