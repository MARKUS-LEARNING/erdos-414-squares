import E414.Parallel
import E414.OrbitTail

namespace Erdos414
open Parallel

theorem local_parallel_orbit (save : Saving) (divs : DivisorBound) {a : ℕ} (ha : 0 < a) :
    LocalRepeats (fun i => h^[i] a) := by
  refine local_segments save divs (fun i => h^[i] a) ha ?_
  intro i
  rw [Function.iterate_succ_apply']
  <;> rfl

theorem parallel_orbit (save : Saving) (divs : DivisorBound) {a : ℕ} (ha : 0 < a) :
    Repeats (fun i => h^[i] a) :=
  (local_parallel_orbit save divs ha).repeats

/-- No square or doubled pair can lie anywhere in the indicated window. -/
theorem window_excludes {N u v : ℕ} (hu : N^2 < u) (hv : v < N^2 + N) (huv : u ≤ v) :
    ¬ IsSquare u ∧ v < 2*u := by
  constructor
  · rintro ⟨r, hr⟩
    have hnr : N < r := by
      by_contra! hn
      nlinarith
    have hsq := Nat.pow_le_pow_left (show N+1 ≤ r from hnr) 2
    nlinarith
  · nlinarith [Nat.le_self_pow (by decide : (2:ℕ) ≠ 0) N]

/-- An odd displacement would cross a square by parity. -/
theorem recurs_of_late_odd_gaps {a : ℕ}
    (H : ∀ T : ℕ, ∃ i j d : ℕ, T ≤ i ∧ i < j ∧ Odd d ∧
      h^[j] a = h^[i] a + d^2) : SquareRecurs a := by
  intro T
  obtain ⟨i,j,d,hi,hij,hd,he⟩ := H T
  by_contra hn
  have avoid : ∀ k : ℕ, ¬ IsSquare (h^[k] (h^[i] a)) := by
    intro k hk
    rw [← Function.iterate_add_apply] at hk
    exact hn ⟨k+i, by omega, hk⟩
  have hpar := orbit_parity_const _ avoid (j-i)
  rw [← Function.iterate_add_apply, Nat.sub_add_cancel hij.le, he] at hpar
  obtain ⟨s, hs⟩ := hd.pow (n := 2)
  omega

end Erdos414
