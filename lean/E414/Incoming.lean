import E414.SplitGate
import E414.SquareTrees
import E414.Avoidance

namespace Erdos414.Incoming
open SquareTrees

/-- Every prime used to block an offset is large and forces the
square into that offset class. This protects all other offsets. -/
theorem block (T : Finset ℕ) (pos : ∀ z ∈ T, 0 < z) (B : ℕ) :
    ∃ M A : ℕ, 0 < M ∧ ∀ e : ℕ, e ≡ A [MOD M] →
      (∀ p : ℕ, p.Prime → p ∣ M → B < p ∧ ∃ z ∈ T, e^2 ≡ z [MOD p]) ∧
      ∀ z ∈ T, z < e^2 → B < (e^2-z).divisors.card := by
  classical
  induction T using Finset.induction_on with
  | empty =>
    refine ⟨1,0,by decide,fun e _ => ⟨?_,by simp⟩⟩
    intro p hp h
    exact (hp.not_dvd_one h).elim
  | insert d T _ ih =>
    obtain ⟨M,A,hM,prev⟩ := ih (fun z hz => pos z (Finset.mem_insert_of_mem hz))
    obtain ⟨q,r,hq,co,_,hr,h2⟩ := witness_prime (pos d (Finset.mem_insert_self _ _))
      (Nat.mul_pos hM (Nat.factorial_pos B))
    have nd := (Nat.Prime.coprime_iff_not_dvd hq).mp co
    have large : B < q := by
      by_contra! le
      exact nd (dvd_mul_of_dvd_right (Nat.dvd_factorial hq.pos le) M)
    obtain ⟨x,hx,_⟩ := hensel_sq hq hr h2 B
    let Q := q^(B+1)
    have qp : 0 < Q := pow_pos hq.pos _
    let y := (x % (Q : ℤ)).toNat
    have yz : (y : ℤ) = x % (Q : ℤ) :=
      Int.toNat_of_nonneg (Int.emod_nonneg _ (by exact_mod_cast qp.ne'))
    have cop : Q.Coprime M := Nat.Coprime.pow_left _ ((Nat.Prime.coprime_iff_not_dvd hq).mpr
      (fun h => nd (dvd_mul_of_dvd_left h _)))
    obtain ⟨a,ay,ar⟩ := Nat.chineseRemainder cop y A
    refine ⟨Q*M,a,Nat.mul_pos qp hM,?_⟩
    intro e he
    obtain ⟨old,rest⟩ := prev e ((Nat.ModEq.of_dvd (dvd_mul_left M Q) he).trans ar)
    have ey := (Nat.ModEq.of_dvd (dvd_mul_right Q M) he).trans ay
    have ex : (e : ℤ) ≡ x [ZMOD (Q : ℤ)] := by
      have eq := Int.natCast_modEq_iff.mpr ey
      rw [yz] at eq
      exact eq.trans (Int.mod_modEq _ _)
    have ed : e^2 ≡ d [MOD Q] := by
      apply Int.natCast_modEq_iff.mp
      push_cast
      have xd : (d : ℤ) ≡ x^2 [ZMOD (Q : ℤ)] := by
        apply Int.modEq_iff_dvd.mpr
        unfold Q
        push_cast
        exact hx
      exact (ex.pow 2).trans xd.symm
    constructor
    · intro p hp hm
      rcases hp.dvd_mul.mp hm with h|h
      · have eq := (Nat.prime_dvd_prime_iff_eq hp hq).mp (hp.dvd_of_dvd_pow h)
        subst p
        exact ⟨large,d,Finset.mem_insert_self _ _,Nat.ModEq.of_dvd
          (show q ∣ Q from dvd_pow_self _ (by omega)) ed⟩
      obtain ⟨gt,z,hz,r0⟩ := old p hp h
      exact ⟨gt,z,Finset.mem_insert_of_mem hz,r0⟩
    · intro z hz lt
      rcases Finset.mem_insert.mp hz with equal|mem
      · subst z
        have dv : q^(B+1) ∣ e^2-d := by
          have eq := Int.natCast_modEq_iff.mpr ed.symm
          have dd : (Q : ℤ) ∣ ((e^2-d : ℕ) : ℤ) := by
            rw [Nat.cast_sub lt.le]
            exact eq.dvd
          change Q ∣ e^2-d
          exact_mod_cast dd
        have h1 := (hq.pow_dvd_iff_le_factorization (Nat.sub_ne_zero_of_lt lt)).mp dv
        have h3 := Nat.le_of_dvd (Finset.card_pos.mpr ⟨1, Nat.one_mem_divisors.mpr (Nat.sub_ne_zero_of_lt lt)⟩)
          (dvd_card_divisors_of_factorization (q := q) (Nat.sub_ne_zero_of_lt lt))
        omega
      exact rest z mem lt

def Hits (x H : ℕ) : Prop := ∃ i : ℕ, h^[i] x = H

/-- An exact test at the first crossing of a cut. -/
theorem landing {x H L : ℕ} {P : ℕ → Prop} (pos : 0 < x) (root : P H)
    (below : L < H) (yes : ∀ y, L < y → y ≤ H → P y → Hits y H)
    (no : ∀ y, L < y → y ≤ H → ¬ P y → H < h y)
    {t : ℕ} (last : h^[t] x ≤ L) (cross : L < h^[t+1] x) :
    Hits x H ↔ h^[t+1] x ≤ H ∧ P (h^[t+1] x) := by
  constructor
  · rintro ⟨i,hi⟩
    have mono := iterate_strictMono pos
    have early : t < i := by
      by_contra! bad
      have : h^[i] x ≤ h^[t] x := mono.monotone bad
      omega
    have bound : h^[t+1] x ≤ H := (mono.monotone early).trans_eq hi
    refine ⟨bound,?_⟩
    by_contra miss
    have skip := no _ cross bound miss
    rw [← Function.iterate_succ_apply'] at skip
    by_cases late : t+2 ≤ i
    · have : h^[t+2] x ≤ h^[i] x := mono.monotone late
      omega
    have eq : i = t+1 := by omega
    subst i
    exact miss (by rw [hi]; exact root)
  · rintro ⟨b,p⟩
    obtain ⟨j,hj⟩ := yes _ cross b p
    exact ⟨j+(t+1),by rw [Function.iterate_add_apply,hj]⟩

end Erdos414.Incoming
