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
    (yes : ∀ y, L < y → y ≤ H → P y → Hits y H)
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

/-- Every successful orbit from below needs a long edge into a
specified offset. The check only concerns its first crossing. -/
theorem from_below {x H B D : ℕ} {P : ℕ → Prop}
    (pos : 0 < x) (start : x+B ≤ H) (space : D < B) (root : P 0)
    (short : ∀ j, P j → j ≤ D)
    (yes : ∀ j, P j → Hits (H-j) H)
    (no : ∀ j, 0 < j → j < B → ¬ P j → H < h (H-j)) :
    Hits x H ↔ ∃ t j : ℕ, P j ∧ h^[t] x + B ≤ H ∧
      B-D ≤ (h^[t] x).divisors.card ∧ h^[t+1] x + j = H := by
  constructor
  · intro hit
    obtain ⟨_,t,last,cross,rfl⟩ := lands_exists pos (show x ≤ H-B by omega)
    have ok : ∀ y, H-B < y → y ≤ H → P (H-y) → Hits y H := by
      intro y _ le py
      have := yes (H-y) py
      rwa [Nat.sub_sub_self le] at this
    have bad : ∀ y, H-B < y → y ≤ H → ¬ P (H-y) → H < h y := by
      intro y lo le py
      have ne : H-y ≠ 0 := fun he => py (he.symm ▸ root)
      have := no (H-y) (by omega) (by omega) py
      rwa [Nat.sub_sub_self le] at this
    obtain ⟨le,py⟩ := (landing (P := fun y => P (H-y)) pos (by change P (H-H); simpa using root)
      ok bad last cross).mp hit
    refine ⟨t,H-h^[t+1] x,py,by omega,?_,by omega⟩
    have bound := short _ py
    have eq : h^[t+1] x = h^[t] x + (h^[t] x).divisors.card := by
      rw [Function.iterate_succ_apply']; rfl
    omega
  · rintro ⟨t,j,pj,_,_,eq⟩
    obtain ⟨i,hi⟩ := yes j pj
    rw [show H-j = h^[t+1] x by omega] at hi
    exact ⟨i+(t+1),by rw [Function.iterate_add_apply,hi]⟩

/-- The progression specialization of Zheng's Theorem 2. For each
protected index i use the primitive pair 1+R(t±i). -/
def Progression : Prop :=
  ∀ s : ℕ, 0 < s → ∃ K : ℕ, 0 < K ∧
    ∀ (R M A : ℕ) (I : Finset ℕ), 0 < R → 0 < M → I.card = s →
    (∀ i ∈ I, 0 < i) →
    (∀ p : ℕ, p.Prime → p ∣ M → 2*R < p ∧
      ∀ i ∈ I, ¬ A^2 ≡ 4*(R*i)^2 [MOD p]) →
    ∀ u : ℕ → ℕ, (∀ i ∈ I, 0 < u i) →
    ∀ N : ℕ, ∃ t : ℕ, N ≤ t ∧ 2*(R*t+1) ≡ A [MOD M] ∧
      ∀ i ∈ I, i ≤ t ∧ (left R t i).divisors.card = K ∧
        (right R t i).divisors.card = K*u i

/-- The scale can be chosen before the offsets, the window and the
desired jumps. Every other point in the window overshoots. -/
theorem program (input : Progression) {s F : ℕ} (hs : 0 < s) (hf : 0 < F) :
    ∃ R : ℕ, 0 < R ∧ ∀ (I : Finset ℕ) (B : ℕ) (g : ℕ → ℕ),
      I.card = s → 2*R ≤ B →
      (∀ i ∈ I, 0 < i ∧ 4*(R*i)^2 ≤ B ∧ 0 < g i ∧
        ∀ p : ℕ, p.Prime → p ∣ i → p ∣ F) →
      ∀ N : ℕ, ∃ t : ℕ, N ≤ t ∧ B < (2*(R*t+1))^2 ∧
        (∀ i ∈ I, i ≤ t ∧ h (node R t i) = node R t i + 4*R^2*g i) ∧
        ∀ z : ℕ, 0 < z → z ≤ B → (∀ i ∈ I, z ≠ 4*(R*i)^2) →
          (2*(R*t+1))^2 < h ((2*(R*t+1))^2-z) := by
  classical
  obtain ⟨K,hk,sieve⟩ := input s hs
  let R := 6*K*F
  have hr : 0 < R := by unfold R; positivity
  refine ⟨R,hr,?_⟩
  intro I B g card wide ok N
  let T := (Finset.Icc 1 B).filter (fun z => ∀ i ∈ I, z ≠ 4*(R*i)^2)
  have mem (z : ℕ) : z ∈ T ↔ (1 ≤ z ∧ z ≤ B) ∧ (∀ i ∈ I, z ≠ 4*(R*i)^2) := by
    simp only [T,Finset.mem_filter,Finset.mem_Icc]
  obtain ⟨M,A,hm,force⟩ := block T (fun z hz => ((mem z).mp hz).1.1) B
  have safe : ∀ p : ℕ, p.Prime → p ∣ M → 2*R < p ∧
      ∀ i ∈ I, ¬ A^2 ≡ 4*(R*i)^2 [MOD p] := by
    intro p hp dv
    obtain ⟨large,z,hz,eq⟩ := (force A (Nat.ModEq.refl _)).1 p hp dv
    refine ⟨wide.trans_lt large,?_⟩
    intro i hi clash
    obtain ⟨⟨_,le⟩,ne⟩ := (mem z).mp hz
    have same : z % p = (4*(R*i)^2) % p := eq.symm.trans clash
    rw [Nat.mod_eq_of_lt (le.trans_lt large),
      Nat.mod_eq_of_lt ((ok i hi).2.1.trans_lt large)] at same
    exact ne i hi same
  let u := fun i => 48*F^2*g i
  have hu : ∀ i ∈ I, 0 < u i := by
    intro i hi
    have := (ok i hi).2.2.1
    unfold u
    positivity
  obtain ⟨t,le,hmod,counts⟩ := sieve R M A I hr hm card
    (fun i hi => (ok i hi).1) safe u hu (N+B+1)
  have rise : t ≤ R*t := by simpa using Nat.mul_le_mul_right t (show 1 ≤ R from hr)
  have big : B < (2*(R*t+1))^2 := by
    have := Nat.le_self_pow (by decide : 2 ≠ 0) (2*(R*t+1))
    omega
  refine ⟨t,by omega,big,?_,?_⟩
  · intro i hi
    obtain ⟨it,a,b⟩ := counts i hi
    have val := prescribed_count (K := K) (F := F) it (ok i hi).2.2.2 a b
    refine ⟨it,?_⟩
    unfold h R
    rw [val]
    unfold u
    ring
  · intro z zp zb ne
    have := (force _ hmod).2 z ((mem z).mpr ⟨⟨zp,zb⟩,ne⟩) (by omega)
    unfold h
    omega

end Erdos414.Incoming
