import Mathlib

/-!
# Exit sets of Li (arXiv 2606.17926) grow: the 2-adic distinctness lemma

Li's exit set at level `k` is `E_k = { τ(k² − j) − j : 1 ≤ j ≤ 2k − 2, τ(k² − j) ≥ j }`.
If `2^V` divides `τ(k² − j)` for every `j` in a set `S` of deficits below `2^V`, then the overshoots
are pairwise distinct, so `|E_k| ≥ |S|`.  And `2^V ∣ τ(n)` whenever `n` has `V` primes to exponent 1.
-/

namespace Erdos414

open Finset

/-- Li's exit set at level `k`. -/
def exitSet (k : ℕ) : Finset ℕ :=
  ((Icc 1 (2 * k - 2)).filter (fun j => j ≤ (k ^ 2 - j).divisors.card)).image
    (fun j => (k ^ 2 - j).divisors.card - j)

/-- **2-adic distinctness (Formalized).** If every deficit `j ∈ S` lies in `[1, 2k-2]`, satisfies
`j < 2^V`, `k² - j ≠ 0`, and `2^V ∣ τ(k² - j)`, then `|S| ≤ |E_k|`. -/
theorem card_le_exitSet (k V : ℕ) (S : Finset ℕ)
    (hS : ∀ j ∈ S, 1 ≤ j ∧ j ≤ 2 * k - 2 ∧ j < 2 ^ V ∧ k ^ 2 - j ≠ 0 ∧
      2 ^ V ∣ (k ^ 2 - j).divisors.card) :
    S.card ≤ (exitSet k).card := by
  have hact : ∀ j ∈ S, j < (k ^ 2 - j).divisors.card := by
    intro j hj
    obtain ⟨-, -, hjV, hne, hdvd⟩ := hS j hj
    have hpos : 0 < (k ^ 2 - j).divisors.card :=
      Finset.card_pos.2 ⟨1, Nat.one_mem_divisors.2 hne⟩
    exact lt_of_lt_of_le hjV (Nat.le_of_dvd hpos hdvd)
  unfold exitSet
  rw [← card_image_of_injOn (s := S) (f := fun j => (k ^ 2 - j).divisors.card - j) ?_]
  · apply card_le_card
    intro r hr
    rw [mem_image] at hr ⊢
    obtain ⟨j, hj, rfl⟩ := hr
    refine ⟨j, ?_, rfl⟩
    obtain ⟨h1, h2, -⟩ := hS j hj
    rw [mem_filter, mem_Icc]
    exact ⟨⟨h1, h2⟩, (hact j hj).le⟩
  · intro j hj j' hj' heq
    simp only at heq
    obtain ⟨-, -, hjV, -, hd⟩ := hS j hj
    obtain ⟨-, -, hjV', -, hd'⟩ := hS j' hj'
    have ha := hact j hj
    have ha' := hact j' hj'
    obtain ⟨a, ha2⟩ := hd
    obtain ⟨b, hb2⟩ := hd'
    -- τ_j - j = τ_j' - j' with τ = 2^V a, 2^V b
    rw [ha2] at heq ha
    rw [hb2] at heq ha'
    have key : 2 ^ V * a + j' = 2 ^ V * b + j := by omega
    have hmod : j' % 2 ^ V = j % 2 ^ V := by
      have := congrArg (· % 2 ^ V) key
      simpa [Nat.add_mod, Nat.mul_mod_right] using this
    rw [Nat.mod_eq_of_lt hjV, Nat.mod_eq_of_lt hjV'] at hmod
    exact hmod.symm

/-- **Squarefree-part divisibility (Formalized).** `2^#{p : v_p(n) = 1}` divides `τ(n)`. -/
theorem two_pow_dvd_card_divisors (n : ℕ) (hn : n ≠ 0) :
    2 ^ (n.primeFactors.filter (fun p => n.factorization p = 1)).card ∣ n.divisors.card := by
  rw [Nat.card_divisors hn]
  rw [← Finset.prod_filter_mul_prod_filter_not n.primeFactors (fun p => n.factorization p = 1)]
  apply Dvd.dvd.mul_right
  rw [Finset.prod_congr rfl (g := fun _ => 2)]
  · simp
  · intro p hp
    rw [mem_filter] at hp
    rw [hp.2]

end Erdos414
