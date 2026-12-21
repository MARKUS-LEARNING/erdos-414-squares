import Mathlib
import E414.SimpleDiv

/-!
# CRT product equality for joint counts (closes audit hotspot 2 of
theory/exit_sets_large_deviation.md): the "≥" direction of `count_pair_le`.
-/

namespace Erdos414
open Finset

/-- **CRT surjection (Formalized).** Joint count over one period is at least the product. -/
theorem count_pair_ge (a b : ℕ) (ha : 0 < a) (hb : 0 < b) (hab : Nat.Coprime a b)
    (F G : ℕ → Prop) [DecidablePred F] [DecidablePred G]
    (hF : ∀ x, F x ↔ F (x % a)) (hG : ∀ x, G x ↔ G (x % b)) :
    ((range a).filter F).card * ((range b).filter G).card
      ≤ ((range (a * b)).filter (fun x => F x ∧ G x)).card := by
  rw [← card_product]
  apply Finset.card_le_card_of_injOn
    (fun uv : ℕ × ℕ => (Nat.chineseRemainder hab uv.1 uv.2 : ℕ))
  · rintro ⟨u, v⟩ huv
    rw [coe_product, Set.mem_prod, coe_filter, coe_filter] at huv
    obtain ⟨⟨hu, hFu⟩, ⟨hv, hGv⟩⟩ := huv
    have hu' := mem_range.1 hu
    have hv' := mem_range.1 hv
    have c := (Nat.chineseRemainder hab u v).2
    rw [coe_filter]
    refine ⟨mem_range.2 (Nat.chineseRemainder_lt_mul hab u v ha.ne' hb.ne'), ?_, ?_⟩
    · rw [hF, c.1, Nat.mod_eq_of_lt hu']; exact hFu
    · rw [hG, c.2, Nat.mod_eq_of_lt hv']; exact hGv
  · rintro ⟨u, v⟩ huv ⟨u', v'⟩ huv' heq
    rw [coe_product, Set.mem_prod, coe_filter, coe_filter] at huv huv'
    have c := (Nat.chineseRemainder hab u v).2
    have c' := (Nat.chineseRemainder hab u' v').2
    simp only at heq
    have h1 : u % a = u' % a := by
      have := c.1; rw [heq] at this; exact this.symm.trans c'.1
    have h2 : v % b = v' % b := by
      have := c.2; rw [heq] at this; exact this.symm.trans c'.2
    rw [Nat.mod_eq_of_lt (mem_range.1 huv.1.1), Nat.mod_eq_of_lt (mem_range.1 huv'.1.1)] at h1
    rw [Nat.mod_eq_of_lt (mem_range.1 huv.2.1), Nat.mod_eq_of_lt (mem_range.1 huv'.2.1)] at h2
    exact Prod.ext h1 h2

/-- **CRT product equality (Formalized).** -/
theorem count_pair_eq (a b : ℕ) (ha : 0 < a) (hb : 0 < b) (hab : Nat.Coprime a b)
    (F G : ℕ → Prop) [DecidablePred F] [DecidablePred G]
    (hF : ∀ x, F x ↔ F (x % a)) (hG : ∀ x, G x ↔ G (x % b)) :
    ((range (a * b)).filter (fun x => F x ∧ G x)).card
      = ((range a).filter F).card * ((range b).filter G).card :=
  le_antisymm (count_pair_le a b ha hb hab F G hF hG) (count_pair_ge a b ha hb hab F G hF hG)

end Erdos414
