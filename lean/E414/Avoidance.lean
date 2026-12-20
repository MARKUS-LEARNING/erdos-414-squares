/-
  Avoidance.lean — the elementary (CRT + Hensel) core of the B2 argument.

  For any finite set S of positive offsets and any block length m we build a
  modulus M and a residue J0 such that for every J ≡ J0 (mod M), every i < m and
  every d ∈ S, τ((J+i)^2 - d) ≠ d.  Hence no square (J+i)^2 in the block has a
  feeder whose offset lies in S.  The analytic input of B2 (that some J in the
  class also has no feeder with offset outside S) is left as an explicit
  hypothesis in `limsup_depth_of_tail`.
-/
import Mathlib
import E414.Highway
import E414.AnnularDynamics
import E414.Kill

namespace Erdos414

/-- Hensel lifting of a square root modulo powers of a prime `q`, over `ℤ`. -/
theorem hensel_sq {q : ℕ} (hq : q.Prime) {a r : ℤ} (hr : (q : ℤ) ∣ r ^ 2 - a)
    (h2r : ¬ (q : ℤ) ∣ 2 * r) :
    ∀ k : ℕ, ∃ x : ℤ, (q : ℤ) ^ (k + 1) ∣ x ^ 2 - a ∧ x ≡ r [ZMOD q] := by
  have hqp : Prime (q : ℤ) := Nat.prime_iff_prime_int.mp hq
  intro k
  induction k with
  | zero => exact ⟨r, by simpa using hr, Int.ModEq.refl _⟩
  | succ k ih =>
    obtain ⟨x, ⟨c, hc⟩, hxr⟩ := ih
    have h2x : ¬ (q : ℤ) ∣ 2 * x := by
      intro hd; apply h2r
      have h1 : (q : ℤ) ∣ 2 * r - 2 * x := (Int.ModEq.mul_left 2 hxr).dvd
      have := dvd_add h1 hd
      simpa using this
    obtain ⟨v, u, huv⟩ := (Irreducible.coprime_iff_not_dvd hqp.irreducible).mpr h2x
    refine ⟨x - c * u * (q : ℤ) ^ (k + 1), ⟨c * v + c ^ 2 * u ^ 2 * (q : ℤ) ^ k, ?_⟩, ?_⟩
    · have e : (x - c * u * (q:ℤ) ^ (k+1)) ^ 2 - a
          = (x ^ 2 - a) - c * (u * (2 * x)) * (q:ℤ) ^ (k+1)
            + c ^ 2 * u ^ 2 * (q:ℤ) ^ (2*k+2) := by ring
      rw [e, hc, show u * (2 * x) = 1 - v * q by linarith]
      ring
    · refine Int.ModEq.trans ?_ hxr
      apply Int.ModEq.symm
      apply (Int.modEq_iff_dvd).mpr
      have : x - c * u * (q:ℤ) ^ (k+1) - x = (-(c * u * (q:ℤ) ^ k)) * q := by ring
      rw [this]; exact dvd_mul_left _ _

/-- Euclid-style witness prime: for `d, M ≥ 1` there is an odd prime `q`, coprime to `M`,
not dividing `d`, for which `d` is a nonzero square residue (root `r`, `q ∤ 2r`). -/
theorem witness_prime {d M : ℕ} (hd : 0 < d) (hM : 0 < M) :
    ∃ q r : ℕ, q.Prime ∧ q.Coprime M ∧ ¬ q ∣ d ∧
      (q : ℤ) ∣ (r : ℤ) ^ 2 - d ∧ ¬ (q : ℤ) ∣ 2 * r := by
  set P := 2 * d * M with hP
  have hP2 : 2 ≤ P := by
    have : 1 ≤ d * M := Nat.one_le_iff_ne_zero.mpr (by positivity)
    rw [hP, mul_assoc]; omega
  have hdP : 4 ≤ d * P ^ 2 := by
    have : 4 ≤ P ^ 2 := by nlinarith
    nlinarith
  set n := d * P ^ 2 - 1 with hn
  have hn1 : n ≠ 1 := by omega
  set q := n.minFac
  have hq : q.Prime := Nat.minFac_prime hn1
  have hqn : q ∣ n := Nat.minFac_dvd n
  have hqP : ¬ q ∣ P := by
    intro h
    have h1 : q ∣ d * P ^ 2 := Dvd.dvd.mul_left (dvd_pow h (by norm_num)) _
    have : q ∣ d * P ^ 2 - n := Nat.dvd_sub h1 hqn
    rw [show d * P ^ 2 - n = 1 by omega] at this
    exact hq.one_lt.ne' (Nat.dvd_one.mp this)
  have hq2 : ¬ q ∣ 2 := fun h => hqP (h.trans (by rw [hP, mul_assoc]; exact dvd_mul_right _ _))
  have hqd : ¬ q ∣ d := fun h => hqP (h.trans ⟨2 * M, by rw [hP]; ring⟩)
  have hqM : ¬ q ∣ M := fun h => hqP (h.trans (by rw [hP]; exact dvd_mul_left _ _))
  refine ⟨q, d * P, hq, (Nat.Prime.coprime_iff_not_dvd hq).mpr hqM, hqd, ?_, ?_⟩
  · have e : ((d * P : ℕ) : ℤ) ^ 2 - d = (d : ℤ) * (n : ℤ) := by
      rw [hn, Nat.cast_sub (by omega)]; push_cast; ring
    rw [e]; exact Dvd.dvd.mul_left (Int.natCast_dvd_natCast.mpr hqn) _
  · intro h
    have h' : q ∣ 2 * (d * P) := by exact_mod_cast h
    rcases (Nat.Prime.dvd_mul hq).mp h' with h2 | h2
    · exact hq2 h2
    rcases (Nat.Prime.dvd_mul hq).mp h2 with h3 | h3
    · exact hqd h3
    · exact hqP h3

/-- If `t ≡ x (mod q^(e+1))` where `x^2 ≡ d + q^e (mod q^(e+1))`, then the
`q`-adic valuation of `t^2 - d` is exactly `e`; if moreover `e + 1 ∤ d` then
`τ(t^2 - d) ≠ d`. -/
theorem kill_one {q d e : ℕ} (hq : q.Prime) (hed : ¬ (e + 1) ∣ d) {x : ℤ}
    (hx : (q : ℤ) ^ (e + 1) ∣ x ^ 2 - (d + (q : ℤ) ^ e)) {t : ℕ}
    (ht : (t : ℤ) ≡ x [ZMOD (q : ℤ) ^ (e + 1)]) :
    (t ^ 2 - d).divisors.card ≠ d := by
  have hd : 0 < d := Nat.pos_of_ne_zero (fun h0 => hed (h0 ▸ dvd_zero _))
  by_cases hlt : d < t ^ 2
  swap
  · rw [Nat.sub_eq_zero_of_le (by omega)]; simp; omega
  set N := t ^ 2 - d with hN
  have hN0 : N ≠ 0 := by omega
  have hNz : (N : ℤ) = (t : ℤ) ^ 2 - d := by rw [hN, Nat.cast_sub hlt.le]; push_cast; ring
  have h1 : (q : ℤ) ^ (e + 1) ∣ (N : ℤ) - (q : ℤ) ^ e := by
    have : (t : ℤ) ^ 2 ≡ x ^ 2 [ZMOD (q : ℤ) ^ (e + 1)] := ht.pow 2
    have h2 := (Int.ModEq.sub_right ((d : ℤ) + (q:ℤ)^e) this).symm.dvd
    have e' : (t:ℤ)^2 - (d + (q:ℤ)^e) - (x^2 - (d + (q:ℤ)^e)) = ((N:ℤ) - (q:ℤ)^e) - (x ^ 2 - (d + (q : ℤ) ^ e)) := by
      rw [hNz]; ring
    rw [e'] at h2
    have := dvd_add h2 hx
    simpa using this
  have hpd : (q : ℤ) ^ e ∣ (q : ℤ) ^ (e + 1) := pow_dvd_pow _ (by omega)
  have hdv : q ^ e ∣ N := by
    have : (q : ℤ) ^ e ∣ (N : ℤ) := by
      have := dvd_add (hpd.trans h1) (dvd_refl ((q:ℤ)^e)); simpa using this
    exact_mod_cast this
  have hndv : ¬ q ^ (e + 1) ∣ N := by
    intro h
    have h' : (q : ℤ) ^ (e + 1) ∣ (N : ℤ) := by exact_mod_cast h
    have : (q : ℤ) ^ (e + 1) ∣ (q : ℤ) ^ e := by
      have := dvd_sub h' h1; simpa using this
    have : q ^ (e + 1) ∣ q ^ e := by exact_mod_cast this
    have := (Nat.pow_dvd_pow_iff_le_right hq.one_lt).mp this
    omega
  have hfac : N.factorization q = e := by
    have a := (hq.pow_dvd_iff_le_factorization hN0).mp hdv
    have b : ¬ e + 1 ≤ N.factorization q := fun h => hndv ((hq.pow_dvd_iff_le_factorization hN0).mpr h)
    omega
  exact card_divisors_ne_of_valuation hN0 (by rw [hfac]) hed

/-- Admissible killing data on a finite set `T` of (shift, offset) pairs: to each
pair `p = (i, d)` a prime `q p` (pairwise distinct), a square root `r p` of `d`
modulo `q p` with `q p ∤ 2 r p`, and an exponent `e p` with `e p + 1 ∤ d`.
The informal B2 proof uses `q p ∈ [Q, 2Q]` and `e p + 1` = least prime not dividing `d`. -/
def Admissible (T : Finset (ℕ × ℕ)) (q : ℕ × ℕ → ℕ) (r : ℕ × ℕ → ℤ) (e : ℕ × ℕ → ℕ) : Prop :=
  (∀ p ∈ T, (q p).Prime ∧ (q p : ℤ) ∣ r p ^ 2 - p.2 ∧ ¬ (q p : ℤ) ∣ 2 * r p ∧
    ¬ (e p + 1) ∣ p.2) ∧ Set.InjOn q T

/-- The CRT modulus of admissible data. -/
def killMod (T : Finset (ℕ × ℕ)) (q : ℕ × ℕ → ℕ) (e : ℕ × ℕ → ℕ) : ℕ :=
  ∏ p ∈ T, q p ^ (e p + 1)

/-- The block-kill property of a residue class. -/
def Kills (T : Finset (ℕ × ℕ)) (M J0 : ℕ) : Prop :=
  ∀ J, J ≡ J0 [MOD M] → ∀ p ∈ T, ((J + p.1) ^ 2 - p.2).divisors.card ≠ p.2

/-- The paper's residue classes: for each pair `(i, d)`,
`(J0 + i)^2 ≡ d + q^e (mod q^(e+1))`, so `q^e ∥ (J + i)^2 - d` on the whole class. -/
def GoodClass (T : Finset (ℕ × ℕ)) (q : ℕ × ℕ → ℕ) (e : ℕ × ℕ → ℕ) (J0 : ℕ) : Prop :=
  ∀ p ∈ T, (q p : ℤ) ^ (e p + 1) ∣ (((J0 + p.1 : ℕ) : ℤ)) ^ 2 - (p.2 + (q p : ℤ) ^ e p)

/-- Every class of the paper's shape has the kill property. -/
theorem kills_of_goodClass {T : Finset (ℕ × ℕ)} {q : ℕ × ℕ → ℕ} {r : ℕ × ℕ → ℤ}
    {e : ℕ × ℕ → ℕ} (hA : Admissible T q r e) {J0 : ℕ} (hG : GoodClass T q e J0) :
    Kills T (killMod T q e) J0 := by
  intro J hJ p hp
  obtain ⟨hq, -, -, hed⟩ := hA.1 p hp
  have hdv : q p ^ (e p + 1) ∣ killMod T q e := Finset.dvd_prod_of_mem _ hp
  have h1 : J ≡ J0 [MOD q p ^ (e p + 1)] := Nat.ModEq.of_dvd hdv hJ
  have h2 : ((J + p.1 : ℕ) : ℤ) ≡ ((J0 + p.1 : ℕ) : ℤ) [ZMOD (q p : ℤ) ^ (e p + 1)] := by
    have := (Int.natCast_modEq_iff).mpr (Nat.ModEq.add_right p.1 h1)
    exact_mod_cast this
  exact kill_one hq hed (hG p hp) h2

/-- **Generic avoidance** (Formalized): any admissible data yields a class of the
paper's shape modulo `killMod T q e`. -/
theorem avoid_data (T : Finset (ℕ × ℕ)) (q : ℕ × ℕ → ℕ) (r : ℕ × ℕ → ℤ) (e : ℕ × ℕ → ℕ)
    (hA : Admissible T q r e) : 0 < killMod T q e ∧ ∃ J0, GoodClass T q e J0 := by
  classical
  induction T using Finset.induction_on with
  | empty => exact ⟨by simp [killMod], 0, fun p hp => absurd hp (Finset.notMem_empty p)⟩
  | insert p T hpT ih =>
    have hA' : Admissible T q r e :=
      ⟨fun p' hp' => hA.1 p' (Finset.mem_insert_of_mem hp'),
       hA.2.mono (by intro x hx; exact Finset.mem_insert_of_mem hx)⟩
    obtain ⟨hMpos, J0, hJ⟩ := ih hA'
    obtain ⟨hq, hr, h2r, hed⟩ := hA.1 p (Finset.mem_insert_self _ _)
    obtain ⟨i, d⟩ := p
    set M := killMod T q e
    have hr' : (q (i,d) : ℤ) ∣ r (i,d) ^ 2 - ((d : ℤ) + (q (i,d) : ℤ) ^ e (i,d)) := by
      have he0 : e (i,d) ≠ 0 := fun h0 => hed (by rw [h0]; exact one_dvd _)
      have e' : r (i,d) ^ 2 - ((d : ℤ) + (q (i,d) : ℤ) ^ e (i,d))
          = (r (i,d) ^ 2 - d) - (q (i,d) : ℤ) ^ e (i,d) := by ring
      rw [e']; exact dvd_sub hr (dvd_pow_self _ he0)
    obtain ⟨x, hx, -⟩ := hensel_sq hq hr' h2r (e (i,d))
    set Q : ℤ := (q (i,d) : ℤ) ^ (e (i,d) + 1) with hQ
    have hQpos : 0 < Q := by rw [hQ]; exact pow_pos (by exact_mod_cast hq.pos) _
    set y : ℕ := ((x - i) % Q).toNat with hy
    have hyz : (y : ℤ) = (x - i) % Q := Int.toNat_of_nonneg (Int.emod_nonneg _ hQpos.ne')
    have hco : (q (i,d) ^ (e (i,d) + 1)).Coprime M := by
      apply Nat.Coprime.pow_left
      apply Nat.Coprime.prod_right
      intro p' hp'
      apply Nat.Coprime.pow_right
      have hq' := (hA'.1 p' hp').1
      rw [Nat.coprime_primes hq hq']
      intro heq
      have := hA.2 (Finset.mem_insert_self _ _) (Finset.mem_insert_of_mem hp') heq
      exact hpT (this ▸ hp')
    have hM' : killMod (insert (i,d) T) q e = q (i,d) ^ (e (i,d) + 1) * M := by
      simp only [killMod, M]; rw [Finset.prod_insert hpT]
    obtain ⟨K, hK1, hK2⟩ := Nat.chineseRemainder hco y J0
    refine ⟨by rw [hM']; exact Nat.mul_pos (pow_pos hq.pos _) hMpos, K, ?_⟩
    intro p' hp'
    rcases Finset.mem_insert.mp hp' with rfl | hp'
    · have h3 : (K : ℤ) ≡ y [ZMOD Q] := by
        rw [hQ]; exact_mod_cast (Int.natCast_modEq_iff).mpr hK1
      have h4 : ((K + i : ℕ) : ℤ) ≡ x [ZMOD Q] := by
        push_cast
        have h5 : (K : ℤ) ≡ x - i [ZMOD Q] := h3.trans (by rw [hyz]; exact Int.mod_modEq _ _)
        have := Int.ModEq.add_right (i : ℤ) h5
        simpa using this
      have h6 := (Int.ModEq.sub_right ((d : ℤ) + (q (i,d) : ℤ) ^ e (i,d)) (h4.pow 2)).symm.dvd
      have := dvd_add h6 hx
      simpa using this
    · have hdv : q p' ^ (e p' + 1) ∣ M := Finset.dvd_prod_of_mem _ hp'
      have h1 : K ≡ J0 [MOD q p' ^ (e p' + 1)] := Nat.ModEq.of_dvd hdv hK2
      have h2 : ((K + p'.1 : ℕ) : ℤ) ≡ ((J0 + p'.1 : ℕ) : ℤ) [ZMOD (q p' : ℤ) ^ (e p' + 1)] := by
        have := (Int.natCast_modEq_iff).mpr (Nat.ModEq.add_right p'.1 h1)
        exact_mod_cast this
      have h7 := (Int.ModEq.sub_right ((p'.2 : ℤ) + (q p' : ℤ) ^ e p') (h2.pow 2)).symm.dvd
      have := dvd_add h7 (hJ p' hp')
      simpa using this

/-- Admissible data always exists (Euclid-witness primes, exponent `e = d`). -/
theorem admissible_exists (T : Finset (ℕ × ℕ)) (hT : ∀ p ∈ T, 0 < p.2) :
    ∃ q r e, Admissible T q r e := by
  classical
  induction T using Finset.induction_on with
  | empty => exact ⟨fun _ => 2, fun _ => 0, fun _ => 0, by simp [Admissible]⟩
  | insert p T hpT ih =>
    obtain ⟨q, r, e, hA⟩ := ih (fun p' hp' => hT p' (Finset.mem_insert_of_mem hp'))
    have hd : 0 < p.2 := hT p (Finset.mem_insert_self _ _)
    -- a new prime avoiding all primes already used
    have hMpos : 0 < ∏ p' ∈ T, q p' := Finset.prod_pos (fun p' hp' => (hA.1 p' hp').1.pos)
    obtain ⟨q0, r0, hq0, hq0M, -, hr0, h2r0⟩ := witness_prime hd hMpos
    refine ⟨Function.update q p q0, Function.update r p (r0 : ℤ), Function.update e p p.2, ?_, ?_⟩
    · intro p' hp'
      by_cases hpp : p' = p
      · subst hpp; simp only [Function.update_self]
        exact ⟨hq0, hr0, h2r0, Nat.not_dvd_of_pos_of_lt hd (by omega)⟩
      · simp only [Function.update_of_ne hpp]
        exact hA.1 p' ((Finset.mem_insert.mp hp').resolve_left hpp)
    · intro a ha b hb hab
      have hne : ∀ c ∈ (T : Set (ℕ × ℕ)), q c ≠ q0 := by
        intro c hc heq
        have hdvd : q c ∣ ∏ p' ∈ T, q p' := Finset.dvd_prod_of_mem _ hc
        rw [heq] at hdvd
        exact (Nat.Prime.coprime_iff_not_dvd hq0).mp hq0M hdvd
      simp only [Finset.coe_insert, Set.mem_insert_iff] at ha hb
      by_cases hap : a = p <;> by_cases hbp : b = p
      · rw [hap, hbp]
      · simp only [hap, Function.update_self, Function.update_of_ne hbp] at hab
        exact absurd hab.symm (hne b (hb.resolve_left hbp))
      · simp only [hbp, Function.update_self, Function.update_of_ne hap] at hab
        exact absurd hab (hne a (ha.resolve_left hap))
      · simp only [Function.update_of_ne hap, Function.update_of_ne hbp] at hab
        exact hA.2 (ha.resolve_left hap) (hb.resolve_left hbp) hab

/-- CRT step: finitely many (shift, offset) constraints can be met simultaneously
by a single residue class. -/
theorem avoid_pairs (T : Finset (ℕ × ℕ)) (hT : ∀ p ∈ T, 0 < p.2) :
    ∃ M > 0, ∃ J0 : ℕ, Kills T M J0 := by
  obtain ⟨q, r, e, hA⟩ := admissible_exists T hT
  obtain ⟨hM, J0, hG⟩ := avoid_data T q r e hA
  exact ⟨_, hM, J0, kills_of_goodClass hA hG⟩

/-- **Finite-offset avoidance** (Formalized).  For any block length `m` and finite set
`S` of positive offsets there is a residue class `J ≡ J0 (mod M)` on which
`τ((J+i)^2 - d) ≠ d` for all `i < m`, `d ∈ S`. -/
theorem finite_offset_avoidance (m : ℕ) (S : Finset ℕ) (hS : 0 ∉ S) :
    ∃ M > 0, ∃ J0 : ℕ, ∀ J, J ≡ J0 [MOD M] →
      ∀ i < m, ∀ d ∈ S, ((J + i) ^ 2 - d).divisors.card ≠ d := by
  obtain ⟨M, hM, J0, h⟩ := avoid_pairs (Finset.range m ×ˢ S) (by
    intro p hp
    rw [Finset.mem_product] at hp
    exact Nat.pos_of_ne_zero (fun h0 => hS (h0 ▸ hp.2)))
  exact ⟨M, hM, J0, fun J hJ i hi d hd =>
    h J hJ (i, d) (Finset.mem_product.mpr ⟨Finset.mem_range.mpr hi, hd⟩)⟩

/-- On a class with the kill property for `range m ×ˢ S`, a block whose feeders all
have offsets in `S` has no feeders at all. -/
theorem feederless_of_kills {m M J0 J : ℕ} {S : Finset ℕ}
    (hK : Kills (Finset.range m ×ˢ S) M J0) (hJ : J ≡ J0 [MOD M])
    (hoff : ∀ i < m, ∀ n, h n = (J + i) ^ 2 → (J + i) ^ 2 - n ∈ S) :
    ∀ n i, i < m → h n ≠ (J + i) ^ 2 := by
  intro n i hi hn
  have hmem := hoff i hi n hn
  have hd : (J + i) ^ 2 - n = n.divisors.card := by unfold h at hn; omega
  have hsub : (J + i) ^ 2 - ((J + i) ^ 2 - n) = n := by unfold h at hn; omega
  have := hK J hJ (i, (J + i) ^ 2 - n) (Finset.mem_product.mpr ⟨Finset.mem_range.mpr hi, hmem⟩)
  simp only at this
  rw [hsub] at this
  exact this hd.symm

/-- The analytic input of B2, stated as a hypothesis.  For every block length `m`
and bound `N` there are a finite set `S` of positive offsets and admissible killing
data on `range m ×ˢ S` such that every residue class of the paper's shape
(`GoodClass`: `q^e ∥ (J+i)^2 - d` for each pair) contains some `J ≥ N` whose block feeders all have offsets in `S`.
The informal proof (`theory/B2_feederless_runs.md`) supplies exactly this with
`S` = smooth even offsets `≤ (log X)^12`, primes `q ∈ [Q, 2Q]`, `e + 1` = least prime
`∤ d`, and the Henriot/Shiu moment bounds, which are uniform in the residue class. -/
def TailHyp : Prop :=
  ∀ m N : ℕ, ∃ S : Finset ℕ, 0 ∉ S ∧ ∃ q r e, Admissible (Finset.range m ×ˢ S) q r e ∧
    ∀ J0, GoodClass (Finset.range m ×ˢ S) q e J0 →
      ∃ J ≥ N, J ≡ J0 [MOD killMod (Finset.range m ×ˢ S) q e] ∧
        ∀ i < m, ∀ n, h n = (J + i) ^ 2 → (J + i) ^ 2 - n ∈ S

/-- **B2 ⇒ D, conditional** (Formalized modulo `TailHyp`): for every `m` and `N`
there is `k ≥ N` with `|W_{k,s}| ≥ 2` for all `s < m`, i.e. `limsup d(k) = ∞`. -/
theorem limsup_depth_of_tail (H : TailHyp) :
    ∀ m N : ℕ, ∃ k ≥ N, ∀ s < m, 2 ≤ (W k s).card := by
  intro m N
  obtain ⟨S, -, q, r, e, hA, hT⟩ := H m (max N 2)
  obtain ⟨-, J0, hG⟩ := avoid_data _ q r e hA
  obtain ⟨J, hJN, hJ, hoff⟩ := hT J0 hG
  have hK := kills_of_goodClass hA hG
  exact ⟨J, le_of_max_le_left hJN,
    frontier_two_le (le_of_max_le_right hJN) (feederless_of_kills hK hJ hoff)⟩

end Erdos414
