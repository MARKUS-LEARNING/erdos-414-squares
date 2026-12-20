/-
  Exceptional.lean — elementary lemmas behind Regime 2, the decoupling step,
  and the B2q treatment of exceptional square offsets.
-/
import Mathlib
import E414.Kill

namespace Erdos414

/-- Exact valuation kills: if `q^e ∣ N`, `q^(e+1) ∤ N` and `e + 1 ∤ d`, then `τ(N) ≠ d`.
(For `N = 0` this holds as soon as `d ≠ 0`, which `e + 1 ∤ d` forces.) -/
theorem kill_of_exact {q e N d : ℕ} (hq : q.Prime) (h1 : q ^ e ∣ N) (h2 : ¬ q ^ (e + 1) ∣ N)
    (hed : ¬ (e + 1) ∣ d) : N.divisors.card ≠ d := by
  have hN0 : N ≠ 0 := by rintro rfl; exact h2 (dvd_zero _)
  have hfac : N.factorization q = e := by
    have a := (hq.pow_dvd_iff_le_factorization hN0).mp h1
    have b : ¬ e + 1 ≤ N.factorization q :=
      fun h => h2 ((hq.pow_dvd_iff_le_factorization hN0).mpr h)
    omega
  exact card_divisors_ne_of_valuation hN0 (by rw [hfac]) hed

/-- **Exceptional square offsets are killed** (B2q §2).  Suppose the CRT prime `q`
was installed for the square offset `u^2` at position `a`, i.e.
`a^2 ≡ u^2 + q^e (mod q^(e+1))` with `a ≡ u (mod q)`, `q ∤ 2u`.  Then at the
shifted position `t = a + k`, the shifted square offset `d = (u+k)^2` is also
killed, provided `q ∤ 2(u+k)` and `e + 1 ∤ d`. -/
theorem kill_shifted_square {q e : ℕ} (hq : q.Prime) {a u k : ℤ}
    (hval : (q : ℤ) ^ (e + 1) ∣ a ^ 2 - (u ^ 2 + (q : ℤ) ^ e))
    (hau : a ≡ u [ZMOD q]) (h2u : ¬ (q : ℤ) ∣ 2 * u) (h2uk : ¬ (q : ℤ) ∣ 2 * (u + k))
    {t d : ℕ} (ht : (t : ℤ) = a + k) (hd : (d : ℤ) = (u + k) ^ 2) (hed : ¬ (e + 1) ∣ d) :
    (t ^ 2 - d).divisors.card ≠ d := by
  have hqp : Prime (q : ℤ) := Nat.prime_iff_prime_int.mp hq
  have hd0 : d ≠ 0 := by rintro rfl; exact hed (dvd_zero _)
  by_cases hlt : d < t ^ 2
  swap
  · rw [Nat.sub_eq_zero_of_le (by omega)]; simp; omega
  -- coprimality of the two cofactors with q
  have hc1 : IsCoprime ((q : ℤ)) (a + u) := by
    apply (Irreducible.coprime_iff_not_dvd hqp.irreducible).mpr
    intro h; apply h2u
    have : (q : ℤ) ∣ (a + u) - (a - u) := dvd_sub h ((Int.ModEq.dvd hau.symm))
    have e' : (a + u) - (a - u) = 2 * u := by ring
    rwa [e'] at this
  have hc2 : IsCoprime ((q : ℤ)) (a + u + 2 * k) := by
    apply (Irreducible.coprime_iff_not_dvd hqp.irreducible).mpr
    intro h; apply h2uk
    have : (q : ℤ) ∣ (a + u + 2 * k) - (a - u) := dvd_sub h ((Int.ModEq.dvd hau.symm))
    have e' : (a + u + 2 * k) - (a - u) = 2 * (u + k) := by ring
    rwa [e'] at this
  have hsq : (q : ℤ) ^ e ∣ (a - u) * (a + u) := by
    have h0 : (q : ℤ) ^ e ∣ (q : ℤ) ^ (e + 1) := pow_dvd_pow _ (by omega)
    have := dvd_add (h0.trans hval) (dvd_refl ((q : ℤ) ^ e))
    have e' : a ^ 2 - (u ^ 2 + (q : ℤ) ^ e) + (q : ℤ) ^ e = (a - u) * (a + u) := by ring
    rwa [e'] at this
  have hA : (q : ℤ) ^ e ∣ a - u := (IsCoprime.pow_left hc1).dvd_of_dvd_mul_right hsq
  have hnA : ¬ (q : ℤ) ^ (e + 1) ∣ a - u := by
    intro h
    have h3 : (q : ℤ) ^ (e + 1) ∣ (a - u) * (a + u) := Dvd.dvd.mul_right h _
    have h4 : (q : ℤ) ^ (e + 1) ∣ (q : ℤ) ^ e := by
      have := dvd_sub h3 hval
      have e' : (a - u) * (a + u) - (a ^ 2 - (u ^ 2 + (q : ℤ) ^ e)) = (q : ℤ) ^ e := by ring
      rwa [e'] at this
    have : q ^ (e + 1) ∣ q ^ e := by exact_mod_cast h4
    have := (Nat.pow_dvd_pow_iff_le_right hq.one_lt).mp this
    omega
  have hNz : ((t ^ 2 - d : ℕ) : ℤ) = (a - u) * (a + u + 2 * k) := by
    rw [Nat.cast_sub hlt.le]; push_cast; rw [ht, hd]; ring
  apply kill_of_exact hq _ _ hed
  · have : (q : ℤ) ^ e ∣ ((t ^ 2 - d : ℕ) : ℤ) := by rw [hNz]; exact Dvd.dvd.mul_right hA _
    exact_mod_cast this
  · intro h
    have h' : (q : ℤ) ^ (e + 1) ∣ (a - u) * (a + u + 2 * k) := by
      rw [← hNz]; exact_mod_cast h
    exact hnA ((IsCoprime.pow_left hc2).dvd_of_dvd_mul_right h')

/-- **Decoupling** (Regime 3, B2q §2).  If one prime `q` divides both
`a^2 - d'` and `(a+k)^2 - d` with `k ≠ 0`, and the two quantities
`4k^2 d'` and `(d - d' - k^2)^2` are both below `q`, then `d'` is a square `u^2`
and `d = (u+k)^2`.  So the only coincidences are the exceptional square pairs. -/
theorem decouple {q : ℕ} {a k d d' : ℤ} (h1 : (q : ℤ) ∣ a ^ 2 - d')
    (h2 : (q : ℤ) ∣ (a + k) ^ 2 - d) (hk : k ≠ 0) (hd' : 0 ≤ d')
    (hb1 : 4 * k ^ 2 * d' < q) (hb2 : (d - d' - k ^ 2) ^ 2 < q) :
    ∃ u : ℤ, d' = u ^ 2 ∧ d = (u + k) ^ 2 := by
  set c := d - d' - k ^ 2 with hc
  have hlin : (q : ℤ) ∣ c - 2 * a * k := by
    have := dvd_sub h1 h2
    have e' : a ^ 2 - d' - ((a + k) ^ 2 - d) = c - 2 * a * k := by rw [hc]; ring
    rwa [e'] at this
  have hq0 : (q : ℤ) ∣ c ^ 2 - 4 * k ^ 2 * d' := by
    have t1 : (q : ℤ) ∣ (c - 2 * a * k) * (c + 2 * a * k) := Dvd.dvd.mul_right hlin _
    have t2 : (q : ℤ) ∣ 4 * k ^ 2 * (a ^ 2 - d') := Dvd.dvd.mul_left h1 _
    have := dvd_add t1 t2
    have e' : (c - 2 * a * k) * (c + 2 * a * k) + 4 * k ^ 2 * (a ^ 2 - d')
        = c ^ 2 - 4 * k ^ 2 * d' := by ring
    rwa [e'] at this
  have hnn1 : 0 ≤ 4 * k ^ 2 * d' := by positivity
  have hnn2 : 0 ≤ c ^ 2 := sq_nonneg c
  have heq : c ^ 2 = 4 * k ^ 2 * d' := by
    have := Int.eq_zero_of_abs_lt_dvd hq0 (by rw [abs_lt]; constructor <;> linarith)
    linarith
  have h2k : (2 * k) ^ 2 ∣ c ^ 2 := ⟨d', by rw [heq]; ring⟩
  obtain ⟨u, hu⟩ := (Int.pow_dvd_pow_iff two_ne_zero).mp h2k
  have hk2 : (k : ℤ) ^ 2 ≠ 0 := pow_ne_zero 2 hk
  have hdu : d' = u ^ 2 := by
    have : 4 * k ^ 2 * d' = 4 * k ^ 2 * u ^ 2 := by rw [← heq, hu]; ring
    have h4 : (4 * k ^ 2 : ℤ) ≠ 0 := by positivity
    exact mul_left_cancel₀ h4 this
  refine ⟨u, hdu, ?_⟩
  have : d = c + d' + k ^ 2 := by rw [hc]; ring
  rw [this, hu, hdu]; ring

/-- **Coincidence classification** (content step of Regime 3, B2 §6(a)).  Let the CRT
prime `q` belong to the pair `(i', d')`, so `q ∣ a^2 - d'` with `a = J₀ + i'`, and suppose
`q` also divides `(a + k)^2 - d` (the pair `(i' + k, d)`; `k` may be negative or zero).
If `4k^2 d' < q` and `(d - d' - k^2)^2 < q` (inequality I2), then either it is the same
pair (`k = 0`, `d = d'`) or it is an exceptional square pair `d' = u^2`, `d = (u+k)^2`. -/
theorem coincidence_classification {q : ℕ} {a k d d' : ℤ} (h1 : (q : ℤ) ∣ a ^ 2 - d')
    (h2 : (q : ℤ) ∣ (a + k) ^ 2 - d) (hd' : 0 ≤ d')
    (hb1 : 4 * k ^ 2 * d' < q) (hb2 : (d - d' - k ^ 2) ^ 2 < q) :
    (k = 0 ∧ d = d') ∨ (k ≠ 0 ∧ ∃ u : ℤ, d' = u ^ 2 ∧ d = (u + k) ^ 2) := by
  by_cases hk : k = 0
  · left; refine ⟨hk, ?_⟩
    subst hk
    have h3 : (q : ℤ) ∣ d - d' := by
      have := dvd_sub h1 h2; simp only [add_zero] at this
      have e' : a ^ 2 - d' - (a ^ 2 - d) = d - d' := by ring
      rwa [e'] at this
    have hq1 : (1 : ℤ) ≤ q := by
      have : (0 : ℤ) ≤ (d - d' - 0 ^ 2) ^ 2 := sq_nonneg _
      omega
    have habs : |d - d'| < q := by
      rw [abs_lt]
      have hsq : (d - d') ^ 2 < q := by simpa using hb2
      constructor <;> nlinarith [sq_nonneg (d - d' - 1), sq_nonneg (d - d' + 1)]
    have := Int.eq_zero_of_abs_lt_dvd h3 habs
    linarith
  · right; exact ⟨hk, decouple h1 h2 hk hd' hb1 hb2⟩

/-- **Regime 2 (rough offsets).**  If a prime `p` divides `τ(n)` then some prime `r`
satisfies `r^(p-1) ∣ n`.  So a feeder with offset `d = τ(n)` having a large prime
factor `p` is divisible by a high prime power. -/
theorem prime_pow_dvd_of_dvd_card_divisors {n p : ℕ} (hn : n ≠ 0) (hp : p.Prime)
    (hdvd : p ∣ n.divisors.card) : ∃ r, r.Prime ∧ r ^ (p - 1) ∣ n := by
  rw [Nat.card_divisors hn] at hdvd
  obtain ⟨r, hr, hpr⟩ := hp.prime.exists_mem_finset_dvd hdvd
  have hrp : r.Prime := Nat.prime_of_mem_primeFactors hr
  refine ⟨r, hrp, (hrp.pow_dvd_iff_le_factorization hn).mpr ?_⟩
  have := Nat.le_of_dvd (Nat.succ_pos _) hpr
  omega

end Erdos414
