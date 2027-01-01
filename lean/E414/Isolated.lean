import E414.Avoidance
import E414.FedGGPY

namespace Erdos414
namespace Isolated

def Shift (t : ℕ) : Prop := t = 45 ∨ t = 61 ∨ t = 77

def Allowed (i d : ℕ) : Prop :=
  0 < d ∧ (((i = 53 ∨ i = 69) ∧ d ≠ 64) ∨ (i = 61 ∧ d ≠ 256))

def Safe (q i : ℕ) (r : ℤ) : Prop :=
  ∀ t : ℕ, Shift t → ¬ (q : ℤ) ∣ r - i + t

/-- Both signs can be obstructed only by the two endpoints of the
prescribed pair. In particular the extra shift at distance 24 causes
no obstruction at deficit 576. -/
theorem safe_sign {q i d : ℕ} {r : ℤ} (ok : Allowed i d)
    (large : d+2310 < q) (root : (q : ℤ) ∣ r^2-d) :
    Safe q i r ∨ Safe q i (-r) := by
  by_contra! bad
  unfold Safe at bad
  push Not at bad
  obtain ⟨⟨t,ht,plus⟩,u,hu,minus⟩ := bad
  have hd : (q : ℤ) ∣ ((i : ℤ)-t)^2-d := by
    have h := dvd_sub root (dvd_mul_of_dvd_left plus (r+i-t))
    convert h using 1 <;> ring
  have hs : (q : ℤ) ∣ (t : ℤ)+u-2*i := by
    convert dvd_add plus minus using 1 <;> ring
  unfold Allowed at ok
  unfold Shift at ht hu
  have sum := Int.eq_zero_of_abs_lt_dvd hs (by rw [abs_lt]; omega)
  have val : ((i : ℤ)-t)^2 = 64 ∧ d ≠ 64 ∨ ((i : ℤ)-t)^2 = 256 ∧ d ≠ 256 := by
    rcases ht with rfl|rfl|rfl <;> rcases ok.2 with ⟨h|h,hne⟩|⟨h,hne⟩ <;>
      subst i <;> norm_num <;> omega
  have := Int.eq_zero_of_abs_lt_dvd hd (by rw [abs_lt]; omega)
  omega

/-- The same progression protects the three linear forms while all
unprotected offsets receive large divisor counts. -/
def Protected (M J : ℕ) : Prop :=
  ∀ p : ℕ, p.Prime → p ∣ M → 2310 < p ∧
    ∀ t : ℕ, Shift t → ¬ p ∣ J+t

theorem progression (T : Finset (ℕ × ℕ)) (ok : ∀ z ∈ T, Allowed z.1 z.2)
    (K : ℕ) :
    ∃ M R : ℕ, 0 < M ∧ ∀ J : ℕ, J ≡ R [MOD M] → Protected M J ∧
      ∀ z ∈ T, z.2 < (J+z.1)^2 → K < ((J+z.1)^2-z.2).divisors.card := by
  classical
  induction T using Finset.induction_on with
  | empty =>
    refine ⟨1,0,by decide,fun J _ => ⟨?_,by simp⟩⟩
    intro p hp h
    exact (hp.not_dvd_one h).elim
  | insert z T _ ih =>
    obtain ⟨i,d⟩ := z
    obtain ⟨M,R,hM,prev⟩ := ih (fun z hz => ok z (Finset.mem_insert_of_mem hz))
    have good : Allowed i d := ok _ (Finset.mem_insert_self _ _)
    obtain ⟨q,r,hq,co,_,hr,h2⟩ := witness_prime good.1
      (Nat.mul_pos hM (Nat.factorial_pos (d+2310)))
    have nd := (Nat.Prime.coprime_iff_not_dvd hq).mp co
    have large : d+2310 < q := by
      by_contra! le
      exact nd (dvd_mul_of_dvd_right (Nat.dvd_factorial hq.pos le) M)
    obtain ⟨s,root,unit,safe⟩ : ∃ s : ℤ, (q : ℤ) ∣ s^2-d ∧
        ¬ (q : ℤ) ∣ 2*s ∧ Safe q i s := by
      rcases safe_sign good large hr with h|h
      · exact ⟨r,hr,h2,h⟩
      · exact ⟨-(r : ℤ),by simpa using hr,by simpa using h2,h⟩
    obtain ⟨x,hx,hs⟩ := hensel_sq hq root unit K
    let Q := q^(K+1)
    have qp : 0 < Q := pow_pos hq.pos _
    let y := ((x-i) % (Q : ℤ)).toNat
    have yz : (y : ℤ) = (x-i) % (Q : ℤ) :=
      Int.toNat_of_nonneg (Int.emod_nonneg _ (by exact_mod_cast qp.ne'))
    have cop : Q.Coprime M := Nat.Coprime.pow_left _ ((Nat.Prime.coprime_iff_not_dvd hq).mpr
      (fun h => nd (dvd_mul_of_dvd_left h _)))
    obtain ⟨A,ay,ar⟩ := Nat.chineseRemainder cop y R
    refine ⟨Q*M,A,Nat.mul_pos qp hM,?_⟩
    intro J hj
    obtain ⟨old,rest⟩ := prev J ((Nat.ModEq.of_dvd (dvd_mul_left M Q) hj).trans ar)
    have jy := (Nat.ModEq.of_dvd (dvd_mul_right Q M) hj).trans ay
    have jx : (J : ℤ)+i ≡ x [ZMOD (Q : ℤ)] := by
      have e := Int.natCast_modEq_iff.mpr jy
      rw [yz] at e
      have f : (J : ℤ) ≡ x-i [ZMOD (Q : ℤ)] := by
        exact e.trans (Int.mod_modEq _ _)
      simpa using f.add_right (i : ℤ)
    constructor
    · intro p hp hm
      rcases hp.dvd_mul.mp hm with h|h
      · have eq := (Nat.prime_dvd_prime_iff_eq hp hq).mp (hp.dvd_of_dvd_pow h)
        subst p
        refine ⟨by omega,?_⟩
        intro t ht div
        have c : (J : ℤ)+i ≡ s [ZMOD (q : ℤ)] :=
          (Int.ModEq.of_dvd (by unfold Q; push_cast; exact dvd_pow_self _ (by omega)) jx).trans hs
        have a : (q : ℤ) ∣ (J : ℤ)+t := by exact_mod_cast div
        apply safe t ht
        convert dvd_add c.dvd a using 1 <;> ring
      · exact old p hp h
    · intro z hz lt
      rcases Finset.mem_insert.mp hz with rfl|mem
      · change d < (J+i)^2 at lt
        have dv : q^(K+1) ∣ (J+i)^2-d := by
          have m := (jx.pow 2).symm.dvd
          have h : (Q : ℤ) ∣ (x^2-d) := by unfold Q; exact_mod_cast hx
          have sum := dvd_add m h
          have e : (Q : ℤ) ∣ ((J : ℤ)+i)^2-d := by convert sum using 1 <;> ring
          have e' : (Q : ℤ) ∣ (((J+i)^2-d : ℕ) : ℤ) := by
            rw [Nat.cast_sub lt.le]; push_cast; exact e
          exact_mod_cast e'
        have a := (hq.pow_dvd_iff_le_factorization (Nat.sub_ne_zero_of_lt lt)).mp dv
        have b := Nat.le_of_dvd (Finset.card_pos.mpr ⟨1, Nat.one_mem_divisors.mpr (Nat.sub_ne_zero_of_lt lt)⟩)
          (dvd_card_divisors_of_factorization (q := q) (Nat.sub_ne_zero_of_lt lt))
        change K < ((J+i)^2-d).divisors.card
        omega
      · exact rest z mem lt

end Isolated
end Erdos414
