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

/-- A landing congruent to 2 mod 4 must pass through a doubled odd
square before it can hit the gate. -/
theorem even_gate_exit {k m : ℕ} (g : EvenGate k) (hp : 0 < m)
    (hle : m ≤ k^2) (hgt : k^2 < h m) (h2 : h m % 4 = 2) :
    ∃ s : ℕ, Odd s ∧ k^2 < 2*s^2 ∧ 2*s^2 < (k+1)^2 ∧
      (∃ t : ℕ, h^[t] (h m) = 2*s^2) ∧ (∃ t : ℕ, h^[t] (2*s^2) = (k+1)^2) := by
  obtain ⟨j,hj⟩ := g.2 m hp hle hgt (by omega)
  have hsq : IsSquare (h^[j] (h m)) := by rw [hj]; exact ⟨k+1,pow_two _⟩
  obtain ⟨l,_,hlt,s,hodd,hs⟩ := highway_exit_between (h m) 0 j (Nat.zero_le _) h2 hsq
  have mono := iterate_strictMono (show 0 < h m by omega)
  have hl : h m ≤ h^[l] (h m) := mono.monotone (Nat.zero_le l)
  have hu : h^[l] (h m) < h^[j] (h m) := mono hlt
  refine ⟨s,hodd,by omega,by omega,⟨l,hs⟩,j-l,?_⟩
  rw [← hs, ← Function.iterate_add_apply, Nat.sub_add_cancel hlt.le, hj]

private theorem exit_order {k s t : ℕ} (hs : k^2 < 2*s^2)
    (ht : 2*t^2 < (k+1)^2) : t ≤ s := by
  by_contra! h
  have hk : k < 2*s := by
    by_contra! hle
    nlinarith [Nat.pow_le_pow_left hle 2]
  nlinarith [Nat.pow_le_pow_left (show s+1 ≤ t by omega) 2]

/-- No assumption that a 2 mod 4 landing exists is needed for k ≥ 3.
Use the explicit takeoff k² - 3. -/
theorem even_gate_unique_exit {k : ℕ} (g : EvenGate k) (hk : 3 ≤ k) :
    ∃! s : ℕ, Odd s ∧ k^2 < 2*s^2 ∧ 2*s^2 < (k+1)^2 ∧
      ∃ t : ℕ, h^[t] (2*s^2) = (k+1)^2 := by
  have hp := g.1
  have h8 : k^2 % 8 = 1 := by
    have ho : k % 2 = 1 := by
      rw [pow_two, Nat.mul_mod] at hp
      by_contra he
      have hz : (k+1)%2 = 1 := by omega
      rw [hz] at hp
      contradiction
    rw [pow_two, Nat.mul_mod]
    have hb := Nat.mod_lt k (by decide : 0 < 8)
    have he : k%8 = 1 ∨ k%8 = 3 ∨ k%8 = 5 ∨ k%8 = 7 := by omega
    rcases he with e|e|e|e <;> rw [e]
  have big : 9 ≤ k^2 := by nlinarith
  let m := k^2 - 3
  have hm : 0 < m := by unfold m; omega
  have hn : ¬ IsSquare (m / 2) := by
    rintro ⟨a,ha⟩
    have hc : a*a % 4 = 3 := by rw [← ha]; unfold m; omega
    rw [Nat.mul_mod] at hc
    have hb := Nat.mod_lt a (by decide : 0 < 4)
    have he : a%4 = 0 ∨ a%4 = 1 ∨ a%4 = 2 ∨ a%4 = 3 := by omega
    rcases he with e|e|e|e <;> rw [e] at hc <;> contradiction
  have h2 := h_mod_four (show m % 4 = 2 by unfold m; omega) hn
  have hgt : k^2 < h m := by
    have inc := lt_h hm
    have eq : m+3 = k^2 := by unfold m; omega
    omega
  obtain ⟨s,ho,hl,hu,_,path⟩ := even_gate_exit g hm (by unfold m; omega) hgt h2
  exact ⟨s,⟨ho,hl,hu,path⟩,fun _ ht =>
    le_antisymm (exit_order hl ht.2.2.1) (exit_order ht.2.1 hu)⟩

/-- Separate the arithmetic path from the two incoming residue classes. -/
theorem even_gate_iff_capture {k : ℕ} (hk : 3 ≤ k) :
    EvenGate k ↔ (k+1)^2 % 2 = 0 ∧
      ∃ s : ℕ, Odd s ∧ k^2 < 2*s^2 ∧ 2*s^2 < (k+1)^2 ∧
        (∃ t : ℕ, h^[t] (2*s^2) = (k+1)^2) ∧
        ∀ m : ℕ, 0 < m → m ≤ k^2 → k^2 < h m →
          (h m % 4 = 2 → ∃ i : ℕ, h^[i] (h m) = 2*s^2) ∧
          (h m % 4 = 0 → ∃ j : ℕ, h^[j] (h m) = (k+1)^2) := by
  constructor
  · intro g
    obtain ⟨s,⟨ho,hl,hu,path⟩,unique⟩ := even_gate_unique_exit g hk
    refine ⟨g.1,s,ho,hl,hu,path,?_⟩
    intro m hp le gt
    constructor
    · intro h2
      obtain ⟨b,hb,bl,bu,hit,tail⟩ := even_gate_exit g hp le gt h2
      have eq : b = s := unique b ⟨hb,bl,bu,tail⟩
      rwa [← eq]
    · intro h0
      exact g.2 m hp le gt (by omega)
  · rintro ⟨par,s,_,_,_,⟨t,ht⟩,capture⟩
    refine ⟨par,?_⟩
    intro m hp le gt he
    obtain ⟨two,zero⟩ := capture m hp le gt
    by_cases hz : h m % 4 = 0
    · exact zero hz
    obtain ⟨i,hi⟩ := two (by omega)
    exact ⟨t+i,by rw [Function.iterate_add_apply,hi,ht]⟩

end Erdos414
