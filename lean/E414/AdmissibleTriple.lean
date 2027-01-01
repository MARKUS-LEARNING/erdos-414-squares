import E414.Isolated

namespace Erdos414.Isolated

/-- The sole external sieve statement, specialized to the affine
reparametrizations needed here. The local condition is explicit. -/
def TripleSieve : Prop :=
  ∀ A M : ℕ, 0 < M →
    (∀ p : ℕ, p.Prime → ∃ t : ℕ,
      ¬ p ∣ (2310*(A+M*t)+61)*(154*(A+M*t)+3)*(30*(A+M*t)+1)) →
    ∀ N : ℕ, ∃ t : ℕ, N ≤ t ∧
      ((IsE2 100 (2310*(A+M*t)+61) ∧ IsE2 100 (154*(A+M*t)+3)) ∨
       (IsE2 100 (2310*(A+M*t)+61) ∧ IsE2 100 (30*(A+M*t)+1)) ∨
       (IsE2 100 (154*(A+M*t)+3) ∧ IsE2 100 (30*(A+M*t)+1)))

private theorem transfer {p a b : ℕ} (eq : a ≡ b [MOD p]) (ha : p ∣ a) : p ∣ b := by
  apply Nat.dvd_of_mod_eq_zero
  exact Eq.trans (show b%p = a%p from eq.symm) (Nat.mod_eq_zero_of_dvd ha)

private theorem residue {p M : ℕ} (pos : 0 < p) (co : p.Coprime M) (A u : ℕ) :
    ∃ t : ℕ, A+M*t ≡ u [MOD p] := by
  obtain ⟨y,hy,zero⟩ := Nat.chineseRemainder co ((p-1)*A+u) 0
  have div : M ∣ y := transfer zero.symm (dvd_zero _)
  obtain ⟨t,ht⟩ := div
  · refine ⟨t,?_⟩
    rw [← ht]
    have e : A+(p-1)*A = p*A := by
      conv => rhs; lhs; rw [← Nat.sub_add_cancel pos]
      ring
    have mult : p*A ≡ 0 [MOD p] := by
      change (p*A)%p = 0%p
      simp
    exact (hy.add_left A).trans (by rw [← add_assoc,e]; simpa using mult.add_right u)

theorem admissible {M R A : ℕ} (hguard : Protected M R) (base : 2310*A ≡ R [MOD M])
    (p : ℕ) (hp : p.Prime) : ∃ t : ℕ,
      ¬ p ∣ (2310*(A+M*t)+61)*(154*(A+M*t)+3)*(30*(A+M*t)+1) := by
  by_cases div : p ∣ M
  · have avoid := (hguard p hp div).2
    have eq := Nat.ModEq.of_dvd div base
    refine ⟨0,?_⟩
    simp only [mul_zero,add_zero]
    intro bad
    rcases hp.dvd_mul.mp bad with h|h
    · rcases hp.dvd_mul.mp h with h|h
      · exact avoid 61 (by unfold Shift; omega) (transfer (eq.add_right 61) h)
      · apply avoid 45 (by unfold Shift; omega)
        apply transfer (eq.add_right 45)
        rw [show 2310*A+45 = 15*(154*A+3) by ring]
        exact dvd_mul_of_dvd_right h _
    · apply avoid 77 (by unfold Shift; omega)
      apply transfer (eq.add_right 77)
      rw [show 2310*A+77 = 77*(30*A+1) by ring]
      exact dvd_mul_of_dvd_right h _
  · have co := (Nat.Prime.coprime_iff_not_dvd hp).mpr div
    by_contra! hall
    have every : ∀ u : ℕ, p ∣ (2310*u+61)*(154*u+3)*(30*u+1) := by
      intro u
      obtain ⟨t,e⟩ := residue hp.pos co A u
      exact transfer ((((e.mul_left 2310).add_right 61).mul
        ((e.mul_left 154).add_right 3)).mul ((e.mul_left 30).add_right 1)) (hall t)
    have g := Nat.dvd_gcd (every 0) (every 1)
    exact hp.not_dvd_one g

theorem progression_input (sieve : TripleSieve) : ProgressionInput := by
  intro M R pos hguard N
  have co : Nat.Coprime 2310 M := by
    change Nat.gcd 2310 M = 1
    by_contra ne
    let p := (Nat.gcd 2310 M).minFac
    have hp : p.Prime := Nat.minFac_prime ne
    have hd : p ∣ Nat.gcd 2310 M := Nat.minFac_dvd _
    have large := (hguard p hp (hd.trans (Nat.gcd_dvd_right _ _))).1
    have small := Nat.le_of_dvd (by decide : 0 < 2310) (hd.trans (Nat.gcd_dvd_left _ _))
    omega
  obtain ⟨y,zero,eq⟩ := Nat.chineseRemainder co 0 R
  obtain ⟨A,ha⟩ := transfer zero.symm (dvd_zero _)
  rw [ha] at eq
  obtain ⟨t,ht,pair⟩ := sieve A M pos (admissible hguard eq) N
  have big : t ≤ M*t := Nat.le_mul_of_pos_left t pos
  refine ⟨A+M*t,by omega,?_,pair⟩
  have e : A+M*t ≡ A [MOD M] := by
    change (A+M*t)%M = A%M
    simp
  exact (e.mul_left 2310).trans eq

theorem two_steps {K b j x : ℕ} (w : Witness K b j) (hit : h (h x) = b^2) :
    K < x.divisors.card ∨ K < (h x).divisors.card := by
  by_cases last : h x = b^2-j
  · have far := long_entry w last
    unfold h at last
    left
    omega
  obtain ⟨_,_,size,_,overshoot⟩ := w
  have pos : 0 < h x := by
    by_contra! bad
    rw [show h x = 0 by omega,show h 0 = 0 by simp [h]] at hit
    omega
  have lt := lt_h pos
  right
  by_contra! short
  have e : h x + (h x).divisors.card = b^2 := hit
  have bad := overshoot (b^2-h x) (by omega) (by omega) (by omega)
  rw [show b^2-(b^2-h x) = h x by omega,hit] at bad
  omega

private theorem shrink {K L b j : ℕ} (le : K ≤ L) (w : Witness L b j) :
    Witness K b j := by
  obtain ⟨odd,pair,size,direct,overshoot⟩ := w
  exact ⟨odd,pair,by omega,direct,fun d pos bound ne => overshoot d pos (by omega) ne⟩

/-- The same offset works for arbitrarily large windows and roots. -/
theorem fixed_offset (sieve : TripleSieve) :
    ∃ j : ℕ, (j = 64 ∨ j = 256) ∧ ∀ K N : ℕ, ∃ b : ℕ, N < b ∧ Witness K b j := by
  by_cases left : ∀ K N : ℕ, ∃ b : ℕ, N < b ∧ Witness K b 64
  · exact ⟨64,Or.inl rfl,left⟩
  push Not at left
  obtain ⟨L,B,hfail⟩ := left
  refine ⟨256,Or.inr rfl,?_⟩
  intro K N
  obtain ⟨b,j,big,w⟩ := unbounded (progression_input sieve) (K+L) (N+B)
  rcases w.2.1 with rfl|rfl
  · exact (hfail b (by omega) (shrink (by omega) w)).elim
  exact ⟨b,by omega,shrink (by omega) w⟩

end Erdos414.Isolated
