import E414.Parallel
import E414.OrbitTail

namespace Erdos414
open Parallel

theorem parallel_orbit (save : Saving) (divs : DivisorBound) {a : ℕ} (ha : 0 < a) :
    Repeats (fun i => h^[i] a) := by
  apply segments save divs _ ha
  intro i
  rw [Function.iterate_succ_apply']
  rfl

end Erdos414
