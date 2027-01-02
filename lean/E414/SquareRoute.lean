import E414.ShortWindow

namespace Erdos414

/-- A parity-p path through a cannot reach H without encountering
a square earlier, since every possible crossing misses H. -/
def ExcludeWindow (a p H : ℕ) : Prop :=
  ∃ S W : ℕ, a ≤ S ∧ S < H ∧ 19680*S ≤ W^4 ∧
    ∀ z : ℕ, S < z → z ≤ S+W → z%2 = p → ¬ ∃ i : ℕ, h^[i] z = H

/-- If the first i terms avoid squares, parity persists through term i. -/
theorem route_parity {a i : ℕ} (clear : ∀ j < i, ¬ IsSquare (h^[j] a)) :
    h^[i] a % 2 = a%2 := by
  induction i with
  | zero => rfl
  | succ i ih =>
    rw [Function.iterate_succ_apply',h_mod_two (clear i (by omega))]
    exact ih (fun j hj => clear j (by omega))

theorem no_first_hit {a H i : ℕ} (pos : 0 < a)
    (exclude : ExcludeWindow a (a%2) H) (hi : h^[i] a = H)
    (clear : ∀ j < i, ¬ IsSquare (h^[j] a)) : False := by
  obtain ⟨S,W,le,lt,width,miss⟩ := exclude
  obtain ⟨_,t,small,cross,rfl⟩ := lands_exists pos le
  have ti : t < i := by
    by_contra! bad
    have := (iterate_strictMono pos).monotone bad
    omega
  have bound : h^[t+1] a ≤ S+W := by
    rw [Function.iterate_succ_apply']
    exact short_landing width (iterate_pos pos t) small
  have par : h^[t+1] a % 2 = a%2 := route_parity (fun j hj => clear j (by omega))
  apply miss _ cross bound par
  exact ⟨i-(t+1),by rw [← Function.iterate_add_apply,Nat.sub_add_cancel ti,hi]⟩

/-- The target may be a square or a prescribed predecessor. -/
theorem point_of_windows {a H S W : ℕ} (pos : 0 < a)
    (le : a ≤ S) (lt : S < H) (width : 19680*S ≤ W^4)
    (earlier : ∀ m : ℕ, a ≤ m → m < H → IsSquare m → m%2 = a%2 →
      ExcludeWindow a (a%2) m)
    (capture : ∀ z : ℕ, S < z → z ≤ S+W → z%2 = a%2 → ∃ i : ℕ, h^[i] z = H) :
    ∃ i : ℕ, h^[i] a = H ∧ ∀ j < i, ¬ IsSquare (h^[j] a) := by
  have clear : ∀ j : ℕ, h^[j] a < H → ¬ IsSquare (h^[j] a) := by
    intro j
    induction j using Nat.strong_induction_on with
    | ind j ih =>
      intro small sq
      have prev : ∀ k < j, ¬ IsSquare (h^[k] a) :=
        fun k hk => ih k hk ((iterate_strictMono pos hk).trans small)
      have lower : a ≤ h^[j] a := (iterate_strictMono pos).monotone (Nat.zero_le j)
      exact no_first_hit pos (earlier _ lower small sq (route_parity prev)) rfl prev
  obtain ⟨_,t,small,cross,rfl⟩ := lands_exists pos le
  have par : h^[t+1] a % 2 = a%2 := by
    apply route_parity
    intro k hk
    exact clear k (((iterate_strictMono pos).monotone (show k ≤ t by omega)).trans_lt
      (small.trans_lt lt))
  have bound : h^[t+1] a ≤ S+W := by
    rw [Function.iterate_succ_apply']
    exact short_landing width (iterate_pos pos t) small
  obtain ⟨u,hu⟩ := capture _ cross bound par
  have hit : h^[u+(t+1)] a = H := by rw [Function.iterate_add_apply,hu]
  refine ⟨_,hit,?_⟩
  intro j hj
  exact clear j ((iterate_strictMono pos hj).trans_eq hit)

/-- An exact last step shared by a prefix of starting values. The first
window forces a common term v. The remaining tests force the next square
after v and specify its immediate predecessor. -/
theorem feeder_on_prefix {A B v n H S W : ℕ} (width₀ : 19680*A ≤ B^4)
    (join : WindowJoin A B v) (pos : 0 < v)
    (le : v ≤ S) (lt : S < n) (width : 19680*S ≤ W^4)
    (earlier : ∀ m : ℕ, v ≤ m → m < H → IsSquare m → m%2 = v%2 →
      ExcludeWindow v (v%2) m)
    (capture : ∀ z : ℕ, S < z → z ≤ S+W → z%2 = v%2 → ∃ i : ℕ, h^[i] z = n)
    (ns : ¬ IsSquare n) (step : h n = H) (sq : IsSquare H) :
    ∀ a : ℕ, 0 < a → a ≤ A → ∃ i j : ℕ, h^[i] a = v ∧ h^[i+j] a = n ∧
      h^[i+j+1] a = H ∧ IsSquare (h^[i+j+1] a) ∧
      ∀ k : ℕ, i ≤ k → k ≤ i+j → ¬ IsSquare (h^[k] a) := by
  intro a ha small
  obtain ⟨i,hi⟩ := prefix_of_window width₀ join ha small
  have bound : n < H := (lt_h (show 0 < n by omega)).trans_eq step
  obtain ⟨j,hj,clear⟩ := point_of_windows pos le lt width
    (fun m low high => earlier m low (high.trans bound)) capture
  have at_n : h^[i+j] a = n := by rw [Nat.add_comm,Function.iterate_add_apply,hi,hj]
  have at_H : h^[i+j+1] a = H := by rw [Function.iterate_succ_apply',at_n,step]
  refine ⟨i,j,hi,at_n,at_H,by rw [at_H]; exact sq,?_⟩
  intro k low high
  rcases lt_or_eq_of_le high with hlt|heq
  · have eq : h^[k-i] v = h^[k] a := by
      rw [← hi,← Function.iterate_add_apply,Nat.sub_add_cancel low]
    rw [← eq]
    exact clear _ (by omega)
  · rw [heq,at_n]
    exact ns

end Erdos414
