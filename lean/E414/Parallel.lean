import Mathlib

/-! Two upstream estimates are explicit parameters here. The isolated bridge
instantiates both with the corresponding OpenAI proofs. -/
namespace Erdos414.Parallel
open Finset

def Saving : Prop :=
  ∃ c C : ℝ, 0 < c ∧ ∀ N : ℕ, 1 ≤ N → ∀ A : Finset ℕ, A ⊆ range N →
    (∀ a ∈ A, ∀ b ∈ A, ∀ m : ℕ, 1 ≤ m → b ≠ a + m^2) →
    (A.card : ℝ) ≤ C * (N : ℝ) ^ (1-c)

def DivisorBound : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ B : ℝ, 0 < B ∧ ∀ n : ℕ, 0 < n →
    (n.divisors.card : ℝ) ≤ B * (n : ℝ) ^ ε

def Repeats (x : ℕ → ℕ) : Prop :=
  ∀ L T : ℕ, ∃ i j d : ℕ, T ≤ i ∧ i + L < j ∧ 0 < d ∧
    ∀ t ≤ L, x (j+t) = x (i+t) + d^2

/-- A finite coloring of the sampled indices. Each color class injects into
a set of values, to which the power saving applies if there is no match. -/
theorem colored {α : Type} [Fintype α] (f : ℕ → α) (y : ℕ → ℕ)
    (hy : StrictMono y) {M N : ℕ} (hr : ∀ i < M, y i < N)
    {b : ℝ} (hb : ∀ A : Finset ℕ, A ⊆ range N →
      (∀ a ∈ A, ∀ v ∈ A, ∀ m : ℕ, 1 ≤ m → v ≠ a + m^2) → (A.card : ℝ) ≤ b)
    (large : (Fintype.card α : ℝ) * b < M) :
    ∃ i < M, ∃ j < M, i < j ∧ f i = f j ∧ ∃ d : ℕ, 0 < d ∧ y j = y i + d^2 := by
  classical
  by_contra hn
  have bound (z : α) : (((range M).filter fun i => f i = z).card : ℝ) ≤ b := by
    let s := (range M).filter fun i => f i = z
    have hcard : (s.image y).card = s.card := card_image_of_injective _ hy.injective
    change (s.card : ℝ) ≤ b
    rw [← hcard]
    apply hb
    · intro v hv
      obtain ⟨i, hi, rfl⟩ := mem_image.mp hv
      exact mem_range.mpr (hr i (mem_range.mp (mem_filter.mp hi).1))
    · intro a ha v hv m hm he
      obtain ⟨i, hi, rfl⟩ := mem_image.mp ha
      obtain ⟨j, hj, rfl⟩ := mem_image.mp hv
      obtain ⟨hi, ei⟩ := mem_filter.mp hi
      obtain ⟨hj, ej⟩ := mem_filter.mp hj
      have hij : i < j := hy.lt_iff_lt.mp (by rw [he]; exact Nat.lt_add_of_pos_right (by positivity))
      exact hn ⟨i, mem_range.mp hi, j, mem_range.mp hj, hij, ei.trans ej.symm, m, hm, he⟩
  have hsum := Finset.sum_le_sum (s := univ) (fun z _ => bound z)
  have hc : M = ∑ z : α, ((range M).filter fun i => f i = z).card := by
    exact (card_range M).symm.trans (card_eq_sum_card_fiberwise (f := f) (fun _ _ => mem_univ _))
  apply large.not_ge
  calc
    (M : ℝ) = ∑ z : α, (((range M).filter fun i => f i = z).card : ℝ) := by exact_mod_cast hc
    _ ≤ ∑ _z : α, b := hsum
    _ = _ := by simp

/-- Choose D so that D^q samples dominate all D^(2L) color classes,
even though the ambient interval has length D^(q+3). -/
theorem scales (c C : ℝ) (hc : 0 < c) (divs : DivisorBound) (L a : ℕ) :
    ∃ D q : ℕ, 0 < D ∧ a + (L+1) < D ∧
      (∀ n : ℕ, 0 < n → n < D^(q+3) → n.divisors.card < D^2) ∧
      (((D^2 : ℕ)^L : ℕ) : ℝ) * (C * ((D^(q+3) : ℕ) : ℝ)^(1-c)) < ((D^q : ℕ) : ℝ) := by
  obtain ⟨q, hq⟩ := exists_nat_gt ((2*(L:ℝ)+4)/c)
  have hqc := (div_lt_iff₀ hc).mp hq
  let e := ((q:ℝ)+3)⁻¹
  have he : 0 < e := by unfold e; positivity
  obtain ⟨B, _, hB⟩ := divs e he
  obtain ⟨D, hD⟩ := exists_nat_gt (max (max B C) ((a:ℝ) + (L+1)))
  obtain ⟨hBC, ha⟩ := max_lt_iff.mp hD
  obtain ⟨hBD, hCD⟩ := max_lt_iff.mp hBC
  have had : a + (L+1) < D := by exact_mod_cast ha
  have hd : 0 < D := by omega
  have hd' : (0:ℝ) < D := by exact_mod_cast hd
  refine ⟨D, q, hd, had, ?_, ?_⟩
  · intro n hn hnD
    have hroot : (((D^(q+3) : ℕ) : ℝ))^e = D := by
      push_cast
      rw [← Real.rpow_natCast_mul hd'.le]
      simp [e, mul_inv_cancel₀ (show (q:ℝ)+3 ≠ 0 by positivity)]
    have hne : (n:ℝ)^e ≤ D := (Real.rpow_le_rpow (by positivity)
      (show (n:ℝ) ≤ ((D^(q+3) : ℕ) : ℝ) by exact_mod_cast hnD.le) he.le).trans_eq hroot
    have hh := (hB n hn).trans_lt (mul_lt_mul_of_lt_of_le_of_pos_of_nonneg hBD hne
      (by positivity) hd'.le)
    rw [← sq] at hh
    exact_mod_cast hh
  · push_cast
    have hex : (2:ℝ)*L + (1 + ((q:ℝ)+3)*(1-c)) ≤ q := by nlinarith
    calc
      ((D:ℝ)^2)^L * (C * ((D:ℝ)^(q+3))^(1-c)) <
          ((D:ℝ)^2)^L * (D * ((D:ℝ)^(q+3))^(1-c)) := by gcongr
      _ = (D:ℝ)^((2:ℝ)*L + (1 + ((q:ℝ)+3)*(1-c))) := by
        rw [Real.rpow_add hd', Real.rpow_add hd', Real.rpow_one,
          Real.rpow_mul_natCast hd'.le, Real.rpow_two]
        rw [show (q:ℝ)+3 = ((↑(q+3 : ℕ)):ℝ) by simp,
          Real.rpow_natCast_mul hd'.le]
      _ ≤ (D:ℝ)^q := by
        rw [← Real.rpow_natCast]
        exact Real.rpow_le_rpow_of_exponent_le (by exact_mod_cast hd) hex

theorem segments (save : Saving) (divs : DivisorBound) (x : ℕ → ℕ)
    (hp : 0 < x 0) (step : ∀ i, x (i+1) = x i + (x i).divisors.card) :
    Repeats x := by
  classical
  have pos (n : ℕ) : 0 < x n := by
    induction n with
    | zero => exact hp
    | succ n ih => rw [step]; omega
  have mono : StrictMono x := by
    apply strictMono_nat_of_lt_succ
    intro n
    rw [step]
    exact Nat.lt_add_of_pos_right (card_pos.mpr ⟨_, Nat.mem_divisors_self _ (pos n).ne'⟩)
  intro L T
  obtain ⟨c,C,hc,hs⟩ := save
  obtain ⟨D,q,hd,ha,hdiv,large⟩ := scales c C hc divs L (x T)
  let M := D^q
  let N := D^(q+3)
  have hm : 0 < M := pow_pos hd _
  have cap (k : ℕ) (hk : k ≤ M*(L+1)) : x T + k*D^2 < N := by
    have h1 : 1 ≤ M*D^2 := by positivity
    calc
      _ ≤ x T * (M*D^2) + M*(L+1)*D^2 := Nat.add_le_add
        (Nat.le_mul_of_pos_right _ h1) (Nat.mul_le_mul_right _ hk)
      _ = (x T + (L+1))*(M*D^2) := by ring
      _ < D*(M*D^2) := Nat.mul_lt_mul_of_pos_right ha h1
      _ = N := by unfold N M; rw [pow_add]; ring
  have walk (k : ℕ) (hk : k ≤ M*(L+1)) : x (T+k) ≤ x T + k*D^2 := by
    induction k with
    | zero => simp
    | succ k ih =>
      have hk' : k ≤ M*(L+1) := by omega
      have hi := ih hk'
      have hsmall := hdiv _ (pos (T+k)) (hi.trans_lt (cap k hk'))
      rw [← Nat.add_assoc, step, Nat.succ_mul]
      omega
  let idx := fun i : ℕ => T + i*(L+1)
  have im : StrictMono idx := fun _ _ h => Nat.add_lt_add_left
    (Nat.mul_lt_mul_of_pos_right h (by omega)) _
  have inside (i : ℕ) (hi : i < M) (t : ℕ) (ht : t ≤ L) : x (idx i+t) < N := by
    have hk := Nat.mul_le_mul_right (L+1) (show i+1 ≤ M from hi)
    rw [Nat.succ_mul] at hk
    have hle : i*(L+1)+t ≤ M*(L+1) := by omega
    unfold idx
    rw [Nat.add_assoc]
    exact (walk _ hle).trans_lt (cap _ hle)
  let word : ℕ → Fin L → Fin (D^2) := fun i t =>
    ⟨(x (idx i+t.val)).divisors.card % (D^2), Nat.mod_lt _ (by positivity)⟩
  obtain ⟨i,hi,j,hj,hij,hw,d,hpos,heq⟩ := colored word (fun i => x (idx i))
    (mono.comp im) (M := M) (N := N) (fun i hi => inside i hi 0 (by omega))
    (hs N (by unfold N; positivity)) (by
      rw [Fintype.card_fun, Fintype.card_fin, Fintype.card_fin]
      exact large)
  have gap : idx i + L < idx j := by
    have hle := im.monotone (show i+1 ≤ j from hij)
    unfold idx at *
    rw [Nat.succ_mul] at hle
    omega
  refine ⟨idx i, idx j, d, Nat.le_add_right _ _, gap, hpos, ?_⟩
  intro t ht
  induction t with
  | zero => exact heq
  | succ t ih =>
    have ht' : t < L := ht
    have eq := congrArg Fin.val (congrFun hw ⟨t,ht'⟩)
    change (x (idx i+t)).divisors.card % D^2 = (x (idx j+t)).divisors.card % D^2 at eq
    rw [Nat.mod_eq_of_lt (hdiv _ (pos _) (inside i hi t ht'.le)),
        Nat.mod_eq_of_lt (hdiv _ (pos _) (inside j hj t ht'.le))] at eq
    rw [← Nat.add_assoc, ← Nat.add_assoc (idx i), step, step (idx i+t), ih ht'.le, eq]
    omega

end Erdos414.Parallel
