import E414.ShortWindow

namespace Erdos414
open Finset

/-- Failed steps count only the part of [x,h x) inside [L,H). -/
noncomputable def edgeLoss (bad : ℕ → Prop) (L H x : ℕ) : ℕ := by
  classical
  exact if bad x then min (h x) H - max x L else 0

noncomputable def loss (bad : ℕ → Prop) (L H : ℕ) : ℕ :=
  ∑ x ∈ Ico 1 H, edgeLoss bad L H x

/-- A surviving bad path alone contributes the full remaining distance. -/
private theorem remaining_loss {bad : ℕ → Prop} {L H : ℕ}
    (step : ∀ x, 0 < x → x < H → bad x → bad (h x))
    (fuel : ℕ) {x : ℕ} (pos : 0 < x) (hx : bad x) (hf : H ≤ x+fuel) :
    H - max x L ≤ ∑ z ∈ Ico x H, edgeLoss bad L H z := by
  induction fuel generalizing x with
  | zero => omega
  | succ n ih =>
    by_cases lt : x < H
    · have inc := lt_h pos
      have tail := ih (pos.trans inc) (step x pos lt hx) (by omega)
      have sub : insert x (Ico (h x) H) ⊆ Ico x H := by
        intro z hz
        simp only [mem_insert,mem_Ico] at hz ⊢
        omega
      have le : (∑ z ∈ insert x (Ico (h x) H), edgeLoss bad L H z) ≤
          ∑ z ∈ Ico x H, edgeLoss bad L H z :=
        sum_le_sum_of_subset_of_nonneg sub (fun _ _ _ => Nat.zero_le _)
      have out : x ∉ Ico (h x) H := by simp only [mem_Ico]; omega
      rw [sum_insert out] at le
      have eq : edgeLoss bad L H x = min (h x) H - max x L := by
        simp [edgeLoss,hx]
      rw [eq] at le
      omega
    · omega

theorem loss_excludes {bad : ℕ → Prop} {L H : ℕ}
    (step : ∀ x, 0 < x → x < H → bad x → bad (h x))
    (cheap : L + loss bad L H < H) {x : ℕ} (pos : 0 < x) (le : x ≤ L) :
    ¬ bad x := by
  intro hx
  have tail := remaining_loss (L := L) step H pos hx (by omega)
  have sub : Ico x H ⊆ Ico 1 H := by
    intro z hz
    simp only [mem_Ico] at hz ⊢
    omega
  have bound : (∑ z ∈ Ico x H, edgeLoss bad L H z) ≤ loss bad L H :=
    sum_le_sum_of_subset_of_nonneg sub (fun _ _ _ => Nat.zero_le _)
  omega

def Miss (v x : ℕ) : Prop := ¬ ∃ i : ℕ, h^[i] x = v

theorem prefix_of_loss {L H v : ℕ} (cheap : L + loss (Miss v) L H < H)
    {a : ℕ} (ha : 0 < a) (le : a ≤ L) : ∃ i : ℕ, h^[i] a = v := by
  have step : ∀ x, 0 < x → x < H → Miss v x → Miss v (h x) := by
    rintro x _ _ miss ⟨i,hi⟩
    exact miss ⟨i+1,by rw [Function.iterate_succ_apply,hi]⟩
  exact Classical.byContradiction (loss_excludes step cheap ha le)

private theorem finite_target (meet : AllMeet) (N : ℕ) :
    ∃ v : ℕ, 0 < v ∧ ∀ x : ℕ, 0 < x → x ≤ N → ∃ i : ℕ, h^[i] x = v := by
  induction N with
  | zero => exact ⟨1,by decide,fun x hp le => by omega⟩
  | succ n ih =>
    obtain ⟨v,hv,all⟩ := ih
    obtain ⟨i,j,eq⟩ := meet v (n+1) hv (by omega)
    refine ⟨h^[i] v,iterate_pos hv i,?_⟩
    intro x hp le
    by_cases small : x ≤ n
    · obtain ⟨t,ht⟩ := all x hp small
      exact ⟨i+t,by rw [Function.iterate_add_apply,ht]⟩
    · have e : x = n+1 := by omega
      exact ⟨j,by rw [e]; exact eq.symm⟩

/-- An average criterion with a sharp strict inequality.
The target may lie beyond the measured interval. -/
theorem all_meet_iff_loss : AllMeet ↔
    ∀ B : ℕ, ∃ L H v : ℕ, B ≤ L ∧ L + loss (Miss v) L H < H := by
  constructor
  · intro meet B
    obtain ⟨v,_,all⟩ := finite_target meet B
    have zero : loss (Miss v) B (B+1) = 0 := by
      apply sum_eq_zero
      intro x hx
      obtain ⟨hp,le⟩ := mem_Ico.mp hx
      have good : ¬ Miss v x := fun bad => bad (all x hp (by omega))
      simp [edgeLoss,good]
    exact ⟨B,B+1,v,le_rfl,by omega⟩
  · intro g a b ha hb
    obtain ⟨L,H,v,le,cheap⟩ := g (a+b)
    obtain ⟨i,hi⟩ := prefix_of_loss cheap ha (by omega)
    obtain ⟨j,hj⟩ := prefix_of_loss cheap hb (by omega)
    exact ⟨i,j,hi.trans hj.symm⟩

def NoSquareBy (p H x : ℕ) : Prop :=
  x%2 = p ∧ ¬ ∃ i : ℕ, h^[i] x ≤ H ∧ IsSquare (h^[i] x)

theorem square_of_loss {L H p a : ℕ} (cheap : L + loss (NoSquareBy p H) L H < H)
    (ha : 0 < a) (le : a ≤ L) (par : a%2 = p) :
    ∃ i : ℕ, h^[i] a ≤ H ∧ IsSquare (h^[i] a) := by
  have step : ∀ x, 0 < x → x < H → NoSquareBy p H x → NoSquareBy p H (h x) := by
    rintro x _ lt ⟨he,miss⟩
    have ns : ¬ IsSquare x := fun hs => miss ⟨0,lt.le,hs⟩
    refine ⟨(h_mod_two ns).trans he,?_⟩
    rintro ⟨i,hi⟩
    exact miss ⟨i+1,by rw [Function.iterate_succ_apply]; exact hi⟩
  by_contra hn
  exact loss_excludes step cheap ha le ⟨par,hn⟩

theorem recurs_of_even_loss
    (g : ∀ B : ℕ, ∃ L H : ℕ, B ≤ L ∧ L + loss (NoSquareBy 0 H) L H < H)
    {a : ℕ} (ha : 0 < a) : SquareRecurs a := by
  intro N
  let x := h^[N] a
  have pos : 0 < x := iterate_pos ha N
  obtain ⟨L,H,le,cheap⟩ := g (2*x)
  by_contra hn
  push Not at hn
  have avoid (i : ℕ) : ¬ IsSquare (h^[i] x) := by
    unfold x
    rw [← Function.iterate_add_apply]
    exact hn (i+N) (by omega)
  by_cases he : x%2 = 0
  · obtain ⟨i,_,sq⟩ := square_of_loss cheap pos (by omega) he
    exact avoid i sq
  have ho : x%2 = 1 := by omega
  obtain ⟨i,_,sq⟩ := square_of_loss cheap (show 0 < 2*x by omega) le (by omega)
  rw [shadow_avoiding ho avoid] at sq
  have hp := orbit_parity_const x avoid i
  exact not_isSquare_of_mod_four (by omega) sq

end Erdos414
