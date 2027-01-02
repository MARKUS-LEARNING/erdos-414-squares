import E414.ReverseCut

namespace Erdos414.PellCut
open ReverseCut

/-- Even coverage already forces a nearby doubled odd square. -/
theorem near {L H : ℕ} (cover : Covered L H) (large : 4 ≤ L) :
    ∃ b : ℕ, Odd b ∧ L ≤ 2*b^2+3 ∧ 2*b^2 < H := by
  let x := L - (L+2)%4
  have pos : 0 < x := by unfold x; omega
  have lane : x%4 = 2 := by unfold x; omega
  obtain ⟨i,le,s⟩ := cover x pos (by unfold x; omega) (by omega)
  obtain ⟨j,_,lt,b,odd,hb⟩ := highway_exit_between x 0 i (Nat.zero_le _) lane s
  have left : x ≤ h^[j] x := (iterate_strictMono pos).monotone (Nat.zero_le j)
  have right : h^[j] x < h^[i] x := iterate_strictMono pos lt
  have close : L ≤ x+3 := by unfold x; omega
  exact ⟨b,odd,by omega,by omega⟩

/-- If an even nonsquare is covered, its very first step cannot overshoot. -/
theorem first_step {L H x : ℕ} (cover : Covered L H) (pos : 0 < x)
    (le : x ≤ L) (even : x%2 = 0) (ns : ¬ IsSquare x) :
    x + x.divisors.card ≤ H := by
  obtain ⟨i,hi,s⟩ := cover x pos le even
  cases i with
  | zero => exact (ns s).elim
  | succ j =>
    have rise : h^[1] x ≤ h^[j+1] x := (iterate_strictMono pos).monotone (by omega)
    exact (show h x ≤ H from (by simpa using rise.trans hi))

/-- Multiplication by A + B√2 of norm one forces B into the
difference between the new and old squared first coordinates. -/
theorem difference {A B e f b : ℕ} (unit : A^2 = 1+2*B^2)
    (mul : e = A*f+2*B*b) : B ∣ e^2-f^2 := by
  have id : e^2 = f^2 + B*(2*B*f^2+4*A*f*b+4*B*b^2) := by
    rw [mul]
    have h1 := congrArg (fun t : ℕ => t*f^2) unit
    dsimp only at h1
    nlinarith only [h1]
  exact ⟨2*B*f^2+4*A*f*b+4*B*b^2,by rw [id,Nat.add_sub_cancel_left]⟩

/-- A necessary divisor bound for every earlier even coordinate
meeting the size conditions. -/
theorem shifted_bound {A B e f b L : ℕ} (cover : Covered L (e^2))
    (unit : A^2 = 1+2*B^2) (mul : e = A*f+2*B*b)
    (ev : e%2 = 0) (fv : f%2 = 0) (fp : 0 < f)
    (short : f^2+1 < 2*e) (inside : e^2 ≤ L+f^2) :
    B.divisors.card ≤ f^2 := by
  have fp2 : 0 < f^2 := by positivity
  have pos : 0 < e^2-f^2 := by
    have : 2*e ≤ e^2+1 := by nlinarith [Nat.mul_le_mul_left e (show 2 ≤ e by omega)]
    omega
  have parity : (e^2-f^2)%2 = 0 := by
    have a : e^2%2 = 0 := by rw [pow_two,Nat.mul_mod,ev]; simp
    have c : f^2%2 = 0 := by rw [pow_two,Nat.mul_mod,fv]; simp
    omega
  have ns : ¬ IsSquare (e^2-f^2) := by
    rintro ⟨r,hr⟩
    have low : r < e := by
      by_contra! he
      have := Nat.pow_le_pow_left he 2
      rw [pow_two r,pow_two e] at this
      rw [pow_two e] at pos hr
      omega
    have eq : r^2+f^2 = e^2 := by rw [pow_two r]; omega
    have ub : r^2+2*e ≤ e^2+1 := by
      obtain ⟨k,hk⟩ : ∃ k : ℕ, e = k+1 := ⟨e-1,by omega⟩
      have kr := Nat.pow_le_pow_left (show r ≤ k by omega) 2
      rw [hk]
      nlinarith only [kr]
    omega
  have step := first_step cover pos (by omega) parity ns
  have sub : B.divisors ⊆ (e^2-f^2).divisors := by
    intro d hd
    exact Nat.mem_divisors.mpr ⟨dvd_trans (Nat.mem_divisors.mp hd).1
      (difference unit mul),by omega⟩
  have := Finset.card_le_card sub
  omega

end Erdos414.PellCut
