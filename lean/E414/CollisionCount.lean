import E414.BlockCollision

/-!
# Theorem 3″, step 2: overshoots are distinct up to the cross-block collision count

* `card_le_card_image_add_repeats` : for any map `f` on a finset `S` of naturals,
  `|S| ≤ |f(S)| + #{x ∈ S : some smaller y ∈ S has f y = f x}`.
* `card_le_overshoots_add_collisions` : if every `j ∈ S` is certified in block `v j`
  (`j < 2^{v j}`, `2^{v j} ∣ t j`, `j ≤ t j`), then
  `|S| ≤ |{t j - j : j ∈ S}| + #{x ∈ S : ∃ V' < v x, x % 2^{V'} ∈ S}`.
  With `t j = τ(k² − j)` this is step 2 of Theorem 3″ (theory/exit_sets_kubilius.md).
-/

namespace Erdos414

open Finset

theorem card_le_card_image_add_repeats {β : Type*} [DecidableEq β] (S : Finset ℕ) (f : ℕ → β) :
    S.card ≤ (S.image f).card + (S.filter (fun x => ∃ y ∈ S, y < x ∧ f y = f x)).card := by
  classical
  have hsplit := Finset.card_filter_add_card_filter_not
    (s := S) (p := fun x => ∃ y ∈ S, y < x ∧ f y = f x)
  have hinj : ((S.filter (fun x => ¬ ∃ y ∈ S, y < x ∧ f y = f x)).image f).card =
      (S.filter (fun x => ¬ ∃ y ∈ S, y < x ∧ f y = f x)).card := by
    apply Finset.card_image_of_injOn
    intro x hx y hy hxy
    simp only [coe_filter, Set.mem_setOf_eq] at hx hy
    rcases lt_trichotomy x y with h | h | h
    · exact absurd ⟨x, hx.1, h, hxy⟩ hy.2
    · exact h
    · exact absurd ⟨y, hy.1, h, hxy.symm⟩ hx.2
  have hsub : (S.filter (fun x => ¬ ∃ y ∈ S, y < x ∧ f y = f x)).image f ⊆ S.image f :=
    Finset.image_subset_image (Finset.filter_subset _ _)
  have := Finset.card_le_card hsub
  omega

theorem card_le_overshoots_add_collisions (S : Finset ℕ) (t v : ℕ → ℕ)
    (hlt : ∀ j ∈ S, j < 2 ^ v j) (hdvd : ∀ j ∈ S, 2 ^ v j ∣ t j) (hle : ∀ j ∈ S, j ≤ t j) :
    S.card ≤ (S.image (fun j => t j - j)).card +
      (S.filter (fun x => ∃ V' < v x, x % 2 ^ V' ∈ S)).card := by
  classical
  refine (card_le_card_image_add_repeats S (fun j => t j - j)).trans ?_
  refine Nat.add_le_add_left (Finset.card_le_card ?_) _
  intro x hx
  simp only [mem_filter] at hx ⊢
  obtain ⟨hxS, y, hyS, hyx, hf⟩ := hx
  refine ⟨hxS, ?_⟩
  rcases le_or_gt (v y) (v x) with hvy | hvy
  · have hy := overshoot_cross_block hvy (hdvd x hxS) (hdvd y hyS) (hlt y hyS)
      (hle x hxS) (hle y hyS) hf.symm
    rcases lt_or_eq_of_le hvy with hlt' | heq
    · exact ⟨v y, hlt', hy ▸ hyS⟩
    · exfalso
      have hx' : x % 2 ^ v y = x := Nat.mod_eq_of_lt (heq ▸ hlt x hxS)
      omega
  · exfalso
    have hx := overshoot_cross_block hvy.le (hdvd y hyS) (hdvd x hxS) (hlt x hxS)
      (hle y hyS) (hle x hxS) hf
    have : y % 2 ^ v x ≤ y := Nat.mod_le _ _
    omega

end Erdos414
