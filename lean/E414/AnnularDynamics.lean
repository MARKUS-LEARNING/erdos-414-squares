import E414.Collapse
/-!
# Annular dynamics (Li's framework) and the feederless-run bridge

Li (arXiv 2606.17926) studies the orbits of `h n = n + τ n` one square annulus
`I_k = [k², (k+1)²)` at a time.

* `E k` is the set of *entry offsets* into `I_k`: `τ(k² - j) - j` for `1 ≤ j ≤ 2k-1`
  with `τ(k² - j) ≥ j`. These are the offsets where an orbit first lands after
  jumping over `k²`.
* `A k r` is the *transfer map*: walk the orbit from `k² + r` until it reaches
  `(k+1)²` or beyond, and return the overshoot.
* `W k s` is the *frontier*: `W k 0 = E k` and `W k (s+1) = A (k+s) '' W k s`.
  The collapse depth `d(k)` is the least `s` with `#(W k s) = 1`.

Main theorem (`frontier_two_le`): if the squares `k², (k+1)², …, (k+m-1)²` have no
feeders (no `n` with `h n` equal to one of them), then `#(W k s) ≥ 2` for every
`s < m`. In other words `d(k) ≥ m`.
-/

namespace Erdos414
open Finset

/-! ### Divisor-count bound: orbits never skip an annulus -/

/-- If `y < c²` then `τ(y) < 2c`. Each divisor `d` has `d < c` or `y / d < c`. -/
theorem card_divisors_lt_two_mul {y c : ℕ} (hy : y < c ^ 2) : y.divisors.card < 2 * c := by
  have hc : 1 ≤ c := by
    rcases Nat.eq_zero_or_pos c with rfl | h
    · simp at hy
    · exact h
  rcases Nat.eq_zero_or_pos y with rfl | hy0
  · simp; omega
  set S := (Finset.Ico 1 c).filter (· ∣ y) with hS
  have hsub : y.divisors ⊆ S ∪ S.image (fun e : ℕ => y / e) := by
    intro d hd
    have hdy : d ∣ y := Nat.dvd_of_mem_divisors hd
    have hd0 : 0 < d := Nat.pos_of_mem_divisors hd
    rw [Finset.mem_union]
    by_cases hdc : d < c
    · left; rw [hS, Finset.mem_filter, Finset.mem_Ico]; exact ⟨⟨hd0, hdc⟩, hdy⟩
    · right
      obtain ⟨e, he⟩ := hdy
      have he0 : 0 < e := by
        rcases Nat.eq_zero_or_pos e with rfl | h
        · simp at he; omega
        · exact h
      have hec : e < c := by
        by_contra hce
        push Not at hdc hce
        have : c * c ≤ d * e := Nat.mul_le_mul hdc hce
        rw [← he] at this; nlinarith
      rw [Finset.mem_image]
      refine ⟨e, ?_, ?_⟩
      · rw [hS, Finset.mem_filter, Finset.mem_Ico]
        exact ⟨⟨he0, hec⟩, ⟨d, by rw [he]; ring⟩⟩
      · rw [he, Nat.mul_div_cancel _ he0]
  have hScard : S.card ≤ c - 1 := by
    calc S.card ≤ (Finset.Ico 1 c).card := Finset.card_filter_le _ _
      _ = c - 1 := by simp
  calc y.divisors.card ≤ (S ∪ S.image (fun e : ℕ => y / e)).card := Finset.card_le_card hsub
    _ ≤ S.card + (S.image (fun e : ℕ => y / e)).card := Finset.card_union_le _ _
    _ ≤ S.card + S.card := Nat.add_le_add_left Finset.card_image_le _
    _ < 2 * c := by omega

/-- One `h`-step from below `c²` lands below `(c+1)²`. -/
theorem h_lt_succ_sq {y c : ℕ} (hy : y < c ^ 2) : h y < (c + 1) ^ 2 := by
  have := card_divisors_lt_two_mul hy
  unfold h
  have : (c + 1) ^ 2 = c ^ 2 + 2 * c + 1 := by ring
  omega

/-! ### Orbits move upward -/

theorem lt_h {n : ℕ} (hn : 0 < n) : n < h n := by
  unfold h
  have : 0 < n.divisors.card := Finset.card_pos.mpr ⟨1, Nat.one_mem_divisors.mpr hn.ne'⟩
  omega

theorem le_iterate_add {n : ℕ} (hn : 0 < n) (t : ℕ) : n + t ≤ h^[t] n := by
  induction t with
  | zero => simp
  | succ t ih =>
    rw [Function.iterate_succ_apply']
    have : 0 < h^[t] n := by omega
    have := lt_h this
    omega

theorem iterate_pos {n : ℕ} (hn : 0 < n) (t : ℕ) : 0 < h^[t] n :=
  lt_of_lt_of_le hn ((Nat.le_add_right n t).trans (le_iterate_add hn t))

theorem exists_exit {n : ℕ} (hn : 0 < n) (B : ℕ) : ∃ t, B ≤ h^[t] n :=
  ⟨B, (Nat.le_add_left B n).trans (le_iterate_add hn B)⟩

/-! ### First exit at or above a bound -/

open Classical in
/-- The first time the orbit of `n` reaches `B` or beyond (0 if it never does,
which only happens for `n = 0 < B`). -/
noncomputable def exitTime (n B : ℕ) : ℕ :=
  if hx : ∃ t, B ≤ h^[t] n then Nat.find hx else 0

/-- The first orbit value of `n` that is at least `B`. -/
noncomputable def exitVal (n B : ℕ) : ℕ := h^[exitTime n B] n

theorem exitTime_spec {n : ℕ} (hn : 0 < n) (B : ℕ) : B ≤ exitVal n B := by
  classical
  unfold exitVal exitTime
  rw [dif_pos (exists_exit hn B)]
  exact Nat.find_spec (exists_exit hn B)

theorem lt_of_lt_exitTime {n B t : ℕ} (hn : 0 < n) (ht : t < exitTime n B) : h^[t] n < B := by
  classical
  unfold exitTime at ht
  rw [dif_pos (exists_exit hn B)] at ht
  have := Nat.find_min (exists_exit hn B) ht
  omega

theorem exitTime_le {n B t : ℕ} (hn : 0 < n) (ht : B ≤ h^[t] n) : exitTime n B ≤ t := by
  classical
  unfold exitTime
  rw [dif_pos (exists_exit hn B)]
  exact Nat.find_min' _ ht

theorem exitVal_of_le {n B : ℕ} (hn : 0 < n) (hB : B ≤ n) : exitVal n B = n := by
  have : exitTime n B = 0 := by
    have := exitTime_le (t := 0) hn (by simpa using hB)
    omega
  unfold exitVal; rw [this]; rfl

/-- Exiting past `B` and then past `B' ≥ B` is the same as exiting past `B'`. -/
theorem exitVal_trans {n B B' : ℕ} (hn : 0 < n) (hBB : B ≤ B') :
    exitVal (exitVal n B) B' = exitVal n B' := by
  set t0 := exitTime n B with ht0
  have hp : 0 < h^[t0] n := iterate_pos hn t0
  have hge : t0 ≤ exitTime n B' := by
    by_contra hlt
    push Not at hlt
    have h1 := lt_of_lt_exitTime (B := B) hn hlt
    have h2 := exitTime_spec hn B'
    unfold exitVal at h2
    omega
  obtain ⟨u, hu⟩ := Nat.exists_eq_add_of_le hge
  have key : exitTime (h^[t0] n) B' = u := by
    apply le_antisymm
    · apply exitTime_le hp
      rw [← Function.iterate_add_apply, Nat.add_comm, ← hu]
      exact exitTime_spec hn B'
    · by_contra hlt
      push Not at hlt
      have h3 : B' ≤ h^[exitTime (h^[t0] n) B'] (h^[t0] n) := exitTime_spec hp B'
      rw [← Function.iterate_add_apply] at h3
      have h4 := exitTime_le hn h3
      omega
  show h^[exitTime (h^[t0] n) B'] (h^[t0] n) = h^[exitTime n B'] n
  rw [key, ← Function.iterate_add_apply, Nat.add_comm, ← hu]

/-- An exit past `c²`, started below `(c+1)²`, is below `(c+1)²` (no annulus is skipped). -/
theorem exitVal_lt {n c : ℕ} (hn : 0 < n) (hnc : n < (c + 1) ^ 2) :
    exitVal n (c ^ 2) < (c + 1) ^ 2 := by
  rcases Nat.eq_zero_or_pos (exitTime n (c ^ 2)) with h0 | hpos
  · unfold exitVal; rw [h0]; exact hnc
  · obtain ⟨t, ht⟩ := Nat.exists_eq_add_of_lt hpos
    have hlt : h^[t] n < c ^ 2 := lt_of_lt_exitTime hn (by omega)
    unfold exitVal
    rw [ht, Nat.zero_add, Function.iterate_succ_apply']
    exact h_lt_succ_sq hlt

/-- `exitVal n B` is a value on the orbit of `n`. -/
theorem exitVal_eq_iterate (n B : ℕ) : ∃ t, exitVal n B = h^[t] n := ⟨_, rfl⟩

/-! ### Li's sets -/

/-- Entry offsets into the annulus `I_k`. -/
def E (k : ℕ) : Finset ℕ :=
  ((Finset.Icc 1 (2 * k - 1)).filter (fun j => j ≤ (k ^ 2 - j).divisors.card)).image
    (fun j => (k ^ 2 - j).divisors.card - j)

/-- Li's transfer map `A_k`: overshoot past `(k+1)²` of the orbit started at `k² + r`. -/
noncomputable def A (k r : ℕ) : ℕ := exitVal (k ^ 2 + r) ((k + 1) ^ 2) - (k + 1) ^ 2

/-- Frontier `W_{k,s}`: `W k 0 = E k`, `W k (s+1) = A (k+s) '' W k s`. -/
noncomputable def W (k : ℕ) : ℕ → Finset ℕ
  | 0 => E k
  | s + 1 => (W k s).image (A (k + s))

/-- The entry offset of `x = k² - j` lies in `E k`, and equals `h x - k²`. -/
theorem mem_E {k j : ℕ} (hj1 : 1 ≤ j) (hj2 : j ≤ 2 * k - 1) (hjk : j ≤ k ^ 2)
    (hτ : j ≤ (k ^ 2 - j).divisors.card) :
    h (k ^ 2 - j) - k ^ 2 ∈ E k ∧ k ^ 2 ≤ h (k ^ 2 - j) := by
  have hval : h (k ^ 2 - j) - k ^ 2 = (k ^ 2 - j).divisors.card - j := by unfold h; omega
  refine ⟨?_, by unfold h; omega⟩
  rw [hval]
  unfold E
  rw [Finset.mem_image]
  exact ⟨j, by rw [Finset.mem_filter, Finset.mem_Icc]; exact ⟨⟨hj1, hj2⟩, hτ⟩, rfl⟩

/-- Tracking one orbit through the frontier: if `k² ≤ h x` then for every `s` the frontier
`W k s` contains the overshoot of the orbit of `h x` past `(k+s)²`. -/
theorem track {k x : ℕ} (hx : 0 < x) (hk : k ^ 2 ≤ h x) (hmem : h x - k ^ 2 ∈ E k) :
    ∀ s, exitVal (h x) ((k + s) ^ 2) - (k + s) ^ 2 ∈ W k s := by
  have hhx : 0 < h x := lt_of_lt_of_le hx (le_h x)
  intro s
  induction s with
  | zero =>
    show exitVal (h x) ((k + 0) ^ 2) - (k + 0) ^ 2 ∈ E k
    rw [Nat.add_zero, exitVal_of_le hhx hk]; exact hmem
  | succ s ih =>
    show _ ∈ (W k s).image (A (k + s))
    rw [Finset.mem_image]
    refine ⟨_, ih, ?_⟩
    unfold A
    have hge := exitTime_spec hhx ((k + s) ^ 2)
    have hpos : 0 < exitVal (h x) ((k + s) ^ 2) :=
      lt_of_lt_of_le hhx (by
        obtain ⟨t, ht⟩ := exitVal_eq_iterate (h x) ((k + s) ^ 2)
        rw [ht]; exact (Nat.le_add_right _ _).trans (le_iterate_add hhx t))
    rw [Nat.add_sub_cancel' hge, show k + (s + 1) = k + s + 1 by omega,
      exitVal_trans (B' := (k + s + 1) ^ 2) hhx (Nat.pow_le_pow_left (by omega) 2)]

/-! ### The bridge -/

theorem not_isSquare_sq_sub {k j : ℕ} (hk : 2 ≤ k) (hj1 : 1 ≤ j) (hj2 : j ≤ 2) :
    ¬ IsSquare (k ^ 2 - j) := by
  rintro ⟨c, hc⟩
  obtain ⟨k', rfl⟩ := Nat.exists_eq_add_of_le hk
  have e : (2 + k') ^ 2 = k' * k' + 4 * k' + 4 := by ring
  rw [e] at hc
  have hcj : c * c + j = k' * k' + 4 * k' + 4 := by omega
  rcases Nat.lt_or_ge c (k' + 2) with h1 | h1
  · have : c ≤ k' + 1 := by omega
    have : c * c ≤ (k' + 1) * (k' + 1) := Nat.mul_le_mul this this
    nlinarith
  · have : (k' + 2) * (k' + 2) ≤ c * c := Nat.mul_le_mul h1 h1
    nlinarith

/-- **Feederless run ⇒ depth.** If none of the squares `k², …, (k+m-1)²` is a value of `h`,
then for every `s < m` the frontier `W k s` has at least two elements, so the collapse
depth satisfies `d(k) ≥ m`. -/
theorem frontier_two_le {k m : ℕ} (hk : 2 ≤ k)
    (hfeed : ∀ n i, i < m → h n ≠ (k + i) ^ 2) :
    ∀ s, s < m → 2 ≤ (W k s).card := by
  intro s hs
  have hk2 : 4 ≤ k ^ 2 := by nlinarith
  -- the two tracked starting points
  have hx1 : 0 < k ^ 2 - 1 := by omega
  have hx2 : 0 < k ^ 2 - 2 := by omega
  have hτ1 : 1 ≤ (k ^ 2 - 1).divisors.card :=
    Finset.card_pos.mpr ⟨1, Nat.one_mem_divisors.mpr hx1.ne'⟩
  have hτ2 : 2 ≤ (k ^ 2 - 2).divisors.card := by
    have hne : (1 : ℕ) ≠ k ^ 2 - 2 := by omega
    have hsub : ({1, k ^ 2 - 2} : Finset ℕ) ⊆ (k ^ 2 - 2).divisors := by
      intro d hd
      simp only [Finset.mem_insert, Finset.mem_singleton] at hd
      rcases hd with rfl | rfl
      · exact Nat.one_mem_divisors.mpr hx2.ne'
      · exact Nat.mem_divisors_self _ hx2.ne'
    have := Finset.card_le_card hsub
    rw [Finset.card_pair hne] at this; exact this
  obtain ⟨m1, k1⟩ := mem_E (k := k) (j := 1) le_rfl (by omega) (by omega) hτ1
  obtain ⟨m2, k2⟩ := mem_E (k := k) (j := 2) (by omega) (by omega) (by omega) hτ2
  have w1 := track hx1 k1 m1 s
  have w2 := track hx2 k2 m2 s
  -- the two frontier elements are different
  suffices hne : exitVal (h (k ^ 2 - 1)) ((k + s) ^ 2) - (k + s) ^ 2 ≠
      exitVal (h (k ^ 2 - 2)) ((k + s) ^ 2) - (k + s) ^ 2 by
    have hsub : ({_, _} : Finset ℕ) ⊆ W k s := Finset.insert_subset w1 (Finset.singleton_subset_iff.mpr w2)
    have := Finset.card_le_card hsub
    rwa [Finset.card_pair hne] at this
  intro heq
  have hp1 : 0 < h (k ^ 2 - 1) := lt_of_lt_of_le hx1 (le_h _)
  have hp2 : 0 < h (k ^ 2 - 2) := lt_of_lt_of_le hx2 (le_h _)
  have g1 := exitTime_spec hp1 ((k + s) ^ 2)
  have g2 := exitTime_spec hp2 ((k + s) ^ 2)
  have heq' : exitVal (h (k ^ 2 - 1)) ((k + s) ^ 2) = exitVal (h (k ^ 2 - 2)) ((k + s) ^ 2) := by
    omega
  -- both values stay below (k+m)²
  have hlt1 : h (k ^ 2 - 1) < (k + s + 1) ^ 2 := by
    have := h_lt_succ_sq (c := k) (y := k ^ 2 - 1) (by omega)
    have : (k + 1) ^ 2 ≤ (k + s + 1) ^ 2 := Nat.pow_le_pow_left (by omega) 2
    omega
  have hB1 : exitVal (h (k ^ 2 - 1)) ((k + s) ^ 2) < (k + m) ^ 2 := by
    have := exitVal_lt hp1 hlt1
    have : (k + s + 1) ^ 2 ≤ (k + m) ^ 2 := Nat.pow_le_pow_left (by omega) 2
    omega
  -- window [k²-2, (k+m)²) has no square values of h
  have hwin : ∀ n, k ^ 2 - 2 ≤ h n → h n < (k + m) ^ 2 → ¬ IsSquare (h n) := by
    intro n hA hB ⟨c, hc⟩
    rw [hc] at hA hB
    have hck : k ≤ c := by
      by_contra hlt; push Not at hlt
      have : c ≤ k - 1 := by omega
      have h1 : c * c ≤ (k - 1) * (k - 1) := Nat.mul_le_mul this this
      obtain ⟨k', rfl⟩ := Nat.exists_eq_add_of_le hk
      have : (2 + k' - 1) = k' + 1 := by omega
      rw [this] at h1
      have e : (2 + k') ^ 2 = k' * k' + 4 * k' + 4 := by ring
      rw [e] at hA
      have : k' * k' + 4 * k' + 2 ≤ c * c := by omega
      nlinarith
    have hcm : c < k + m := by
      by_contra hge; push Not at hge
      have : (k + m) * (k + m) ≤ c * c := Nat.mul_le_mul hge hge
      rw [sq] at hB
      omega
    exact hfeed n (c - k) (by omega) (by rw [hc, show k + (c - k) = c by omega, sq])
  obtain ⟨t1, ht1⟩ := exitVal_eq_iterate (h (k ^ 2 - 1)) ((k + s) ^ 2)
  obtain ⟨t2, ht2⟩ := exitVal_eq_iterate (h (k ^ 2 - 2)) ((k + s) ^ 2)
  rw [← Function.iterate_succ_apply] at ht1 ht2
  have := no_merge hwin (by omega) le_rfl (not_isSquare_sq_sub hk le_rfl (by norm_num))
    (not_isSquare_sq_sub hk (by norm_num) le_rfl) (by omega) (t1 + 1) (t2 + 1)
    (by rw [← ht1]; exact hB1)
  exact this (by rw [← ht1, ← ht2]; exact heq')

end Erdos414
