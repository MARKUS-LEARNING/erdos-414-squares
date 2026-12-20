import Mathlib
import E414.RootCount

/-!
# Counting `t` in an interval with `e ∣ (x₀ + M t)² - d` (D_full_proof §5, §6.2)
-/

namespace Erdos414

open Finset

/-- Number of square roots of `d` modulo `e`. -/
def rho (e : ℕ) (d : ℤ) : ℕ :=
  ((Finset.range e).filter (fun y : ℕ => (e : ℤ) ∣ (y : ℤ) ^ 2 - d)).card

/-- One block of `e` consecutive values of `t` contains at most `ρ_d(e)` solutions. -/
theorem count_block_le (e M x₀ a : ℕ) (d : ℤ) (he : 0 < e) (hcop : Nat.Coprime M e) :
    ((Finset.Ico a (a + e)).filter
      (fun t : ℕ => (e : ℤ) ∣ ((x₀ + M * t : ℕ) : ℤ) ^ 2 - d)).card ≤ rho e d := by
  unfold rho
  apply Finset.card_le_card_of_injOn (fun t => (x₀ + M * t) % e)
  · intro t ht
    rw [coe_filter] at ht
    have key : (e : ℤ) ∣ ((x₀ + M * t : ℕ) : ℤ) ^ 2 - d := ht.2
    rw [coe_filter]
    refine ⟨mem_range.2 (Nat.mod_lt _ he), ?_⟩
    set x := x₀ + M * t
    have hxy : (e : ℤ) ∣ (x : ℤ) - ((x % e : ℕ) : ℤ) := by
      refine ⟨((x / e : ℕ) : ℤ), ?_⟩
      have h := congrArg (fun n : ℕ => (n : ℤ)) (Nat.div_add_mod x e)
      push_cast at h ⊢
      linarith
    show (e : ℤ) ∣ ((x % e : ℕ) : ℤ) ^ 2 - d
    have : ((x % e : ℕ) : ℤ) ^ 2 - d =
        ((x : ℤ) ^ 2 - d) - ((x : ℤ) - ((x % e : ℕ) : ℤ)) * ((x : ℤ) + ((x % e : ℕ) : ℤ)) := by ring
    rw [this]
    exact dvd_sub key (dvd_mul_of_dvd_left hxy _)
  · intro t₁ ht₁ t₂ ht₂ heq
    rw [coe_filter] at ht₁ ht₂
    have ht₁' := mem_Ico.1 ht₁.1
    have ht₂' := mem_Ico.1 ht₂.1
    have h1 : x₀ + M * t₁ ≡ x₀ + M * t₂ [MOD e] := heq
    have h2 : M * t₁ ≡ M * t₂ [MOD e] := Nat.ModEq.add_left_cancel' x₀ h1
    have h3 : t₁ ≡ t₂ [MOD e] := Nat.ModEq.cancel_left_of_coprime (by
      rw [Nat.gcd_comm]; exact hcop) h2
    -- both in [a, a+e)
    unfold Nat.ModEq at h3
    by_contra hne
    rcases lt_or_gt_of_ne hne with h | h
    · have : (t₂ - t₁) % e = 0 := by
        have := Nat.sub_mod_eq_zero_of_mod_eq h3.symm; exact this
      have hpos : 0 < t₂ - t₁ := by omega
      have hlt : t₂ - t₁ < e := by omega
      rw [Nat.mod_eq_of_lt hlt] at this; omega
    · have : (t₁ - t₂) % e = 0 := Nat.sub_mod_eq_zero_of_mod_eq h3
      have hlt : t₁ - t₂ < e := by omega
      rw [Nat.mod_eq_of_lt hlt] at this; omega

/-- **Counting lemma (Formalized).** For `gcd(M, e) = 1`, the number of `t` in an interval of
length `n` with `e ∣ (x₀ + M t)² - d` is at most `ρ_d(e) · (n / e + 1)`. -/
theorem count_interval_le (e M x₀ : ℕ) (d : ℤ) (he : 0 < e) (hcop : Nat.Coprime M e) :
    ∀ n a : ℕ, ((Finset.Ico a (a + n)).filter
      (fun t : ℕ => (e : ℤ) ∣ ((x₀ + M * t : ℕ) : ℤ) ^ 2 - d)).card ≤ rho e d * (n / e + 1) := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
  intro a
  set P := fun t : ℕ => (e : ℤ) ∣ ((x₀ + M * t : ℕ) : ℤ) ^ 2 - d
  by_cases hn : n < e
  · calc ((Finset.Ico a (a + n)).filter P).card
        ≤ ((Finset.Ico a (a + e)).filter P).card := by
          apply card_le_card
          apply filter_subset_filter
          exact Ico_subset_Ico_right (by omega)
      _ ≤ rho e d := count_block_le e M x₀ a d he hcop
      _ ≤ rho e d * (n / e + 1) := Nat.le_mul_of_pos_right _ (Nat.succ_pos _)
  · push Not at hn
    have hsplit : Finset.Ico a (a + n) = Finset.Ico a (a + e) ∪ Finset.Ico (a + e) (a + e + (n - e)) := by
      rw [show a + e + (n - e) = a + n by omega]
      exact (Ico_union_Ico_eq_Ico (by omega) (by omega)).symm
    rw [hsplit, filter_union]
    calc _ ≤ ((Finset.Ico a (a + e)).filter P).card
          + ((Finset.Ico (a + e) (a + e + (n - e))).filter P).card := card_union_le _ _
      _ ≤ rho e d + rho e d * ((n - e) / e + 1) :=
          Nat.add_le_add (count_block_le e M x₀ a d he hcop) (ih (n - e) (by omega) (a + e))
      _ = rho e d * (n / e + 1) := by
          have : n / e = (n - e) / e + 1 := by
            rw [Nat.div_eq_sub_div he hn]
          rw [this]; ring

/-- Block lemma for a general modulus `E` (sharing primes with `M`): a block of
`E / gcd(E, M)` consecutive `t` contains at most `ρ_d(E)` solutions. -/
theorem count_block_le_gen (E M x₀ a : ℕ) (d : ℤ) (hE : 0 < E) :
    ((Finset.Ico a (a + E / Nat.gcd E M)).filter
      (fun t : ℕ => (E : ℤ) ∣ ((x₀ + M * t : ℕ) : ℤ) ^ 2 - d)).card ≤ rho E d := by
  unfold rho
  apply Finset.card_le_card_of_injOn (fun t => (x₀ + M * t) % E)
  · intro t ht
    rw [coe_filter] at ht
    have key : (E : ℤ) ∣ ((x₀ + M * t : ℕ) : ℤ) ^ 2 - d := ht.2
    rw [coe_filter]
    refine ⟨mem_range.2 (Nat.mod_lt _ hE), ?_⟩
    set x := x₀ + M * t
    have hxy : (E : ℤ) ∣ (x : ℤ) - ((x % E : ℕ) : ℤ) := by
      refine ⟨((x / E : ℕ) : ℤ), ?_⟩
      have h := congrArg (fun n : ℕ => (n : ℤ)) (Nat.div_add_mod x E)
      push_cast at h ⊢
      linarith
    show (E : ℤ) ∣ ((x % E : ℕ) : ℤ) ^ 2 - d
    have : ((x % E : ℕ) : ℤ) ^ 2 - d =
        ((x : ℤ) ^ 2 - d) - ((x : ℤ) - ((x % E : ℕ) : ℤ)) * ((x : ℤ) + ((x % E : ℕ) : ℤ)) := by ring
    rw [this]
    exact dvd_sub key (dvd_mul_of_dvd_left hxy _)
  · intro t₁ ht₁ t₂ ht₂ heq
    rw [coe_filter] at ht₁ ht₂
    have ht₁' := mem_Ico.1 ht₁.1
    have ht₂' := mem_Ico.1 ht₂.1
    have h1 : x₀ + M * t₁ ≡ x₀ + M * t₂ [MOD E] := heq
    have h2 : M * t₁ ≡ M * t₂ [MOD E] := Nat.ModEq.add_left_cancel' x₀ h1
    have h3 : t₁ ≡ t₂ [MOD E / Nat.gcd E M] := Nat.ModEq.cancel_left_div_gcd hE h2
    unfold Nat.ModEq at h3
    by_contra hne
    rcases lt_or_gt_of_ne hne with h | h
    · have : (t₂ - t₁) % (E / Nat.gcd E M) = 0 := Nat.sub_mod_eq_zero_of_mod_eq h3.symm
      have hlt : t₂ - t₁ < E / Nat.gcd E M := by omega
      rw [Nat.mod_eq_of_lt hlt] at this; omega
    · have : (t₁ - t₂) % (E / Nat.gcd E M) = 0 := Nat.sub_mod_eq_zero_of_mod_eq h3
      have hlt : t₁ - t₂ < E / Nat.gcd E M := by omega
      rw [Nat.mod_eq_of_lt hlt] at this; omega

/-- **General counting lemma (Formalized).** With period `p = E / gcd(E, M)`, the number of `t`
in an interval of length `n` with `E ∣ (x₀ + M t)² - d` is at most `ρ_d(E) · (n / p + 1)`.
For `E = q^w` and `q^ℓ ∥ M` (`ℓ ≤ w`) this is `ρ(q^w) · (n / q^(w-ℓ) + 1)`: the §6.3 bound. -/
theorem count_interval_le_gen (E M x₀ : ℕ) (d : ℤ) (hE : 0 < E) :
    ∀ n a : ℕ, ((Finset.Ico a (a + n)).filter
      (fun t : ℕ => (E : ℤ) ∣ ((x₀ + M * t : ℕ) : ℤ) ^ 2 - d)).card
        ≤ rho E d * (n / (E / Nat.gcd E M) + 1) := by
  have hp : 0 < E / Nat.gcd E M :=
    Nat.div_pos (Nat.gcd_le_left _ hE) (Nat.gcd_pos_of_pos_left _ hE)
  set p := E / Nat.gcd E M with hpdef
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
  intro a
  set P := fun t : ℕ => (E : ℤ) ∣ ((x₀ + M * t : ℕ) : ℤ) ^ 2 - d
  by_cases hn : n < p
  · calc ((Finset.Ico a (a + n)).filter P).card
        ≤ ((Finset.Ico a (a + p)).filter P).card := by
          apply card_le_card
          apply filter_subset_filter
          exact Ico_subset_Ico_right (by omega)
      _ ≤ rho E d := count_block_le_gen E M x₀ a d hE
      _ ≤ rho E d * (n / p + 1) := Nat.le_mul_of_pos_right _ (Nat.succ_pos _)
  · push Not at hn
    have hsplit : Finset.Ico a (a + n) = Finset.Ico a (a + p) ∪ Finset.Ico (a + p) (a + p + (n - p)) := by
      rw [show a + p + (n - p) = a + n by omega]
      exact (Ico_union_Ico_eq_Ico (by omega) (by omega)).symm
    rw [hsplit, filter_union]
    calc _ ≤ ((Finset.Ico a (a + p)).filter P).card
          + ((Finset.Ico (a + p) (a + p + (n - p))).filter P).card := card_union_le _ _
      _ ≤ rho E d + rho E d * ((n - p) / p + 1) :=
          Nat.add_le_add (count_block_le_gen E M x₀ a d hE) (ih (n - p) (by omega) (a + p))
      _ = rho E d * (n / p + 1) := by
          have : n / p = (n - p) / p + 1 := by
            rw [Nat.div_eq_sub_div hp hn]
          rw [this]; ring

/-- **Submultiplicativity of root counts (Formalized).** For coprime `a, b > 0`,
`ρ_d(ab) ≤ ρ_d(a) · ρ_d(b)` (CRT injection `y ↦ (y mod a, y mod b)`). -/
theorem rho_mul_le (a b : ℕ) (d : ℤ) (ha : 0 < a) (hb : 0 < b) (hab : Nat.Coprime a b) :
    rho (a * b) d ≤ rho a d * rho b d := by
  unfold rho
  rw [← card_product]
  apply Finset.card_le_card_of_injOn (fun y => (y % a, y % b))
  · intro y hy
    rw [coe_filter] at hy
    have key : ((a * b : ℕ) : ℤ) ∣ (y : ℤ) ^ 2 - d := hy.2
    rw [coe_product, Set.mem_prod, coe_filter, coe_filter]
    have red : ∀ c : ℕ, 0 < c → (c : ℤ) ∣ (y : ℤ) ^ 2 - d →
        (y % c < c ∧ (c : ℤ) ∣ ((y % c : ℕ) : ℤ) ^ 2 - d) := by
      intro c hc hdc
      refine ⟨Nat.mod_lt _ hc, ?_⟩
      have hxy : (c : ℤ) ∣ (y : ℤ) - ((y % c : ℕ) : ℤ) := by
        refine ⟨((y / c : ℕ) : ℤ), ?_⟩
        have h := congrArg (fun n : ℕ => (n : ℤ)) (Nat.div_add_mod y c)
        push_cast at h ⊢
        linarith
      have : ((y % c : ℕ) : ℤ) ^ 2 - d =
          ((y : ℤ) ^ 2 - d) - ((y : ℤ) - ((y % c : ℕ) : ℤ)) * ((y : ℤ) + ((y % c : ℕ) : ℤ)) := by
        ring
      rw [this]
      exact dvd_sub hdc (dvd_mul_of_dvd_left hxy _)
    have hA := red a ha (dvd_trans (by push_cast; exact dvd_mul_right _ _) key)
    have hB := red b hb (dvd_trans (by push_cast; exact dvd_mul_left _ _) key)
    exact ⟨⟨mem_range.2 hA.1, hA.2⟩, ⟨mem_range.2 hB.1, hB.2⟩⟩
  · intro y₁ hy₁ y₂ hy₂ heq
    rw [coe_filter] at hy₁ hy₂
    have h1 := mem_range.1 hy₁.1
    have h2 := mem_range.1 hy₂.1
    simp only [Prod.mk.injEq] at heq
    have hma : y₁ ≡ y₂ [MOD a] := heq.1
    have hmb : y₁ ≡ y₂ [MOD b] := heq.2
    have hm : y₁ ≡ y₂ [MOD a * b] := (Nat.modEq_and_modEq_iff_modEq_mul hab).1 ⟨hma, hmb⟩
    exact Nat.ModEq.eq_of_lt_of_lt hm h1 h2

/-- §6.3 single-prime form: for an odd prime `q`, `d ≠ 0`, the number of `t` in an interval of
length `n` with `q^w ∣ (x₀ + M t)² - d` is at most `2 q^⌊v_q(d)/2⌋ · (n / (q^w / gcd(q^w, M)) + 1)`. -/
theorem count_prime_pow_le (q : ℕ) [hq : Fact q.Prime] (hq2 : q ≠ 2) (w M x₀ : ℕ) {d : ℤ}
    (hd : d ≠ 0) (n a : ℕ) :
    ((Finset.Ico a (a + n)).filter
      (fun t : ℕ => ((q ^ w : ℕ) : ℤ) ∣ ((x₀ + M * t : ℕ) : ℤ) ^ 2 - d)).card
        ≤ 2 * q ^ (padicValInt q d / 2) * (n / (q ^ w / Nat.gcd (q ^ w) M) + 1) := by
  have hE : 0 < q ^ w := pow_pos hq.out.pos w
  refine (count_interval_le_gen (q ^ w) M x₀ d hE n a).trans ?_
  apply Nat.mul_le_mul_right
  have := sqrt_count_le_val q hq2 w hd
  unfold rho
  simpa [Nat.cast_pow] using this

/-- Roots of `y² ≡ d (mod E)` lying in the class of `x₀` modulo `g = gcd(E, M)`. -/
def rhoClass (E M x₀ : ℕ) (d : ℤ) : ℕ :=
  ((Finset.range E).filter (fun y : ℕ =>
    y % Nat.gcd E M = x₀ % Nat.gcd E M ∧ (E : ℤ) ∣ (y : ℤ) ^ 2 - d)).card

/-- Refined block lemma: a block of `E / gcd(E, M)` consecutive `t` contains at most
`rhoClass E M x₀ d` solutions (only roots in the class of `x₀` mod `gcd(E, M)` can occur). -/
theorem count_block_le_class (E M x₀ a : ℕ) (d : ℤ) (hE : 0 < E) :
    ((Finset.Ico a (a + E / Nat.gcd E M)).filter
      (fun t : ℕ => (E : ℤ) ∣ ((x₀ + M * t : ℕ) : ℤ) ^ 2 - d)).card ≤ rhoClass E M x₀ d := by
  unfold rhoClass
  apply Finset.card_le_card_of_injOn (fun t => (x₀ + M * t) % E)
  · intro t ht
    rw [coe_filter] at ht
    have key : (E : ℤ) ∣ ((x₀ + M * t : ℕ) : ℤ) ^ 2 - d := ht.2
    rw [coe_filter]
    refine ⟨mem_range.2 (Nat.mod_lt _ hE), ?_, ?_⟩
    · -- class condition
      have hgE : Nat.gcd E M ∣ E := Nat.gcd_dvd_left E M
      have hgM : Nat.gcd E M ∣ M := Nat.gcd_dvd_right E M
      show (x₀ + M * t) % E % Nat.gcd E M = x₀ % Nat.gcd E M
      rw [Nat.mod_mod_of_dvd _ hgE]
      have : M * t % Nat.gcd E M = 0 := Nat.mod_eq_zero_of_dvd (dvd_mul_of_dvd_left hgM t)
      rw [Nat.add_mod, this, add_zero, Nat.mod_mod]
    · set x := x₀ + M * t
      have hxy : (E : ℤ) ∣ (x : ℤ) - ((x % E : ℕ) : ℤ) := by
        refine ⟨((x / E : ℕ) : ℤ), ?_⟩
        have h := congrArg (fun n : ℕ => (n : ℤ)) (Nat.div_add_mod x E)
        push_cast at h ⊢
        linarith
      show (E : ℤ) ∣ ((x % E : ℕ) : ℤ) ^ 2 - d
      have : ((x % E : ℕ) : ℤ) ^ 2 - d =
          ((x : ℤ) ^ 2 - d) - ((x : ℤ) - ((x % E : ℕ) : ℤ)) * ((x : ℤ) + ((x % E : ℕ) : ℤ)) := by
        ring
      rw [this]
      exact dvd_sub key (dvd_mul_of_dvd_left hxy _)
  · intro t₁ ht₁ t₂ ht₂ heq
    rw [coe_filter] at ht₁ ht₂
    have ht₁' := mem_Ico.1 ht₁.1
    have ht₂' := mem_Ico.1 ht₂.1
    have h1 : x₀ + M * t₁ ≡ x₀ + M * t₂ [MOD E] := heq
    have h2 : M * t₁ ≡ M * t₂ [MOD E] := Nat.ModEq.add_left_cancel' x₀ h1
    have h3 : t₁ ≡ t₂ [MOD E / Nat.gcd E M] := Nat.ModEq.cancel_left_div_gcd hE h2
    unfold Nat.ModEq at h3
    by_contra hne
    rcases lt_or_gt_of_ne hne with h | h
    · have : (t₂ - t₁) % (E / Nat.gcd E M) = 0 := Nat.sub_mod_eq_zero_of_mod_eq h3.symm
      have hlt : t₂ - t₁ < E / Nat.gcd E M := by omega
      rw [Nat.mod_eq_of_lt hlt] at this; omega
    · have : (t₁ - t₂) % (E / Nat.gcd E M) = 0 := Nat.sub_mod_eq_zero_of_mod_eq h3
      have hlt : t₁ - t₂ < E / Nat.gcd E M := by omega
      rw [Nat.mod_eq_of_lt hlt] at this; omega

/-- At most `E / g` residues below `E` lie in one class modulo `g ∣ E`. -/
theorem card_class_le (E g c : ℕ) (_hg : 0 < g) (hgE : g ∣ E) :
    ((Finset.range E).filter (fun y : ℕ => y % g = c)).card ≤ E / g := by
  have : ((Finset.range E).filter (fun y : ℕ => y % g = c)).card ≤ (Finset.range (E / g)).card := by
    apply Finset.card_le_card_of_injOn (fun y => y / g)
    · intro y hy
      rw [coe_filter] at hy
      have := mem_range.1 hy.1
      simp only [coe_range, Set.mem_Iio]
      exact Nat.div_lt_div_of_lt_of_dvd hgE this
    · intro y₁ h₁ y₂ h₂ heq
      rw [coe_filter] at h₁ h₂
      have e1 := Nat.div_add_mod y₁ g
      have e2 := Nat.div_add_mod y₂ g
      simp only at heq
      rw [h₁.2] at e1; rw [h₂.2] at e2
      rw [← e1, ← e2, heq]
  simpa using this

/-- `rhoClass ≤ E / gcd(E, M)`: in a block, at most one solution per step (trivially). -/
theorem rhoClass_le (E M x₀ : ℕ) (d : ℤ) (hE : 0 < E) :
    rhoClass E M x₀ d ≤ E / Nat.gcd E M := by
  unfold rhoClass
  refine le_trans (Finset.card_le_card ?_) (card_class_le E (Nat.gcd E M) (x₀ % Nat.gcd E M)
    (Nat.gcd_pos_of_pos_left _ hE) (Nat.gcd_dvd_left E M))
  intro y hy
  rw [mem_filter] at hy ⊢
  exact ⟨hy.1, hy.2.1⟩

/-- **Refined counting lemma (Formalized).** As `count_interval_le_gen`, with `ρ_d(E)` replaced by
the number of roots in the class of `x₀` mod `gcd(E, M)`; combined with `rhoClass_le` this gives the
per-prime bound `min(ρ, q^(w-ℓ))` used in D_proof_v2 §6.3. -/
theorem count_interval_le_class (E M x₀ : ℕ) (d : ℤ) (hE : 0 < E) :
    ∀ n a : ℕ, ((Finset.Ico a (a + n)).filter
      (fun t : ℕ => (E : ℤ) ∣ ((x₀ + M * t : ℕ) : ℤ) ^ 2 - d)).card
        ≤ rhoClass E M x₀ d * (n / (E / Nat.gcd E M) + 1) := by
  have hp : 0 < E / Nat.gcd E M :=
    Nat.div_pos (Nat.gcd_le_left _ hE) (Nat.gcd_pos_of_pos_left _ hE)
  set p := E / Nat.gcd E M with hpdef
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
  intro a
  set P := fun t : ℕ => (E : ℤ) ∣ ((x₀ + M * t : ℕ) : ℤ) ^ 2 - d
  by_cases hn : n < p
  · calc ((Finset.Ico a (a + n)).filter P).card
        ≤ ((Finset.Ico a (a + p)).filter P).card := by
          apply card_le_card
          apply filter_subset_filter
          exact Ico_subset_Ico_right (by omega)
      _ ≤ rhoClass E M x₀ d := count_block_le_class E M x₀ a d hE
      _ ≤ rhoClass E M x₀ d * (n / p + 1) := Nat.le_mul_of_pos_right _ (Nat.succ_pos _)
  · push Not at hn
    have hsplit : Finset.Ico a (a + n) = Finset.Ico a (a + p) ∪ Finset.Ico (a + p) (a + p + (n - p)) := by
      rw [show a + p + (n - p) = a + n by omega]
      exact (Ico_union_Ico_eq_Ico (by omega) (by omega)).symm
    rw [hsplit, filter_union]
    calc _ ≤ ((Finset.Ico a (a + p)).filter P).card
          + ((Finset.Ico (a + p) (a + p + (n - p))).filter P).card := card_union_le _ _
      _ ≤ rhoClass E M x₀ d + rhoClass E M x₀ d * ((n - p) / p + 1) :=
          Nat.add_le_add (count_block_le_class E M x₀ a d hE) (ih (n - p) (by omega) (a + p))
      _ = rhoClass E M x₀ d * (n / p + 1) := by
          have : n / p = (n - p) / p + 1 := by
            rw [Nat.div_eq_sub_div hp hn]
          rw [this]; ring

end Erdos414
