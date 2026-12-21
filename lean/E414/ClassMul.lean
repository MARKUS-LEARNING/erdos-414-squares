import Mathlib
import E414.Counting

/-!
# Submultiplicativity of class-restricted root counts (endpoint chain, step 3)

`rhoClass E M x₀ d` counts roots `y mod E` of `y² ≡ d` with `y ≡ x₀ (mod gcd(E, M))`.
For coprime `a, b` it is submultiplicative, and it never exceeds the unrestricted count `rho`.
-/

namespace Erdos414

open Finset

/-- `rhoClass ≤ rho` (the class condition only removes roots). -/
theorem rhoClass_le_rho (E M x₀ : ℕ) (d : ℤ) : rhoClass E M x₀ d ≤ rho E d := by
  unfold rhoClass rho
  apply card_le_card
  intro y hy
  rw [mem_filter] at hy ⊢
  exact ⟨hy.1, hy.2.2⟩

/-- **CRT submultiplicativity for class-restricted counts (Formalized).** For coprime `a, b > 0`,
`rhoClass(ab) ≤ rhoClass(a) · rhoClass(b)`. -/
theorem rhoClass_mul_le (a b M x₀ : ℕ) (d : ℤ) (ha : 0 < a) (hb : 0 < b) (hab : Nat.Coprime a b) :
    rhoClass (a * b) M x₀ d ≤ rhoClass a M x₀ d * rhoClass b M x₀ d := by
  unfold rhoClass
  rw [← card_product]
  apply Finset.card_le_card_of_injOn (fun y => (y % a, y % b))
  · intro y hy
    rw [coe_filter] at hy
    obtain ⟨_, hcl, key⟩ := hy
    rw [coe_product, Set.mem_prod, coe_filter, coe_filter]
    have hcl' : y ≡ x₀ [MOD Nat.gcd (a * b) M] := hcl
    have red : ∀ c : ℕ, 0 < c → c ∣ a * b → (c : ℤ) ∣ (y : ℤ) ^ 2 - d →
        (y % c < c ∧ (y % c) % Nat.gcd c M = x₀ % Nat.gcd c M ∧
          (c : ℤ) ∣ ((y % c : ℕ) : ℤ) ^ 2 - d) := by
      intro c hc hcab hdc
      refine ⟨Nat.mod_lt _ hc, ?_, ?_⟩
      · have hg : Nat.gcd c M ∣ Nat.gcd (a * b) M := Nat.gcd_dvd_gcd_of_dvd_left _ hcab
        have h1 : y % c ≡ y [MOD Nat.gcd c M] :=
          (Nat.mod_modEq y c).of_dvd (Nat.gcd_dvd_left c M)
        exact h1.trans (hcl'.of_dvd hg)
      · have hxy : (c : ℤ) ∣ (y : ℤ) - ((y % c : ℕ) : ℤ) := by
          refine ⟨((y / c : ℕ) : ℤ), ?_⟩
          have h := congrArg (fun n : ℕ => (n : ℤ)) (Nat.div_add_mod y c)
          push_cast at h ⊢
          linarith
        have : ((y % c : ℕ) : ℤ) ^ 2 - d =
            ((y : ℤ) ^ 2 - d) - ((y : ℤ) - ((y % c : ℕ) : ℤ)) * ((y : ℤ) + ((y % c : ℕ) : ℤ)) := by
          ring
        rw [this]
        exact dvd_sub hdc (dvd_mul_of_dvd_left hxy _)
    have hA := red a ha (dvd_mul_right a b) (dvd_trans (by push_cast; exact dvd_mul_right _ _) key)
    have hB := red b hb (dvd_mul_left b a) (dvd_trans (by push_cast; exact dvd_mul_left _ _) key)
    exact ⟨⟨mem_range.2 hA.1, hA.2.1, hA.2.2⟩, ⟨mem_range.2 hB.1, hB.2.1, hB.2.2⟩⟩
  · intro y₁ hy₁ y₂ hy₂ heq
    rw [coe_filter] at hy₁ hy₂
    have h1 := mem_range.1 hy₁.1
    have h2 := mem_range.1 hy₂.1
    simp only [Prod.mk.injEq] at heq
    have hma : y₁ ≡ y₂ [MOD a] := heq.1
    have hmb : y₁ ≡ y₂ [MOD b] := heq.2
    have hm : y₁ ≡ y₂ [MOD a * b] := (Nat.modEq_and_modEq_iff_modEq_mul hab).1 ⟨hma, hmb⟩
    exact Nat.ModEq.eq_of_lt_of_lt hm h1 h2

end Erdos414
