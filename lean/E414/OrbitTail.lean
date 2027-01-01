import E414.Worlds

/-! Exact reductions for square recurrence and universal coalescence.
All recurrence statements use unbounded step indices. -/
namespace Erdos414

def Meets (a b : ℕ) : Prop := ∃ i j : ℕ, h^[i] a = h^[j] b

def SquareRecurs (a : ℕ) : Prop := ∀ N : ℕ, ∃ i ≥ N, IsSquare (h^[i] a)

def OddHits : Prop := ∀ m : ℕ, m % 2 = 1 → ∃ i : ℕ, IsSquare (h^[i] m)

def AllMeet : Prop := ∀ a b : ℕ, 0 < a → 0 < b → Meets a b

theorem square_flips {n : ℕ} (hn : 0 < n) (hs : IsSquare n) :
    h n % 2 ≠ n % 2 := by
  obtain ⟨r, rfl⟩ := hs
  have hr : 0 < r := Nat.pos_of_ne_zero (by intro e; simp [e] at hn)
  obtain ⟨u, hu⟩ := odd_card_divisors_sq hr
  rw [pow_two] at hu
  unfold h
  omega

theorem shadow_avoiding {m : ℕ} (hm : m % 2 = 1)
    (hn : ∀ i : ℕ, ¬ IsSquare (h^[i] m)) (t : ℕ) :
    h^[t] (2*m) = 2 * h^[t] m := by
  induction t with
  | zero => rfl
  | succ t ih =>
    rw [Function.iterate_succ_apply', Function.iterate_succ_apply', ih]
    have hp := orbit_parity_const m hn t
    exact h_two_mul (show Odd (h^[t] m) from ⟨h^[t] m / 2, by omega⟩)

/-- A single odd orbit missing all squares gives a specific disjoint pair. -/
theorem odd_hit_of_double_meets {m : ℕ} (hm : m % 2 = 1) (H : Meets m (2*m)) :
    ∃ i : ℕ, IsSquare (h^[i] m) := by
  by_contra hn
  push Not at hn
  obtain ⟨i, j, he⟩ := H
  rw [shadow_avoiding hm hn j] at he
  have hp := orbit_parity_const m hn i
  omega

theorem odd_hits_of_all_meet (H : AllMeet) : OddHits := by
  intro m hm
  exact odd_hit_of_double_meets hm (H m (2*m) (by omega) (by omega))

/-- A first square on an odd orbit sends the doubled orbit into 0 mod 4. -/
theorem double_reaches_four {m : ℕ} (hm : m % 2 = 1)
    (H : ∃ i : ℕ, IsSquare (h^[i] m)) : ∃ j : ℕ, h^[j] (2*m) % 4 = 0 := by
  obtain ⟨i, hi⟩ := H
  induction i generalizing m with
  | zero =>
    change IsSquare m at hi
    have hp := square_flips (by omega : 0 < m) hi
    refine ⟨1, ?_⟩
    rw [Function.iterate_one, h_two_mul (show Odd m from ⟨m/2, by omega⟩)]
    omega
  | succ i ih =>
    by_cases hs : IsSquare m
    · have hp := square_flips (by omega : 0 < m) hs
      refine ⟨1, ?_⟩
      rw [Function.iterate_one, h_two_mul (show Odd m from ⟨m/2, by omega⟩)]
      omega
    rw [Function.iterate_succ_apply] at hi
    obtain ⟨j, hj⟩ := ih ((h_mod_two hs).trans hm) hi
    refine ⟨j+1, ?_⟩
    rw [Function.iterate_succ_apply, h_two_mul (show Odd m from ⟨m/2, by omega⟩)]
    exact hj

theorem odd_hit_iff_double_reaches_four {m : ℕ} (hm : m % 2 = 1) :
    (∃ i : ℕ, IsSquare (h^[i] m)) ↔ ∃ j : ℕ, h^[j] (2*m) % 4 = 0 := by
  refine ⟨double_reaches_four hm, ?_⟩
  rintro ⟨j, hj⟩
  by_contra hn
  push Not at hn
  rw [shadow_avoiding hm hn j] at hj
  have hp := orbit_parity_const m hn j
  omega

theorem reaches_four_of_odd_hits (H : OddHits) (a : ℕ) :
    ∃ j : ℕ, h^[j] a % 4 = 0 := by
  have he : ∀ b : ℕ, b % 2 = 0 → ∃ j : ℕ, h^[j] b % 4 = 0 := by
    intro b hb
    by_cases hz : b % 4 = 0
    · exact ⟨0, hz⟩
    have hm : (b/2) % 2 = 1 := by omega
    have hh := double_reaches_four hm (H _ hm)
    rwa [show 2*(b/2) = b by omega] at hh
  by_cases ha : a % 2 = 0
  · exact he a ha
  obtain ⟨i, hi⟩ := H a (by omega)
  by_cases hi' : h^[i] a % 2 = 0
  · obtain ⟨j, hj⟩ := he _ hi'
    exact ⟨j+i, by rw [Function.iterate_add_apply]; exact hj⟩
  have hf := square_flips (iterate_pos (by omega : 0 < a) i) hi
  obtain ⟨j, hj⟩ := he (h (h^[i] a)) (by omega)
  exact ⟨j+(i+1), by rw [Function.iterate_add_apply, Function.iterate_succ_apply']; exact hj⟩

/-- The second condition involves only the original map on starts divisible by four. -/
theorem all_meet_iff_four :
    AllMeet ↔ OddHits ∧
      ∀ a b : ℕ, 0 < a → 0 < b → a % 4 = 0 → b % 4 = 0 → Meets a b := by
  refine ⟨fun H => ⟨odd_hits_of_all_meet H, fun a b ha hb _ _ => H a b ha hb⟩, ?_⟩
  rintro ⟨H, H4⟩ a b ha hb
  obtain ⟨i, hi⟩ := reaches_four_of_odd_hits H a
  obtain ⟨j, hj⟩ := reaches_four_of_odd_hits H b
  obtain ⟨u, v, huv⟩ := H4 _ _ (iterate_pos ha i) (iterate_pos hb j) hi hj
  exact ⟨u+i, v+j, by rw [Function.iterate_add_apply, Function.iterate_add_apply]; exact huv⟩

/-- Every tail contains an odd point. A square in an even tail forces this at the next step. -/
theorem late_odd_of_recurs {a : ℕ} (ha : 0 < a) (H : SquareRecurs a) (N : ℕ) :
    ∃ i ≥ N, h^[i] a % 2 = 1 := by
  obtain ⟨i, hi, hs⟩ := H N
  by_cases hp : h^[i] a % 2 = 1
  · exact ⟨i, hi, hp⟩
  have hf := square_flips (iterate_pos ha i) hs
  exact ⟨i+1, by omega, by rw [Function.iterate_succ_apply']; omega⟩

/-- A criterion for one fixed orbit, with no coalescence hypothesis. -/
theorem recurs_iff_late_shadow {a : ℕ} (ha : 0 < a) :
    SquareRecurs a ↔ ∀ N : ℕ, ∃ i ≥ N, h^[i] a % 2 = 1 ∧
      ∃ j : ℕ, h^[j] (2 * h^[i] a) % 4 = 0 := by
  constructor
  · intro H N
    obtain ⟨i, hi, hp⟩ := late_odd_of_recurs ha H N
    obtain ⟨k, hk, hs⟩ := H i
    refine ⟨i, hi, hp, double_reaches_four hp ⟨k-i, ?_⟩⟩
    rwa [← Function.iterate_add_apply, Nat.sub_add_cancel hk]
  · intro H N
    obtain ⟨i, hi, hp, he⟩ := H N
    obtain ⟨j, hj⟩ := (odd_hit_iff_double_reaches_four hp).mpr he
    exact ⟨j+i, by omega, by rw [Function.iterate_add_apply]; exact hj⟩

theorem recurs_iff_late_odd_of_odd_hits {a : ℕ} (ha : 0 < a) (H : OddHits) :
    SquareRecurs a ↔ ∀ N : ℕ, ∃ i ≥ N, h^[i] a % 2 = 1 := by
  refine ⟨late_odd_of_recurs ha, ?_⟩
  intro Ho
  apply (recurs_iff_late_shadow ha).mpr
  intro N
  obtain ⟨i, hi, hp⟩ := Ho N
  exact ⟨i, hi, hp, double_reaches_four hp (H _ hp)⟩

/-- Before any even endpoint of an odd-start path there is an odd square.
Its double lies on the synchronized path from twice the start. -/
theorem square_before_even {m d : ℕ} (hm : m % 2 = 1)
    (he : h^[d] m % 2 = 0) :
    ∃ t < d, IsSquare (h^[t] m) ∧ h^[t] m % 2 = 1 ∧
      h^[t] (2*m) = 2 * h^[t] m := by
  induction d generalizing m with
  | zero =>
    change m % 2 = 0 at he
    omega
  | succ d ih =>
    by_cases hs : IsSquare m
    · exact ⟨0, Nat.succ_pos _, hs, hm, rfl⟩
    rw [Function.iterate_succ_apply] at he
    obtain ⟨t, ht, hsq, hp, hsync⟩ := ih ((h_mod_two hs).trans hm) he
    refine ⟨t+1, by omega, ?_⟩
    rw [Function.iterate_succ_apply, Function.iterate_succ_apply,
        h_two_mul (show Odd m from ⟨m/2, by omega⟩)]
    exact ⟨hsq, hp, hsync⟩

/-- When an odd orbit point m reappears doubled, an odd square y in
[m,2m) also reappears doubled on the same orbit. -/
theorem paired_square_of_pair {a i j : ℕ} (ha : 0 < a)
    (hp : h^[i] a % 2 = 1) (hd : h^[j] a = 2 * h^[i] a) :
    ∃ k, i ≤ k ∧ k < j ∧ IsSquare (h^[k] a) ∧ h^[k] a % 2 = 1 ∧
      ∃ l : ℕ, h^[l] a = 2 * h^[k] a := by
  have hij : i < j := by
    by_contra! hn
    have hh : h^[j] a ≤ h^[i] a := (iterate_strictMono ha).monotone hn
    omega
  have he : h^[j-i] (h^[i] a) % 2 = 0 := by
    rw [← Function.iterate_add_apply, Nat.sub_add_cancel hij.le, hd]
    omega
  obtain ⟨t, ht, hsq, hodd, heq⟩ := square_before_even hp he
  refine ⟨t+i, by omega, by omega, ?_, ?_, t+j, ?_⟩
  · rw [Function.iterate_add_apply]
    exact hsq
  · rw [Function.iterate_add_apply]
    exact hodd
  · rw [Function.iterate_add_apply, Function.iterate_add_apply, hd]
    exact heq

theorem recurs_of_late_pairs {a : ℕ} (ha : 0 < a)
    (H : ∀ N : ℕ, ∃ i ≥ N, h^[i] a % 2 = 1 ∧
      ∃ j : ℕ, h^[j] a = 2 * h^[i] a) : SquareRecurs a := by
  intro N
  obtain ⟨i, hi, hp, j, hd⟩ := H N
  obtain ⟨k, hk, _, hs, _⟩ := paired_square_of_pair ha hp hd
  exact ⟨k, hi.trans hk, hs⟩

/-- An even point common to two trajectories transfers an ensuing
odd observation on the second trajectory to an even-square hit on
the first. The square occurs before the odd observation. -/
theorem even_square_of_shared_path {a b i j d : ℕ}
    (heq : h^[i] a = h^[j] b) (he : h^[i] a % 2 = 0)
    (ho : h^[d] (h^[j] b) % 2 = 1) :
    ∃ t < d, IsSquare (h^[t+i] a) ∧ h^[t+i] a % 2 = 0 := by
  rw [← heq] at ho
  suffices aux : ∀ m n : ℕ, m % 2 = 0 → h^[n] m % 2 = 1 →
      ∃ t < n, IsSquare (h^[t] m) ∧ h^[t] m % 2 = 0 by
    obtain ⟨t, ht, hs, hp⟩ := aux _ d he ho
    exact ⟨t, ht, by rw [Function.iterate_add_apply]; exact hs,
      by rw [Function.iterate_add_apply]; exact hp⟩
  intro m n
  induction n generalizing m with
  | zero =>
    intro h0 h1
    change m % 2 = 1 at h1
    omega
  | succ n ih =>
    intro h0 h1
    by_cases hs : IsSquare m
    · exact ⟨0, Nat.succ_pos _, hs, h0⟩
    rw [Function.iterate_succ_apply] at h1
    obtain ⟨t, ht, hsq, hp⟩ := ih _ ((h_mod_two hs).trans h0) h1
    exact ⟨t+1, by omega, by rw [Function.iterate_succ_apply]; exact hsq,
      by rw [Function.iterate_succ_apply]; exact hp⟩

end Erdos414
