import E414.Anchor

/-! Finite certificates at two consecutive square intervals. -/
namespace Erdos414

/-- Every specified-parity first landing after k² reaches the next square. -/
def GateAt (p k : ℕ) : Prop :=
  (k+1)^2 % 2 = p ∧
  ∀ m : ℕ, 0 < m → m ≤ k^2 → k^2 < h m → h m % 2 = p →
    ∃ t : ℕ, h^[t] (h m) = (k+1)^2

/-- A single value reached by every specified-parity landing at the given cut by the deadline. -/
def JoinAt (p S D v : ℕ) : Prop :=
  v ≤ D ∧ ∀ m : ℕ, 0 < m → m ≤ S → S < h m → h m % 2 = p →
    ∃ t : ℕ, h^[t] (h m) = v

def OddGate (k : ℕ) : Prop := GateAt 1 k
def EvenGate (k : ℕ) : Prop := GateAt 0 k
def EvenJoin (S D v : ℕ) : Prop := JoinAt 0 S D v
def OddJoin (S D v : ℕ) : Prop := JoinAt 1 S D v

theorem odd_hits_of_gates (g : ∀ B : ℕ, ∃ k : ℕ, B ≤ k^2 ∧ OddGate k) : OddHits := by
  intro a ha
  obtain ⟨k,hk,_,gate⟩ := g a
  have hp : 0 < a := by omega
  by_contra hn
  push Not at hn
  obtain ⟨_,i,hi,hy,rfl⟩ := lands_exists hp hk
  have ho := orbit_parity_const a hn (i+1)
  rw [Function.iterate_succ_apply'] at ho hy
  obtain ⟨t,ht⟩ := gate _ (iterate_pos hp i) hi hy (ho.trans ha)
  apply hn (t+(i+1))
  rw [Function.iterate_add_apply, Function.iterate_succ_apply', ht]
  exact ⟨k+1,pow_two _⟩

/-- A path of the opposite parity stays in that class until it clears
the upper square. Fuel counts the remaining possible steps. -/
theorem other_clears {k v p q : ℕ} (opp : p + q = 1) (upper : (k+1)^2 % 2 = p)
    (join : JoinAt q ((k+1)^2) ((k+2)^2) v) (fuel : ℕ)
    (m : ℕ) (hp : 0 < m) (hm : m ≤ (k+1)^2) (low : k^2 < h m)
    (he : h m % 2 = q) (hf : (k+1)^2 < h m + fuel) :
    ∃ t : ℕ, h^[t] (h m) = v := by
  induction fuel generalizing m with
  | zero => exact join.2 m hp hm (by omega) he
  | succ n ih =>
    by_cases done : (k+1)^2 < h m
    · exact join.2 m hp hm done he
    have ns : ¬ IsSquare (h m) := by
      rintro ⟨r,hr⟩
      have hkr : k < r := by
        by_contra! hle
        nlinarith
      have hlt : h m < (k+1)^2 := by omega
      nlinarith [Nat.pow_le_pow_left (show k+1 ≤ r from hkr) 2]
    have pos : 0 < h m := by omega
    have inc := lt_h pos
    obtain ⟨t,ht⟩ := ih (h m) pos (by omega) (by omega) ((h_mod_two ns).trans he) (by omega)
    exact ⟨t+1, by rw [Function.iterate_succ_apply]; exact ht⟩

/-- Every start at or below the first cut reaches the very same v. -/
theorem prefix_of_gate {k v p q : ℕ} (opp : p + q = 1) (gate : GateAt p k)
    (join : JoinAt q ((k+1)^2) ((k+2)^2) v)
    {a : ℕ} (ha : 0 < a) (hak : a ≤ k^2) : ∃ i : ℕ, h^[i] a = v := by
  obtain ⟨_,i,hi,hy,rfl⟩ := lands_exists ha hak
  rw [Function.iterate_succ_apply'] at hy
  have hv : ∃ t : ℕ, h^[t] (h (h^[i] a)) = v := by
    by_cases he : h (h^[i] a) % 2 = q
    · exact other_clears opp gate.1 join ((k+1)^2+1) _ (iterate_pos ha i)
        (hi.trans (Nat.pow_le_pow_left (by omega) 2)) hy he (by omega)
    obtain ⟨t,ht⟩ := gate.2 _ (iterate_pos ha i) hi hy (by omega)
    have hs : 0 < (k+1)^2 := by positivity
    have flip := square_flips hs ⟨k+1,pow_two _⟩
    have odd := gate.1
    obtain ⟨u,hu⟩ := join.2 _ hs le_rfl (lt_h hs) (by omega)
    exact ⟨u+(t+1), by rw [Function.iterate_add_apply, Function.iterate_succ_apply', ht, hu]⟩
  obtain ⟨t,ht⟩ := hv
  exact ⟨t+(i+1),by rw [Function.iterate_add_apply, Function.iterate_succ_apply']; exact ht⟩

theorem even_clears {k v : ℕ} (odd : (k+1)^2 % 2 = 1)
    (join : EvenJoin ((k+1)^2) ((k+2)^2) v) (fuel : ℕ)
    (m : ℕ) (hp : 0 < m) (hm : m ≤ (k+1)^2) (low : k^2 < h m)
    (he : h m % 2 = 0) (hf : (k+1)^2 < h m + fuel) :
    ∃ t : ℕ, h^[t] (h m) = v := by
  exact other_clears (p := 1) (q := 0) rfl odd join fuel m hp hm low he hf

theorem gate_prefix {k v : ℕ} (gate : OddGate k)
    (join : EvenJoin ((k+1)^2) ((k+2)^2) v)
    {a : ℕ} (ha : 0 < a) (hak : a ≤ k^2) : ∃ i : ℕ, h^[i] a = v := by
  exact prefix_of_gate (p := 1) (q := 0) rfl gate join ha hak

theorem all_meet_of_gates
    (g : ∀ B : ℕ, ∃ k v : ℕ, B ≤ k^2 ∧ OddGate k ∧ EvenJoin ((k+1)^2) ((k+2)^2) v) :
    AllMeet := by
  intro a b ha hb
  obtain ⟨k,v,hk,gate,join⟩ := g (a+b)
  obtain ⟨i,hi⟩ := gate_prefix gate join ha (by omega)
  obtain ⟨j,hj⟩ := gate_prefix gate join hb (by omega)
  exact ⟨i,j,hi.trans hj.symm⟩

end Erdos414
