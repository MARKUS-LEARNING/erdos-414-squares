import Mathlib
import E414.LocalFactor

/-!
# Local root count in terms of `v_p(d)` (R3_elementary §3.2)

For an odd prime `p` and `d ≠ 0`, the congruence `x² ≡ d (mod p^ν)` has at most
`2 · p^(v_p(d)/2)` solutions modulo `p^ν`, for every `ν`.
-/

namespace Erdos414

open Finset

/-- If `p^ν ∣ x² - d` with `ν > v_p(d)`, `d ≠ 0`, then `2 · v_p(x) = v_p(d)`. -/
theorem two_val_eq_of_root {p : ℕ} [hp : Fact p.Prime] {ν : ℕ} {x d : ℤ} (hd : d ≠ 0)
    (hν : padicValInt p d < ν) (hx : (p : ℤ) ^ ν ∣ x ^ 2 - d) :
    2 * padicValInt p x = padicValInt p d := by
  have hx0 : x ≠ 0 := by
    rintro rfl
    have : (p : ℤ) ^ ν ∣ d := by simpa using (dvd_neg.mpr hx)
    rcases (padicValInt_dvd_iff ν d).1 this with h | h
    · exact hd h
    · omega
  have hsq : padicValInt p (x ^ 2) = 2 * padicValInt p x := by
    rw [sq, padicValInt.mul hx0 hx0]; ring
  set a := padicValInt p x
  set v := padicValInt p d
  rcases lt_trichotomy (2 * a) v with h | h | h
  · -- p^(2a+1) ∣ d and ∣ x² - d, so ∣ x²: contradiction
    exfalso
    have h1 : (p : ℤ) ^ (2 * a + 1) ∣ d :=
      (padicValInt_dvd_iff _ d).2 (Or.inr (by omega))
    have h2 : (p : ℤ) ^ (2 * a + 1) ∣ x ^ 2 - d :=
      (pow_dvd_pow (p : ℤ) (by omega : 2 * a + 1 ≤ ν)).trans hx
    have h3 : (p : ℤ) ^ (2 * a + 1) ∣ x ^ 2 := by
      have := dvd_add h2 h1; simpa using this
    rcases (padicValInt_dvd_iff _ _).1 h3 with h4 | h4
    · exact hx0 (pow_eq_zero_iff (by norm_num) |>.1 h4)
    · omega
  · exact h
  · exfalso
    have h1 : (p : ℤ) ^ (v + 1) ∣ x ^ 2 :=
      (padicValInt_dvd_iff _ _).2 (Or.inr (by omega))
    have h2 : (p : ℤ) ^ (v + 1) ∣ x ^ 2 - d :=
      (pow_dvd_pow (p : ℤ) (by omega : v + 1 ≤ ν)).trans hx
    have h3 : (p : ℤ) ^ (v + 1) ∣ d := by
      have := dvd_sub h1 h2; simpa using this
    rcases (padicValInt_dvd_iff _ _).1 h3 with h4 | h4
    · exact hd h4
    · omega

/-- **R3_elementary §3.2.** For an odd prime `p` and `d ≠ 0`:
`#{x < p^ν : p^ν ∣ x² - d} ≤ 2 · p^(v_p(d)/2)`. -/
theorem sqrt_count_le_val (p : ℕ) [hp : Fact p.Prime] (hp2 : p ≠ 2) (ν : ℕ) {d : ℤ}
    (hd : d ≠ 0) :
    ((Finset.range (p ^ ν)).filter
      (fun x : ℕ => (p : ℤ) ^ ν ∣ (x : ℤ) ^ 2 - d)).card ≤ 2 * p ^ (padicValInt p d / 2) := by
  have hp1 : 1 ≤ p := hp.out.one_lt.le
  by_cases hν : ν ≤ padicValInt p d
  · calc _ ≤ 2 * p ^ (ν / 2) := sqrt_count_le p ν d
      _ ≤ 2 * p ^ (padicValInt p d / 2) := by
          gcongr
  · push Not at hν
    set S := (Finset.range (p ^ ν)).filter (fun x : ℕ => (p : ℤ) ^ ν ∣ (x : ℤ) ^ 2 - d)
    rcases S.eq_empty_or_nonempty with hS | ⟨x0, hx0⟩
    · rw [hS]; simp
    · rw [Finset.mem_filter] at hx0
      have hroot := hx0.2
      have h2v := two_val_eq_of_root hd hν hroot
      have hx0ne : x0 ≠ 0 := by
        rintro rfl
        have : (p : ℤ) ^ ν ∣ d := by simpa using (dvd_neg.mpr hroot)
        rcases (padicValInt_dvd_iff ν d).1 this with h | h
        · exact hd h
        · omega
      have hx0z : (x0 : ℤ) ≠ 0 := by exact_mod_cast hx0ne
      have hp2' : ¬ (p : ℤ) ∣ 2 := by
        intro h
        have : p ∣ 2 := by exact_mod_cast h
        have := (Nat.prime_dvd_prime_iff_eq hp.out Nat.prime_two).1 this
        exact hp2 this
      have hval2 : padicValInt p (2 * (x0 : ℤ)) = padicValInt p (x0 : ℤ) := by
        rw [padicValInt.mul (by norm_num) hx0z, padicValInt.eq_zero_of_not_dvd hp2', zero_add]
      have hle : padicValInt p (2 * (x0 : ℤ)) ≤ ν := by omega
      calc _ ≤ 2 * p ^ (padicValInt p (2 * (x0 : ℤ))) :=
            sqrt_count_le_of_root p ν d hroot hx0ne hle
        _ = 2 * p ^ (padicValInt p d / 2) := by rw [hval2]; congr 2; omega

end Erdos414
