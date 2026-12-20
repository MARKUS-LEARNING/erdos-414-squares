import E414.Highway
/-!
# Feeders of squares have even offset

A *feeder* of `j²` is an `n` with `h n = n + τ n = j²`; its *offset* is `d = j² - n = τ n`.
`feeder_not_isSquare`: a feeder is never a perfect square, so its offset `τ n` is even.
Holds for every `j` (no size threshold).
-/

namespace Erdos414
open Finset

/-- `τ(u²) ≤ 2u - 1`: divisors below `u` pair with divisors above `u`, plus `u` itself. -/
theorem card_divisors_sq_le {u : ℕ} (hu : 0 < u) : (u * u).divisors.card ≤ 2 * u - 1 := by
  classical
  have huu : 0 < u * u := Nat.mul_pos hu hu
  rw [card_divisors_eq (u * u) huu]
  have hA : ((u * u).divisors.filter (fun d => d * d < u * u)).card ≤ u - 1 := by
    calc ((u * u).divisors.filter (fun d => d * d < u * u)).card ≤ (Finset.Ico 1 u).card := by
          apply Finset.card_le_card
          intro d hd
          rw [Finset.mem_filter] at hd
          rw [Finset.mem_Ico]
          exact ⟨Nat.pos_of_mem_divisors hd.1, Nat.mul_self_lt_mul_self_iff.mp hd.2⟩
      _ = u - 1 := by simp
  have hC : ((u * u).divisors.filter (fun d => d * d = u * u)).card ≤ 1 := by
    calc ((u * u).divisors.filter (fun d => d * d = u * u)).card ≤ ({u} : Finset ℕ).card := by
          apply Finset.card_le_card
          intro d hd
          rw [Finset.mem_filter] at hd
          rw [Finset.mem_singleton]
          exact Nat.mul_self_inj.mp hd.2
      _ = 1 := by simp
  omega

/-- **A feeder of a square is not a square.** If `h n = j²` with `n ≥ 1`, then `n` is not a
perfect square. -/
theorem feeder_not_isSquare {n j : ℕ} (hn : 0 < n) (hfeed : h n = j ^ 2) : ¬ IsSquare n := by
  rintro ⟨u, rfl⟩
  have hu : 0 < u := by
    rcases Nat.eq_zero_or_pos u with rfl | h
    · simp at hn
    · exact h
  have hle := card_divisors_sq_le hu
  have hpos : 0 < (u * u).divisors.card :=
    Finset.card_pos.mpr ⟨1, Nat.one_mem_divisors.mpr (Nat.mul_pos hu hu).ne'⟩
  unfold h at hfeed
  -- j > u, so j ≥ u + 1 and j² ≥ u² + 2u + 1
  have hj : u + 1 ≤ j := by
    by_contra hlt
    push Not at hlt
    have : j ≤ u := by omega
    have : j ^ 2 ≤ u * u := by rw [sq]; exact Nat.mul_le_mul this this
    omega
  have : (u + 1) * (u + 1) ≤ j ^ 2 := by rw [sq]; exact Nat.mul_le_mul hj hj
  have e : (u + 1) * (u + 1) = u * u + 2 * u + 1 := by ring
  omega

/-- **Feeder offsets are even.** -/
theorem feeder_offset_even {n j : ℕ} (hn : 0 < n) (hfeed : h n = j ^ 2) :
    Even n.divisors.card :=
  even_card_divisors_of_not_isSquare (feeder_not_isSquare hn hfeed)

end Erdos414
