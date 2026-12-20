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

/-- Divisors split into those below the square root, those above it, and the root itself;
the first two sets have the same size (via `d ↦ m / d`). -/
theorem card_divisors_eq (m : ℕ) (hm : 0 < m) :
    m.divisors.card = 2 * (m.divisors.filter (fun d => d * d < m)).card
      + (m.divisors.filter (fun d => d * d = m)).card := by
  classical
  set A := m.divisors.filter (fun d => d * d < m)
  set B := m.divisors.filter (fun d => m < d * d)
  set C := m.divisors.filter (fun d => d * d = m)
  have hsplit : m.divisors = (A ∪ B) ∪ C := by
    ext d
    simp only [A, B, C, mem_union, mem_filter]
    constructor
    · intro hd
      rcases lt_trichotomy (d * d) m with h1 | h1 | h1
      · exact Or.inl (Or.inl ⟨hd, h1⟩)
      · exact Or.inr ⟨hd, h1⟩
      · exact Or.inl (Or.inr ⟨hd, h1⟩)
    · rintro ((⟨hd, _⟩ | ⟨hd, _⟩) | ⟨hd, _⟩) <;> exact hd
  have hAB : Disjoint A B := by
    rw [Finset.disjoint_left]; intro d hA hB
    simp only [A, B, mem_filter] at hA hB; omega
  have hABC : Disjoint (A ∪ B) C := by
    rw [Finset.disjoint_left]; intro d hAB' hC
    simp only [A, B, C, mem_union, mem_filter] at hAB' hC; omega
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
  rw [hsplit, card_union_of_disjoint hABC, card_union_of_disjoint hAB, hcard]
  ring

/-- A non-square has an even number of divisors (true for every `m`; `0` is a square). -/
theorem even_card_divisors_of_not_isSquare {m : ℕ} (hsq : ¬ IsSquare m) :
    Even m.divisors.card := by
  have hm : 0 < m := Nat.pos_of_ne_zero (fun h0 => hsq (h0 ▸ ⟨0, rfl⟩))
  have hC : (m.divisors.filter (fun d => d * d = m)) = ∅ := by
    ext d; simp only [mem_filter, Finset.notMem_empty, iff_false, not_and]
    intro _ hd; exact hsq ⟨d, hd.symm⟩
  rw [card_divisors_eq m hm, hC, Finset.card_empty, add_zero]
  exact even_two_mul _

/-- A positive square has an odd number of divisors. -/
theorem odd_card_divisors_sq {s : ℕ} (hs : 0 < s) : Odd (s ^ 2).divisors.card := by
  have hm : 0 < s ^ 2 := by positivity
  have hC : ((s ^ 2).divisors.filter (fun d => d * d = s ^ 2)) = {s} := by
    ext d
    simp only [mem_filter, Nat.mem_divisors, Finset.mem_singleton]
    constructor
    · rintro ⟨-, hd⟩
      have : d * d = s * s := by rw [hd, sq]
      exact Nat.mul_self_inj.1 this
    · rintro rfl
      exact ⟨⟨dvd_pow_self _ two_ne_zero, hm.ne'⟩, (sq _).symm⟩
  rw [card_divisors_eq _ hm, hC, Finset.card_singleton]
  exact odd_two_mul_add_one _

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
  have hsq' : ¬ IsSquare m := by simpa [Nat.mul_div_cancel_left m (by norm_num : 0 < 2)] using hsq
  obtain ⟨t, ht⟩ := even_card_divisors_of_not_isSquare hsq'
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

/-- `h` preserves parity away from squares. -/
theorem h_mod_two {n : ℕ} (hsq : ¬ IsSquare n) : h n % 2 = n % 2 := by
  obtain ⟨t, ht⟩ := even_card_divisors_of_not_isSquare hsq
  unfold h; rw [ht]; omega

/-- The exit point `2 s²` (`s` odd) really leaves the highway: `h (2 s²) ≡ 0 (mod 4)`. -/
theorem h_two_mul_sq_mod_four {s : ℕ} (hs : Odd s) : h (2 * s ^ 2) % 4 = 0 := by
  have hs2 : Odd (s ^ 2) := hs.pow
  rw [h_two_mul hs2]
  obtain ⟨t, ht⟩ := odd_card_divisors_sq hs.pos
  obtain ⟨k, hk⟩ := hs2
  unfold h; rw [ht, hk]; omega

/-- The first step out of `2 s²` jumps by at least `6` when `s > 1`, so the negative Pell
values `k² = 2 s² + 2` are never hit from `2 s²`. -/
theorem h_two_mul_sq_ge {s : ℕ} (hs : Odd s) (h1 : 1 < s) : 2 * s ^ 2 + 6 ≤ h (2 * s ^ 2) := by
  have hs2 : Odd (s ^ 2) := hs.pow
  rw [h_two_mul hs2]
  have hsub : ({1, s, s ^ 2} : Finset ℕ) ⊆ (s ^ 2).divisors := by
    intro d hd
    simp only [Finset.mem_insert, Finset.mem_singleton] at hd
    rw [Nat.mem_divisors]
    refine ⟨?_, by positivity⟩
    rcases hd with rfl | rfl | rfl
    · exact one_dvd _
    · exact dvd_pow_self _ two_ne_zero
    · exact dvd_rfl
  have h3 : ({1, s, s ^ 2} : Finset ℕ).card = 3 := by
    have hs1 : s ≠ 1 := by omega
    have hss : s ≠ s ^ 2 := by nlinarith
    have h1s : (1 : ℕ) ≠ s ^ 2 := by nlinarith
    rw [Finset.card_insert_of_notMem (by simp [hs1.symm, h1s]),
      Finset.card_pair hss]
  have := Finset.card_le_card hsub
  unfold h; omega

/-- `highway_exit` with explicit indices `i ≤ j`. -/
theorem highway_exit_between (a i j : ℕ) (hij : i ≤ j)
    (hi : (h^[i] a) % 4 = 2) (hj : IsSquare (h^[j] a)) :
    ∃ l, i ≤ l ∧ l < j ∧ ∃ s, Odd s ∧ h^[l] a = 2 * s ^ 2 := by
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hij
  exact highway_exit a d i hi hj

/-! ## Exact return criterion to the highway (from `n ≡ 0 (mod 4)`) -/

theorem card_divisors_two_pow (a : ℕ) : (2 ^ a).divisors.card = a + 1 := by
  rw [Nat.divisors_prime_pow Nat.prime_two, Finset.card_map, Finset.card_range]

/-- `τ(2^a u) = (a+1) τ(u)` for odd `u`. -/
theorem card_divisors_two_pow_mul {a u : ℕ} (hu : Odd u) :
    (2 ^ a * u).divisors.card = (a + 1) * u.divisors.card := by
  have hcop : Nat.Coprime (2 ^ a) u := Nat.Coprime.pow_left a ((Nat.coprime_two_left).2 hu)
  rw [Nat.Coprime.card_divisors_mul hcop, card_divisors_two_pow]

/-- **Return criterion.** For `n = 2^a u` with `a ≥ 2` and `u` odd,
`h n ≡ 2 (mod 4)` iff `(a+1) τ(u) ≡ 2 (mod 4)`. -/
theorem highway_return_iff {a u : ℕ} (ha : 2 ≤ a) (hu : Odd u) :
    h (2 ^ a * u) % 4 = 2 ↔ ((a + 1) * u.divisors.card) % 4 = 2 := by
  have h4 : 4 ∣ 2 ^ a * u := by
    have : (4 : ℕ) = 2 ^ 2 := by norm_num
    rw [this]; exact Dvd.dvd.mul_right (Nat.pow_dvd_pow 2 ha) u
  unfold h
  rw [card_divisors_two_pow_mul hu]
  omega

/-- `a ≡ 3 (mod 4)`: return to the highway is impossible. -/
theorem highway_return_a3 {a u : ℕ} (ha : a % 4 = 3) (hu : Odd u) :
    h (2 ^ a * u) % 4 ≠ 2 := by
  rw [Ne, highway_return_iff (by omega) hu]
  obtain ⟨q, hq⟩ : 4 ∣ a + 1 := by omega
  rw [hq, Nat.mul_assoc]; omega

/-- `a ≡ 1 (mod 4)`, `a ≥ 5`: return happens iff the odd part `u` is a square. -/
theorem highway_return_a1 {a u : ℕ} (ha : a % 4 = 1) (ha5 : 5 ≤ a) (hu : Odd u) :
    h (2 ^ a * u) % 4 = 2 ↔ IsSquare u := by
  rw [highway_return_iff (by omega) hu]
  obtain ⟨q, hq⟩ : ∃ q, a + 1 = 2 * (2 * q + 1) := ⟨a / 4, by omega⟩
  rw [hq]
  constructor
  · intro hmod
    by_contra hsq
    obtain ⟨t, ht⟩ := even_card_divisors_of_not_isSquare hsq
    rw [ht] at hmod
    have : 2 * (2 * q + 1) * (t + t) = 4 * ((2 * q + 1) * t) := by ring
    omega
  · rintro ⟨s, rfl⟩
    have hs : 0 < s := by
      rcases Nat.eq_zero_or_pos s with h0 | h0
      · subst h0; simp at hu
      · exact h0
    obtain ⟨t, ht⟩ := odd_card_divisors_sq hs
    rw [show s * s = s ^ 2 by ring, ht]
    have : 2 * (2 * q + 1) * (2 * t + 1) = 4 * (q * (2 * t + 1) + t) + 2 := by ring
    omega

/-- `a` even, `a ≥ 2`: return happens iff `τ(u) ≡ 2 (mod 4)`. -/
theorem highway_return_even {a u : ℕ} (ha : Even a) (ha2 : 2 ≤ a) (hu : Odd u) :
    h (2 ^ a * u) % 4 = 2 ↔ u.divisors.card % 4 = 2 := by
  rw [highway_return_iff ha2 hu]
  obtain ⟨b, rfl⟩ := ha
  have : (b + b + 1) * u.divisors.card = 4 * (b / 2 * u.divisors.card) +
      (if b % 2 = 0 then 1 else 3) * u.divisors.card := by
    split_ifs with hb
    · have : b + b + 1 = 4 * (b / 2) + 1 := by omega
      rw [this]; ring
    · have : b + b + 1 = 4 * (b / 2) + 3 := by omega
      rw [this]; ring
  rw [this]
  split_ifs with hb <;> omega

end Erdos414
