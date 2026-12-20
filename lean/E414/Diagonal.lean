/-
  Diagonal.lean — "diagonal kills" for square offsets.

  At position t = J + i the square offset d = u^2 with u = i + s factors as
  t^2 - u^2 = (t - u)(t + u) = (J - s)(J + 2i + s).  The first factor does not depend
  on i, so one congruence on J (a prime power exactly dividing J - s) controls the
  q-adic valuation of every (J+i)^2 - (i+s)^2 in the block at once.  Using several
  primes with small exponents ℓ - 1 and ∏ ℓ > |i + s|, every such pair is killed.
-/
import Mathlib
import E414.Exceptional

namespace Erdos414

/-- **Diagonal kill.**  If `q^e ∥ t - u`, `q ∤ 2u` and `e + 1 ∤ d` where `d = u^2`, then
`τ(t^2 - d) ≠ d`. -/
theorem kill_diagonal {q e : ℕ} (hq : q.Prime) {t d : ℕ} {u : ℤ} (hd : (d : ℤ) = u ^ 2)
    (h1 : (q : ℤ) ^ e ∣ (t : ℤ) - u) (h2 : ¬ (q : ℤ) ^ (e + 1) ∣ (t : ℤ) - u)
    (h2u : ¬ (q : ℤ) ∣ 2 * u) (hed : ¬ (e + 1) ∣ d) :
    (t ^ 2 - d).divisors.card ≠ d := by
  have hqp : Prime (q : ℤ) := Nat.prime_iff_prime_int.mp hq
  have hd0 : d ≠ 0 := by rintro rfl; exact hed (dvd_zero _)
  have he0 : e ≠ 0 := by rintro rfl; exact hed (one_dvd _)
  by_cases hlt : d < t ^ 2
  swap
  · rw [Nat.sub_eq_zero_of_le (by omega)]; simp; omega
  have hqA : (q : ℤ) ∣ (t : ℤ) - u := (dvd_pow_self _ he0).trans h1
  have hcB : IsCoprime ((q : ℤ)) ((t : ℤ) + u) := by
    apply (Irreducible.coprime_iff_not_dvd hqp.irreducible).mpr
    intro h; apply h2u
    have := dvd_sub h hqA
    have e' : (t : ℤ) + u - ((t : ℤ) - u) = 2 * u := by ring
    rwa [e'] at this
  have hNz : ((t ^ 2 - d : ℕ) : ℤ) = ((t : ℤ) - u) * ((t : ℤ) + u) := by
    rw [Nat.cast_sub hlt.le]; push_cast; rw [hd]; ring
  apply kill_of_exact hq _ _ hed
  · have : (q : ℤ) ^ e ∣ ((t ^ 2 - d : ℕ) : ℤ) := by rw [hNz]; exact Dvd.dvd.mul_right h1 _
    exact_mod_cast this
  · intro h
    have h' : (q : ℤ) ^ (e + 1) ∣ ((t : ℤ) - u) * ((t : ℤ) + u) := by
      rw [← hNz]; exact_mod_cast h
    exact h2 ((IsCoprime.pow_left hcB).dvd_of_dvd_mul_right h')

/-- **Some small prime misses `n`.**  If `L` is a finite set of primes whose product
exceeds `n > 0`, then some `ℓ ∈ L` does not divide `n`. -/
theorem exists_prime_not_dvd_of_prod_gt {L : Finset ℕ} (hL : ∀ ℓ ∈ L, ℓ.Prime) {n : ℕ}
    (hn : 0 < n) (hprod : n < ∏ ℓ ∈ L, ℓ) : ∃ ℓ ∈ L, ¬ ℓ ∣ n := by
  by_contra h
  push Not at h
  have hdvd : (∏ ℓ ∈ L, ℓ) ∣ n := by
    apply Finset.prod_primes_dvd n
    · intro ℓ hℓ; exact (hL ℓ hℓ).prime
    · exact h
  exact absurd (Nat.le_of_dvd hn hdvd) (by omega)

/-- **Diagonal block kill.**  Fix a diagonal `s` and a finite set `L` of primes.  Suppose
for each `ℓ ∈ L` a prime `q ℓ` satisfies `q^(ℓ-1) ∥ J - s` and `q ℓ ∤ 2(i+s)`.  If
`0 < |i + s| < ∏ L`, then the square offset `(i+s)^2` has no feeder at `(J+i)^2`. -/
theorem kill_diagonal_block {L : Finset ℕ} (hL : ∀ ℓ ∈ L, ℓ.Prime) (q : ℕ → ℕ)
    (hq : ∀ ℓ ∈ L, (q ℓ).Prime) {J i : ℕ} {s : ℤ}
    (h1 : ∀ ℓ ∈ L, (q ℓ : ℤ) ^ (ℓ - 1) ∣ (J : ℤ) - s)
    (h2 : ∀ ℓ ∈ L, ¬ (q ℓ : ℤ) ^ (ℓ - 1 + 1) ∣ (J : ℤ) - s)
    (h3 : ∀ ℓ ∈ L, ¬ (q ℓ : ℤ) ∣ 2 * ((i : ℤ) + s))
    (hpos : 0 < ((i : ℤ) + s).natAbs) (hlt : ((i : ℤ) + s).natAbs < ∏ ℓ ∈ L, ℓ) :
    ((J + i) ^ 2 - ((i : ℤ) + s).natAbs ^ 2).divisors.card ≠ ((i : ℤ) + s).natAbs ^ 2 := by
  obtain ⟨ℓ, hℓL, hℓn⟩ := exists_prime_not_dvd_of_prod_gt hL hpos hlt
  have hℓ := hL ℓ hℓL
  have hℓ1 : ℓ - 1 + 1 = ℓ := Nat.sub_add_cancel hℓ.one_le
  apply kill_diagonal (hq ℓ hℓL) (u := (i : ℤ) + s)
  · push_cast; exact sq_abs _
  · have : ((J + i : ℕ) : ℤ) - ((i : ℤ) + s) = (J : ℤ) - s := by push_cast; ring
    rw [this]; exact h1 ℓ hℓL
  · have : ((J + i : ℕ) : ℤ) - ((i : ℤ) + s) = (J : ℤ) - s := by push_cast; ring
    rw [this]; exact h2 ℓ hℓL
  · exact h3 ℓ hℓL
  · rw [hℓ1]
    intro h
    exact hℓn (hℓ.prime.dvd_of_dvd_pow h)

end Erdos414
