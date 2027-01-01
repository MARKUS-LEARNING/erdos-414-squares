import E414.Feeding
import Mathlib.NumberTheory.ArithmeticFunction.Misc

/-!
# Infinitely many fed squares from the Goldston–Graham–Pintz–Yıldırım Basic Theorem

`IsE2 C u`: u = p·q with p ≠ q primes, both > C.

Three forms: L₁ = 2310x + 61, L₂ = 154x + 3, L₃ = 30x + 1. With a = (1, 15, 77), a_i·L_i = 2310x + t_i, t = (61, 45, 77).
If two of the L_i(x) are E2 numbers with primes > 100, then n = a_i L_i · a_k L_k has τ(n) = c² and
n + τ(n) = m², where c = (t_k − t_i)/2 and m = 2310x + (t_i + t_k)/2.

* `fed_of_pair12`, `fed_of_pair13`, `fed_of_pair23` : each pair gives a fed square (unconditional).
* `fed_squares_infinite_of_GGPY` : the GGPY Basic Theorem for this admissible triple (hypothesis `GGPYTriple`)
  implies that the set of fed squares is infinite.
-/

namespace Erdos414

open Finset

def IsE2 (C u : ℕ) : Prop := ∃ p q, p.Prime ∧ q.Prime ∧ p ≠ q ∧ C < p ∧ C < q ∧ u = p * q

theorem card_divisors_E2 {C u : ℕ} (hu : IsE2 C u) : u.divisors.card = 4 := by
  obtain ⟨p, q, hp, hq, hpq, -, -, rfl⟩ := hu
  rw [Nat.Coprime.card_divisors_mul ((Nat.coprime_primes hp hq).2 hpq), hp.divisors, hq.divisors,
    card_pair hp.one_lt.ne, card_pair hq.one_lt.ne]

/-- A prime above `C` dividing `u` does not divide a nonzero `w ≤ C`. -/
theorem E2_coprime_small {C u w : ℕ} (hu : IsE2 C u) (hw0 : 0 < w) (hwC : w ≤ C) :
    Nat.Coprime u w := by
  obtain ⟨p, q, hp, hq, -, hpC, hqC, rfl⟩ := hu
  refine Nat.Coprime.mul_left ?_ ?_
  · exact (Nat.Prime.coprime_iff_not_dvd hp).2 fun h => by
      have := Nat.le_of_dvd hw0 h; omega
  · exact (Nat.Prime.coprime_iff_not_dvd hq).2 fun h => by
      have := Nat.le_of_dvd hw0 h; omega

/-- Two E2 numbers with primes above `C` are coprime when `α u = β v + d`, `0 < d ≤ C`. -/
theorem E2_coprime_shift {C u v α β d : ℕ} (hu : IsE2 C u) (hv : IsE2 C v)
    (hd0 : 0 < d) (hdC : d ≤ C) (hrel : α * u = β * v + d) : Nat.Coprime u v := by
  obtain ⟨p, q, hp, hq, -, hpC, hqC, rfl⟩ := hu
  have key : ∀ r, r.Prime → C < r → r ∣ p * q → Nat.Coprime r v := by
    intro r hr hrC hru
    refine (Nat.Prime.coprime_iff_not_dvd hr).2 fun hrv => ?_
    have h1 : r ∣ α * (p * q) := dvd_mul_of_dvd_right hru α
    have h2 : r ∣ β * v := dvd_mul_of_dvd_right hrv β
    have h3 : r ∣ d := by
      have := (Nat.dvd_add_right h2).1 (hrel ▸ h1)
      exact this
    have := Nat.le_of_dvd hd0 h3; omega
  exact Nat.Coprime.mul_left (key p hp hpC (dvd_mul_right p q)) (key q hq hqC (dvd_mul_left q p))

theorem step_of_pair12 (x : ℕ) (h1 : IsE2 100 (2310 * x + 61)) (h2 : IsE2 100 (154 * x + 3)) :
    h ((2310 * x + 53) ^ 2 - 64) = (2310 * x + 53) ^ 2 := by
  have eq : (2310 * x + 53) ^ 2 - 64 = 15 * (154 * x + 3) * (2310 * x + 61) := by
    rw [show (2310 * x + 53) ^ 2 = 15 * (154 * x + 3) * (2310 * x + 61) + 64 by ring, Nat.add_sub_cancel]
  rw [eq]
  have c12 := E2_coprime_shift h1 h2 (α := 1) (β := 15) (d := 16) (by norm_num) (by norm_num) (by ring)
  have c1 := E2_coprime_small h1 (w := 15) (by norm_num) (by norm_num)
  have c2 := E2_coprime_small h2 (w := 15) (by norm_num) (by norm_num)
  have hcop : Nat.Coprime (15 * (154 * x + 3)) (2310 * x + 61) :=
    Nat.Coprime.mul_left c1.symm c12.symm
  have h15 : (15 : ℕ).divisors.card = 4 := by decide
  have hτ : (15 * (154 * x + 3) * (2310 * x + 61)).divisors.card = 64 := by
    rw [Nat.Coprime.card_divisors_mul hcop, Nat.Coprime.card_divisors_mul c2.symm, h15,
      card_divisors_E2 h1, card_divisors_E2 h2]
  unfold h; rw [hτ]; ring

theorem fed_of_pair12 (x : ℕ) (h1 : IsE2 100 (2310 * x + 61)) (h2 : IsE2 100 (154 * x + 3)) :
    ((2310 * x + 53) ^ 2) ∈ fedSquares := by
  exact ⟨⟨2310 * x + 53, by ring⟩, _, step_of_pair12 x h1 h2⟩

theorem step_of_pair13 (x : ℕ) (h1 : IsE2 100 (2310 * x + 61)) (h3 : IsE2 100 (30 * x + 1)) :
    h ((2310 * x + 69) ^ 2 - 64) = (2310 * x + 69) ^ 2 := by
  have eq : (2310 * x + 69) ^ 2 - 64 = (2310 * x + 61) * (77 * (30 * x + 1)) := by
    rw [show (2310 * x + 69) ^ 2 = (2310 * x + 61) * (77 * (30 * x + 1)) + 64 by ring, Nat.add_sub_cancel]
  rw [eq]
  have c13 := E2_coprime_shift h3 h1 (α := 77) (β := 1) (d := 16) (by norm_num) (by norm_num) (by ring)
  have c3 := E2_coprime_small h3 (w := 77) (by norm_num) (by norm_num)
  have c1 := E2_coprime_small h1 (w := 77) (by norm_num) (by norm_num)
  have hcop : Nat.Coprime (2310 * x + 61) (77 * (30 * x + 1)) :=
    Nat.Coprime.mul_right c1 c13.symm
  have h77 : (77 : ℕ).divisors.card = 4 := by decide
  have hτ : ((2310 * x + 61) * (77 * (30 * x + 1))).divisors.card = 64 := by
    rw [Nat.Coprime.card_divisors_mul hcop, Nat.Coprime.card_divisors_mul c3.symm, h77,
      card_divisors_E2 h1, card_divisors_E2 h3]
  unfold h; rw [hτ]; ring

theorem fed_of_pair13 (x : ℕ) (h1 : IsE2 100 (2310 * x + 61)) (h3 : IsE2 100 (30 * x + 1)) :
    ((2310 * x + 69) ^ 2) ∈ fedSquares := by
  exact ⟨⟨2310 * x + 69, by ring⟩, _, step_of_pair13 x h1 h3⟩

theorem step_of_pair23 (x : ℕ) (h2 : IsE2 100 (154 * x + 3)) (h3 : IsE2 100 (30 * x + 1)) :
    h ((2310 * x + 61) ^ 2 - 256) = (2310 * x + 61) ^ 2 := by
  have eq : (2310 * x + 61) ^ 2 - 256 = (15 * (154 * x + 3)) * (77 * (30 * x + 1)) := by
    rw [show (2310 * x + 61) ^ 2 = (15 * (154 * x + 3)) * (77 * (30 * x + 1)) + 256 by ring, Nat.add_sub_cancel]
  rw [eq]
  have c23 := E2_coprime_shift h3 h2 (α := 77) (β := 15) (d := 32) (by norm_num) (by norm_num) (by ring)
  have c2_15 := E2_coprime_small h2 (w := 15) (by norm_num) (by norm_num)
  have c2_77 := E2_coprime_small h2 (w := 77) (by norm_num) (by norm_num)
  have c3_15 := E2_coprime_small h3 (w := 15) (by norm_num) (by norm_num)
  have c3_77 := E2_coprime_small h3 (w := 77) (by norm_num) (by norm_num)
  have c1577 : Nat.Coprime 15 77 := by decide
  have hcopL : Nat.Coprime (15 * (154 * x + 3)) 77 := Nat.Coprime.mul_left c1577 c2_77
  have hcopR : Nat.Coprime (15 * (154 * x + 3)) (30 * x + 1) :=
    Nat.Coprime.mul_left c3_15.symm c23.symm
  have hcop : Nat.Coprime (15 * (154 * x + 3)) (77 * (30 * x + 1)) :=
    Nat.Coprime.mul_right hcopL hcopR
  have h15 : (15 : ℕ).divisors.card = 4 := by decide
  have h77 : (77 : ℕ).divisors.card = 4 := by decide
  have hτ : ((15 * (154 * x + 3)) * (77 * (30 * x + 1))).divisors.card = 256 := by
    rw [Nat.Coprime.card_divisors_mul hcop, Nat.Coprime.card_divisors_mul c2_15.symm,
      Nat.Coprime.card_divisors_mul c3_77.symm, h15, h77, card_divisors_E2 h2, card_divisors_E2 h3]
  unfold h; rw [hτ]; ring

theorem fed_of_pair23 (x : ℕ) (h2 : IsE2 100 (154 * x + 3)) (h3 : IsE2 100 (30 * x + 1)) :
    ((2310 * x + 61) ^ 2) ∈ fedSquares := by
  exact ⟨⟨2310 * x + 61, by ring⟩, _, step_of_pair23 x h2 h3⟩

/-- The conclusion of the GGPY Basic Theorem (Goldston–Graham–Pintz–Yıldırım, arXiv 0803.2636)
for the admissible triple (2310x+61, 154x+3, 30x+1) with C = 100. Stated as a hypothesis: it is a
published theorem, not proved here. -/
def GGPYTriple : Prop :=
  ∀ N : ℕ, ∃ x, N ≤ x ∧
    ((IsE2 100 (2310 * x + 61) ∧ IsE2 100 (154 * x + 3)) ∨
     (IsE2 100 (2310 * x + 61) ∧ IsE2 100 (30 * x + 1)) ∨
     (IsE2 100 (154 * x + 3) ∧ IsE2 100 (30 * x + 1)))

/-- **GGPY ⇒ infinitely many fed squares (blueprint L2).** -/
theorem fed_squares_infinite_of_GGPY (H : GGPYTriple) : fedSquares.Infinite := by
  refine Set.infinite_of_forall_exists_gt fun N => ?_
  obtain ⟨x, hx, hc⟩ := H N
  rcases hc with ⟨a, b⟩ | ⟨a, b⟩ | ⟨a, b⟩
  · exact ⟨_, fed_of_pair12 x a b, by nlinarith⟩
  · exact ⟨_, fed_of_pair13 x a b, by nlinarith⟩
  · exact ⟨_, fed_of_pair23 x a b, by nlinarith⟩

end Erdos414
