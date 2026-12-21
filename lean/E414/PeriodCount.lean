import Mathlib
import E414.SimpleDiv
import E414.CRTEq
import E414.LocalFactor

/-!
# The per-period count R_T (closes the last informal finite step of the T2 endpoint,
corrections/2026-12-21_T2-endpoint.md)

For a finite set `T` of primes, the number of `x mod ∏ p²` at which every `p ∈ T` divides
`x² − j` exactly once equals the product of the single-prime counts, and is at most
`2^|T| · ∏ p` (that is, `2^ω(e) · e` with `e = ∏ p`).
-/

namespace Erdos414
open Finset

/-- `p` divides `x² − j` exactly once. -/
def simpleAt (p : ℕ) (j : ℤ) (x : ℕ) : Prop :=
  (p : ℤ) ∣ (x : ℤ) ^ 2 - j ∧ ¬ (p : ℤ) ^ 2 ∣ (x : ℤ) ^ 2 - j

instance (p : ℕ) (j : ℤ) : DecidablePred (simpleAt p j) := fun _ => by
  unfold simpleAt; infer_instance

/-- Divisibility of `x² − j` by a divisor `m` of `Q` depends only on `x mod Q`. -/
theorem dvd_sq_sub_mod (Q : ℕ) (m : ℤ) (hm : m ∣ (Q : ℤ)) (j : ℤ) (x : ℕ) :
    m ∣ (x : ℤ) ^ 2 - j ↔ m ∣ ((x % Q : ℕ) : ℤ) ^ 2 - j := by
  have hx : ((x : ℕ) : ℤ) = ((x % Q : ℕ) : ℤ) + (Q : ℤ) * ((x / Q : ℕ) : ℤ) := by
    have := Nat.mod_add_div x Q; exact_mod_cast this.symm
  have hd : m ∣ ((x : ℤ) ^ 2 - j) - (((x % Q : ℕ) : ℤ) ^ 2 - j) := by
    have : ((x : ℤ) ^ 2 - j) - (((x % Q : ℕ) : ℤ) ^ 2 - j)
        = (Q : ℤ) * (((x / Q : ℕ) : ℤ) * ((x : ℤ) + ((x % Q : ℕ) : ℤ))) := by
      rw [hx]; ring
    rw [this]; exact Dvd.dvd.mul_right hm _
  constructor
  · intro h; have := Int.dvd_sub h hd; simpa using this
  · intro h; have := Int.dvd_add h hd; simpa using this

theorem simpleAt_mod (p : ℕ) (j : ℤ) (Q : ℕ) (hQ : p ^ 2 ∣ Q) (x : ℕ) :
    simpleAt p j x ↔ simpleAt p j (x % Q) := by
  have h2 : ((p : ℤ) ^ 2) ∣ (Q : ℤ) := by exact_mod_cast hQ
  have h1 : (p : ℤ) ∣ (Q : ℤ) := (Dvd.intro _ (by ring) : (p : ℤ) ∣ (p : ℤ) ^ 2).trans h2
  unfold simpleAt
  rw [dvd_sq_sub_mod Q _ h1, dvd_sq_sub_mod Q _ h2]

/-- **CRT product over a set of primes (Formalized).** -/
theorem count_simpleAll_eq (j : ℤ) (T : Finset ℕ) (hT : ∀ p ∈ T, p.Prime) :
    ((range (∏ p ∈ T, p ^ 2)).filter (fun x => ∀ p ∈ T, simpleAt p j x)).card
      = ∏ p ∈ T, ((range (p ^ 2)).filter (simpleAt p j)).card := by
  induction T using Finset.induction_on with
  | empty => simp
  | @insert a s ha ih =>
    have hTa : a.Prime := hT a (mem_insert_self a s)
    have hTs : ∀ p ∈ s, p.Prime := fun p hp => hT p (mem_insert_of_mem hp)
    rw [prod_insert ha, prod_insert ha, ← ih hTs]
    have hpos : 0 < ∏ p ∈ s, p ^ 2 :=
      prod_pos (fun p hp => pow_pos (hTs p hp).pos 2)
    have hcop : Nat.Coprime (a ^ 2) (∏ p ∈ s, p ^ 2) := by
      apply Nat.Coprime.prod_right
      intro p hp
      have hne : a ≠ p := fun h => ha (h ▸ hp)
      exact Nat.Coprime.pow 2 2 ((Nat.coprime_primes hTa (hTs p hp)).2 hne)
    have hF : ∀ x, simpleAt a j x ↔ simpleAt a j (x % a ^ 2) :=
      simpleAt_mod a j (a ^ 2) dvd_rfl
    have hG : ∀ x, (∀ p ∈ s, simpleAt p j x) ↔ (∀ p ∈ s, simpleAt p j (x % ∏ q ∈ s, q ^ 2)) := by
      intro x
      constructor
      · intro h p hp
        exact (simpleAt_mod p j (∏ q ∈ s, q ^ 2) (dvd_prod_of_mem (fun q => q ^ 2) hp) x).1 (h p hp)
      · intro h p hp
        exact (simpleAt_mod p j (∏ q ∈ s, q ^ 2) (dvd_prod_of_mem (fun q => q ^ 2) hp) x).2 (h p hp)
    rw [← count_pair_eq (a ^ 2) (∏ p ∈ s, p ^ 2) (pow_pos hTa.pos 2) hpos hcop
      (simpleAt a j) (fun x => ∀ p ∈ s, simpleAt p j x) hF hG]
    congr 1
    apply filter_congr
    intro x _
    exact forall_mem_insert _ _ _

/-- One prime: at most `2p` residues mod `p²` are simple roots. -/
theorem count_simpleAt_le (p : ℕ) (hp : p.Prime) (j : ℤ) :
    ((range (p ^ 2)).filter (simpleAt p j)).card ≤ 2 * p := by
  have : Fact p.Prime := ⟨hp⟩
  have hrho : rho p j ≤ 2 := by
    have := sqrt_count_le p 1 j
    simpa [rho] using this
  have h := count_simple_div p hp.pos j
  have : ((range (p ^ 2)).filter (simpleAt p j)).card = p * rho p j - rho (p ^ 2) j := h
  rw [this]
  calc p * rho p j - rho (p ^ 2) j ≤ p * rho p j := Nat.sub_le _ _
    _ ≤ p * 2 := Nat.mul_le_mul_left _ hrho
    _ = 2 * p := by ring

/-- **R_T ≤ 2^ω(e)·e (Formalized).** -/
theorem count_simpleAll_le (j : ℤ) (T : Finset ℕ) (hT : ∀ p ∈ T, p.Prime) :
    ((range (∏ p ∈ T, p ^ 2)).filter (fun x => ∀ p ∈ T, simpleAt p j x)).card
      ≤ 2 ^ T.card * ∏ p ∈ T, p := by
  rw [count_simpleAll_eq j T hT, ← prod_const, ← prod_mul_distrib]
  exact prod_le_prod' (fun p hp => count_simpleAt_le p (hT p hp) j)

end Erdos414
