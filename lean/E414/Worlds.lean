import E414.Race

/-!
# Erdős Problem 414: the parity worlds and a necessary condition (blueprint L1)

* `orbit_parity_const` : an orbit that avoids squares keeps its parity forever (Li, Prop 6.1, iterated).
* `necessary_square_hitting` : if all orbits (of positive starts) meet, then every odd orbit hits a
  square or every even orbit hits a square. (Blueprint §2, condition (C2).)
-/

namespace Erdos414

theorem orbit_parity_const (a : ℕ) (hns : ∀ i, ¬ IsSquare (h^[i] a)) (i : ℕ) :
    h^[i] a % 2 = a % 2 := by
  induction i with
  | zero => rfl
  | succ i ih => rw [Function.iterate_succ_apply', h_mod_two (hns i), ih]

theorem necessary_square_hitting
    (H : ∀ a b, 0 < a → 0 < b → ∃ i j, h^[i] a = h^[j] b) :
    (∀ a, a % 2 = 1 → ∃ i, IsSquare (h^[i] a)) ∨
      (∀ b, 0 < b → b % 2 = 0 → ∃ j, IsSquare (h^[j] b)) := by
  by_contra hcon
  push_neg at hcon
  obtain ⟨⟨a, ha, hna⟩, ⟨b, hb, hb2, hnb⟩⟩ := hcon
  obtain ⟨i, j, hij⟩ := H a b (by omega) hb
  have h1 := orbit_parity_const a hna i
  have h2 := orbit_parity_const b hnb j
  rw [hij] at h1
  omega

end Erdos414
