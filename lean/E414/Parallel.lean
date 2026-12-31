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
      (∀ n : ℕ, 0 < n → n < D^((q+3)*3) → n.divisors.card < D^2) ∧
      (((D^2 : ℕ)^L : ℕ) : ℝ) * (C * ((D^(q+3) : ℕ) : ℝ)^(1-c)) < ((D^q : ℕ) : ℝ) := by
  obtain ⟨q, hq⟩ := exists_nat_gt ((2*(L:ℝ)+4)/c)
  have hqc := (div_lt_iff₀ hc).mp hq
  let e := (((q+3)*3 : ℕ) : ℝ)⁻¹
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
    have hroot : (((D^((q+3)*3) : ℕ) : ℝ))^e = D := by
      rw [Nat.cast_pow, ← Real.rpow_natCast_mul hd'.le]
      unfold e
      rw [mul_inv_cancel₀ (by positivity), Real.rpow_one]
    have hne : (n:ℝ)^e ≤ D := (Real.rpow_le_rpow (by positivity)
      (show (n:ℝ) ≤ ((D^((q+3)*3) : ℕ) : ℝ) by exact_mod_cast hnD.le) he.le).trans_eq hroot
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

/-- The entire span of the two stretches fits in the first half of one square gap. -/
def LocalRepeats (x : ℕ → ℕ) : Prop :=
  ∀ L T : ℕ, ∃ i j d N : ℕ, T ≤ i ∧ i + L < j ∧ 0 < d ∧
    N^2 < x i ∧ x (j+L) < N^2 + N ∧
    ∀ t ≤ L, x (j+t) = x (i+t) + d^2

theorem LocalRepeats.repeats {x : ℕ → ℕ} (h : LocalRepeats x) : Repeats x := by
  intro L T
  obtain ⟨i,j,d,_,hi,hj,hd,_,_,hw⟩ := h L T
  exact ⟨i,j,d,hi,hj,hd,hw⟩

set_option maxHeartbeats 800000 in
theorem local_segments (save : Saving) (divs : DivisorBound) (x : ℕ → ℕ)
    (hp : 0 < x 0) (step : ∀ i, x (i+1) = x i + (x i).divisors.card) :
    LocalRepeats x := by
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
  obtain ⟨D,q,hd,ha,hdiv,large⟩ := scales c C hc divs L (x T + 2)
  let M := D^q
  let N := D^(q+3)
  have hm : 0 < M := pow_pos hd _
  have nd : D ≤ N := by
    unfold N
    exact Nat.le_self_pow (by omega) _
  have big : 3 ≤ N := by omega
  have room : N^2 + N ≤ D^((q+3)*3) := by
    rw [pow_mul]
    change N^2 + N ≤ N^3
    nlinarith [Nat.mul_le_mul_right (N^2) big]
  have xt : x T ≤ N^2 := by nlinarith
  have grows (k : ℕ) : k < x k := by
    induction k with
    | zero => exact hp
    | succ k ih =>
      have hnext : x k < x (k+1) := mono (Nat.lt_succ_self k)
      omega
  have ex : ∃ k, N^2 < x k := ⟨N^2, grows (N^2)⟩
  let u := Nat.find ex
  have hu : N^2 < x u := Nat.find_spec ex
  have hTu : T < u := mono.lt_iff_lt.mp (xt.trans_lt hu)
  have start : x u ≤ N^2 + D^2 := by
    have hprev : x (u-1) ≤ N^2 :=
      le_of_not_gt (Nat.find_min ex (show u-1 < u by omega))
    have hs := hdiv _ (pos (u-1)) (by omega)
    have hx := step (u-1)
    rw [Nat.sub_add_cancel (show 1 ≤ u by omega)] at hx
    omega
  have cap (k : ℕ) (hk : k ≤ M*(L+1)) : x u + k*D^2 < N^2 + N := by
    have h1 : 1 ≤ M*D^2 := Nat.mul_pos hm (pow_pos hd _)
    have h2 : D^2 ≤ M*D^2 := Nat.le_mul_of_pos_left _ hm
    have bound : D^2 + k*D^2 < N := by
      calc
        _ ≤ M*D^2 + M*(L+1)*D^2 := Nat.add_le_add h2 (Nat.mul_le_mul_right _ hk)
        _ = (1 + (L+1))*(M*D^2) := by ring
        _ < D*(M*D^2) := Nat.mul_lt_mul_of_pos_right (by omega) h1
        _ = N := by unfold N M; rw [pow_add]; ring
    omega
  have walk (k : ℕ) (hk : k ≤ M*(L+1)) : x (u+k) ≤ x u + k*D^2 := by
    induction k with
    | zero => simp
    | succ k ih =>
      have hk' : k ≤ M*(L+1) := by omega
      have hi := ih hk'
      have hsmall := hdiv _ (pos (u+k)) ((hi.trans_lt (cap k hk')).trans_le room)
      rw [← Nat.add_assoc, step, Nat.succ_mul]
      omega
  let idx := fun i : ℕ => u + i*(L+1)
  have im : StrictMono idx := fun _ _ h => Nat.add_lt_add_left
    (Nat.mul_lt_mul_of_pos_right h (by omega)) _
  have above (i : ℕ) : N^2 < x (idx i) :=
    hu.trans_le (mono.monotone (Nat.le_add_right _ _))
  have inside (i : ℕ) (hi : i < M) (t : ℕ) (ht : t ≤ L) : x (idx i+t) < N^2 + N := by
    have hk := Nat.mul_le_mul_right (L+1) (show i+1 ≤ M from hi)
    rw [Nat.succ_mul] at hk
    have hle : i*(L+1)+t ≤ M*(L+1) := by omega
    unfold idx
    rw [Nat.add_assoc]
    exact (walk _ hle).trans_lt (cap _ hle)
  have shifted : StrictMono (fun i => x (idx i) - N^2) := by
    intro i j hij
    have hlow := above i
    have hlt := mono (im hij)
    change x (idx i) - N^2 < x (idx j) - N^2
    omega
  let word : ℕ → Fin L → Fin (D^2) := fun i t =>
    ⟨(x (idx i+t.val)).divisors.card % (D^2), Nat.mod_lt _ (by positivity)⟩
  obtain ⟨i,hi,j,hj,hij,hw,d,hpos,heq⟩ := colored word _ shifted
    (M := M) (N := N) (fun i hi => by
      have h : x (idx i) < N^2 + N := inside i hi 0 (by omega)
      change x (idx i) - N^2 < N
      omega)
    (hs N (by omega)) (by
      rw [Fintype.card_fun, Fintype.card_fin, Fintype.card_fin]
      exact large)
  have gap : idx i + L < idx j := by
    have hle := im.monotone (show i+1 ≤ j from hij)
    unfold idx at hle ⊢
    rw [Nat.succ_mul] at hle
    omega
  refine ⟨idx i, idx j, d, N, hTu.le.trans (Nat.le_add_right _ _), gap, hpos,
    above i, inside j hj L le_rfl, ?_⟩
  intro t ht
  induction t with
  | zero =>
    have hai := above i
    have haj := above j
    change x (idx j) - N^2 = x (idx i) - N^2 + d^2 at heq
    change x (idx j) = x (idx i) + d^2
    omega
  | succ t ih =>
    have ht' : t < L := ht
    have eq := congrArg Fin.val (congrFun hw ⟨t,ht'⟩)
    change (x (idx i+t)).divisors.card % D^2 = (x (idx j+t)).divisors.card % D^2 at eq
    rw [Nat.mod_eq_of_lt (hdiv _ (pos _) ((inside i hi t ht'.le).trans_le room)),
        Nat.mod_eq_of_lt (hdiv _ (pos _) ((inside j hj t ht'.le).trans_le room))] at eq
    rw [← Nat.add_assoc, ← Nat.add_assoc (idx i), step, step (idx i+t), ← eq, ih ht'.le]
    omega

end Erdos414.Parallel
