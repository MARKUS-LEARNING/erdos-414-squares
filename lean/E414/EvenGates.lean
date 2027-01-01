import E414.Gates

/-! Even gates force square recurrence on their own. Joining the odd
landings in the next interval additionally gives prefix coalescence. -/
namespace Erdos414

theorem even_gate_hits {k a : ℕ} (g : EvenGate k)
    (ha : 0 < a) (he : a % 2 = 0) (hk : a ≤ k^2) :
    ∃ i : ℕ, IsSquare (h^[i] a) := by
  by_contra hn
  push Not at hn
  obtain ⟨_,i,hi,hy,rfl⟩ := lands_exists ha hk
  have ho := orbit_parity_const a hn (i+1)
  rw [Function.iterate_succ_apply'] at ho hy
  obtain ⟨t,ht⟩ := g.2 _ (iterate_pos ha i) hi hy (ho.trans he)
  apply hn (t+(i+1))
  rw [Function.iterate_add_apply, Function.iterate_succ_apply', ht]
  exact ⟨k+1,pow_two _⟩

/-- Double an odd path avoiding all squares. It would stay 2 mod 4,
which is impossible if a single even gate lies above its doubled start. -/
theorem even_gate_half {k a : ℕ} (g : EvenGate k)
    (ha : 0 < a) (hk : 2*a ≤ k^2) : ∃ i : ℕ, IsSquare (h^[i] a) := by
  by_cases he : a % 2 = 0
  · exact even_gate_hits g ha he (by omega)
  have ho : a % 2 = 1 := by omega
  by_contra hn
  push Not at hn
  obtain ⟨i,hi⟩ := even_gate_hits g (show 0 < 2*a by omega) (by omega) hk
  rw [shadow_avoiding ho hn] at hi
  have hp := orbit_parity_const a hn i
  exact not_isSquare_of_mod_four (by omega) hi

theorem recurs_of_even_gates
    (g : ∀ B : ℕ, ∃ k : ℕ, B ≤ k^2 ∧ EvenGate k) {a : ℕ} (ha : 0 < a) :
    SquareRecurs a := by
  intro N
  obtain ⟨k,hk,gate⟩ := g (2*h^[N] a)
  obtain ⟨i,hi⟩ := even_gate_half gate (iterate_pos ha N) hk
  exact ⟨i+N,by omega,by rw [Function.iterate_add_apply]; exact hi⟩

theorem even_gate_prefix {k v : ℕ} (gate : EvenGate k)
    (join : OddJoin ((k+1)^2) ((k+2)^2) v)
    {a : ℕ} (ha : 0 < a) (hak : a ≤ k^2) : ∃ i : ℕ, h^[i] a = v :=
  prefix_of_gate (p := 0) (q := 1) rfl gate join ha hak

theorem all_meet_of_even_gates
    (g : ∀ B : ℕ, ∃ k v : ℕ, B ≤ k^2 ∧ EvenGate k ∧ OddJoin ((k+1)^2) ((k+2)^2) v) :
    AllMeet := by
  intro a b ha hb
  obtain ⟨k,v,hk,gate,join⟩ := g (a+b)
  obtain ⟨i,hi⟩ := even_gate_prefix gate join ha (by omega)
  obtain ⟨j,hj⟩ := even_gate_prefix gate join hb (by omega)
  exact ⟨i,j,hi.trans hj.symm⟩

end Erdos414
