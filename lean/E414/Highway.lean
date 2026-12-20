import Mathlib

/-!
# Erdős Problem 414: the highway lemma

`h n = n + τ n`. On the residue class `n ≡ 2 (mod 4)` the orbit stays put
unless `n = 2 s²` with `s` odd. Consequently, an orbit that is on the class
`2 mod 4` can only reach a perfect square after passing through some `2 s²`, `s` odd.
-/

namespace Erdos414

open Finset

/-- Spiro's map `h(n) = n + τ(n)`. -/
def h (n : ℕ) : ℕ := n + n.divisors.card

/-- A non-square has an even number of divisors. -/
theorem even_card_divisors_of_not_isSquare {m : ℕ} (hm : 0 < m) (hsq : ¬ IsSquare m) :
    Even m.divisors.card := by
  classical
  set A := m.divisors.filter (fun d => d * d < m)
  set B := m.divisors.filter (fun d => m < d * d)
  have hsplit : m.divisors = A ∪ B := by
    ext d
    simp only [A, B, mem_union, mem_filter]
    constructor
    · intro hd
      rcases lt_trichotomy (d * d) m with h1 | h1 | h1
      · exact Or.inl ⟨hd, h1⟩
      · exact absurd ⟨d, h1.symm⟩ hsq
      · exact Or.inr ⟨hd, h1⟩
    · rintro (⟨hd, _⟩ | ⟨hd, _⟩) <;> exact hd
  have hdisj : Disjoint A B := by
    rw [Finset.disjoint_left]
    intro d hA hB
    simp only [A, B, mem_filter] at hA hB
    omega
  have hcard : B.card = A.card := by
    apply Finset.card_bij (fun d _ => m / d)
    · intro d hd
      simp only [B, A, mem_filter, Nat.mem_divisors] at hd ⊢
      obtain ⟨⟨hdm, -⟩, hlt⟩ := hd
      obtain ⟨e, rfl⟩ := hdm
      have hd0 : 0 < d := Nat.pos_of_mul_pos_right hm
      rw [Nat.mul_div_cancel_left e hd0]
      refine ⟨⟨Dvd.intro_left d rfl, by omega⟩, ?_⟩
      by_contra hge
      rw [not_lt] at hge
      have : d * e ≤ e * e := by nlinarith
      nlinarith
    · intro a ha b hb hab
      simp only [B, mem_filter, Nat.mem_divisors] at ha hb
      exact (Nat.div_eq_iff_eq_of_dvd_dvd hm.ne' ha.1.1 hb.1.1).1 hab
    · intro e he
      simp only [A, B, mem_filter, Nat.mem_divisors] at he ⊢
      obtain ⟨⟨hem, -⟩, hlt⟩ := he
      obtain ⟨d, rfl⟩ := hem
      have he0 : 0 < e := Nat.pos_of_mul_pos_right hm
      refine ⟨d, ⟨⟨Dvd.intro_left e rfl, by omega⟩, ?_⟩, ?_⟩
      · by_contra hle
        rw [not_lt] at hle
        have : e * d ≤ d * d := by nlinarith
        nlinarith
      · have hd0 : 0 < d := Nat.pos_of_mul_pos_left hm
        exact Nat.mul_div_cancel e hd0
  rw [hsplit, card_union_of_disjoint hdisj, hcard]
  exact ⟨A.card, rfl⟩

/-- `τ(2m) = 2 τ(m)` for odd `m`. -/
theorem card_divisors_two_mul {m : ℕ} (hm : Odd m) :
    (2 * m).divisors.card = 2 * m.divisors.card := by
  have hcop : Nat.Coprime 2 m := (Nat.coprime_two_left).2 hm
  rw [Nat.Coprime.card_divisors_mul hcop, Nat.Prime.divisors Nat.prime_two]
  rfl

/-- Doubling commutes with `h` on odd numbers: `h(2m) = 2 h(m)`. -/
theorem h_two_mul {m : ℕ} (hm : Odd m) : h (2 * m) = 2 * h m := by
  unfold h
  rw [card_divisors_two_mul hm]
  ring

/-- No number `≡ 2 (mod 4)` is a perfect square. -/
theorem not_isSquare_of_mod_four {n : ℕ} (hn : n % 4 = 2) : ¬ IsSquare n := by
  rintro ⟨r, rfl⟩
  rcases Nat.even_or_odd r with ⟨k, rfl⟩ | ⟨k, rfl⟩ <;> ring_nf at hn <;> omega

/-- The highway step: if `n ≡ 2 (mod 4)` and `n / 2` is not a square, then `h n ≡ 2 (mod 4)`. -/
theorem h_mod_four {n : ℕ} (hn : n % 4 = 2) (hsq : ¬ IsSquare (n / 2)) : h n % 4 = 2 := by
  obtain ⟨m, hm, rfl⟩ : ∃ m, Odd m ∧ n = 2 * m := ⟨n / 2, ⟨n / 4, by omega⟩, by omega⟩
  rw [h_two_mul hm]
  have hm0 : 0 < m := hm.pos
  have hsq' : ¬ IsSquare m := by simpa [Nat.mul_div_cancel_left m (by norm_num : 0 < 2)] using hsq
  obtain ⟨t, ht⟩ := even_card_divisors_of_not_isSquare hm0 hsq'
  obtain ⟨k, rfl⟩ := hm
  unfold h
  rw [ht]
  omega

/-- If `n ≡ 2 (mod 4)` and `n / 2` is a square, then `n = 2 s²` with `s` odd. -/
theorem exit_form {n : ℕ} (hn : n % 4 = 2) (hsq : IsSquare (n / 2)) :
    ∃ s, Odd s ∧ n = 2 * s ^ 2 := by
  obtain ⟨s, hs⟩ := hsq
  refine ⟨s, ?_, by rw [sq, ← hs]; omega⟩
  rcases Nat.even_or_odd s with ⟨k, rfl⟩ | hodd
  · exfalso; ring_nf at hs; omega
  · exact hodd

/-- **Highway lemma.** If some orbit term `h^[i] a` is `≡ 2 (mod 4)` and a later term
`h^[j] a` (`i ≤ j`) is a perfect square, then some term `h^[l] a` with `i ≤ l < j`
equals `2 s²` with `s` odd. -/
theorem highway_exit (a : ℕ) :
    ∀ d i, (h^[i] a) % 4 = 2 → IsSquare (h^[i + d] a) →
      ∃ l, i ≤ l ∧ l < i + d ∧ ∃ s, Odd s ∧ h^[l] a = 2 * s ^ 2 := by
  intro d
  induction d with
  | zero =>
    intro i hi hsq
    exact absurd hsq (not_isSquare_of_mod_four hi)
  | succ d ih =>
    intro i hi hsq
    by_cases hx : IsSquare ((h^[i] a) / 2)
    · obtain ⟨s, hs, he⟩ := exit_form hi hx
      exact ⟨i, le_rfl, by omega, s, hs, he⟩
    · have hnext : (h^[i + 1] a) % 4 = 2 := by
        rw [Function.iterate_succ_apply']
        exact h_mod_four hi hx
      have hsq' : IsSquare (h^[(i + 1) + d] a) := by
        rwa [show i + 1 + d = i + (d + 1) by omega]
      obtain ⟨l, hl1, hl2, s, hs, he⟩ := ih (i + 1) hnext hsq'
      exact ⟨l, by omega, by omega, s, hs, he⟩

end Erdos414
