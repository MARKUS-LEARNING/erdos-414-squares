import E414.EdgeLoss

namespace Erdos414

/-- A start in parity p misses both n and every square through n. -/
def Bypass (p n x : ℕ) : Prop := NoSquareBy p n x ∧ Miss n x

/-- The test ends at n. The outgoing step from n is not charged. -/
def Qualified (p L n : ℕ) : Prop := L + loss (Bypass p n) L n < n

theorem qualified_forces {p L n x : ℕ} (q : Qualified p L n)
    (pos : 0 < x) (le : x ≤ L) (par : x%2 = p) :
    (∃ i : ℕ, h^[i] x ≤ n ∧ IsSquare (h^[i] x)) ∨ ∃ j : ℕ, h^[j] x = n := by
  have step : ∀ y, 0 < y → y < n → Bypass p n y → Bypass p n (h y) := by
    rintro y _ lt ⟨⟨hy,avoid⟩,miss⟩
    have ns : ¬ IsSquare y := fun hs => avoid ⟨0,lt.le,hs⟩
    refine ⟨⟨(h_mod_two ns).trans hy,?_⟩,?_⟩
    · rintro ⟨i,hi⟩
      exact avoid ⟨i+1,by rw [Function.iterate_succ_apply]; exact hi⟩
    · rintro ⟨i,hi⟩
      exact miss ⟨i+1,by rw [Function.iterate_succ_apply]; exact hi⟩
  apply Classical.byContradiction
  intro hn
  rw [not_or] at hn
  exact loss_excludes step q pos le ⟨⟨par,hn.1⟩,
    hn.2⟩

private theorem reaches_qualified {L n H : ℕ} (pos : 0 < L)
    (gap : ∀ x, L ≤ x → x < H → ¬ IsSquare x)
    (q : Qualified (L%2) L n) (lt : n < H) : ∃ i : ℕ, h^[i] L = n := by
  rcases qualified_forces q pos le_rfl rfl with ⟨i,le,sq⟩ | hit
  · have inc : L ≤ h^[i] L := (iterate_strictMono pos).monotone (Nat.zero_le i)
    exact (gap _ inc (le.trans_lt lt) sq).elim
  exact hit

/-- In a square-free interval two qualifying points cannot both take
the last step to or beyond the same height H. -/
theorem qualified_exit_unique {L n m H : ℕ} (pos : 0 < L)
    (gap : ∀ x, L ≤ x → x < H → ¬ IsSquare x)
    (qn : Qualified (L%2) L n) (nlo : n < H) (nhi : H ≤ h n)
    (qm : Qualified (L%2) L m) (mlo : m < H) (mhi : H ≤ h m) : n = m := by
  obtain ⟨i,hi⟩ := reaches_qualified pos gap qn nlo
  obtain ⟨j,hj⟩ := reaches_qualified pos gap qm mlo
  rcases lt_trichotomy i j with lt | eq | gt
  · have le : h^[i+1] L ≤ h^[j] L := (iterate_strictMono pos).monotone lt
    rw [Function.iterate_succ_apply',hi,hj] at le
    omega
  · rw [← hi,← hj,eq]
  · have le : h^[j+1] L ≤ h^[i] L := (iterate_strictMono pos).monotone gt
    rw [Function.iterate_succ_apply',hj,hi] at le
    omega

theorem odd_hits_of_qualified_feeders
    (g : ∀ B : ℕ, ∃ L n : ℕ, B ≤ L ∧ Qualified 1 L n ∧ IsSquare (h n)) :
    OddHits := by
  intro a ha
  obtain ⟨L,n,le,q,sq⟩ := g a
  rcases qualified_forces q (by omega : 0 < a) le ha with ⟨i,_,hs⟩ | ⟨j,hj⟩
  · exact ⟨i,hs⟩
  · exact ⟨j+1,by rw [Function.iterate_succ_apply',hj]; exact sq⟩

end Erdos414
