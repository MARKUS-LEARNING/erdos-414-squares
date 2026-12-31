import OAI.Combinatorics.SquareDifference.Main
import OAI.NumberTheory.Ostmann.Arithmetic.DivisorGrowth
import Parallel

namespace Erdos414.Parallel

/-- All positive starting values, all lengths, arbitrarily late, disjoint. -/
theorem spiro_segments {a : ℕ} (ha : 0 < a) :
    LocalRepeats (fun i => (fun n : ℕ => n + n.divisors.card)^[i] a) := by
  apply local_segments OAI.SquareDifference.nat_power_saving
    OAI.Ostmann.Arithmetic.divisors_card_le_rpow _ ha
  intro i
  simp only [Function.iterate_succ_apply']

#print axioms spiro_segments
end Erdos414.Parallel
