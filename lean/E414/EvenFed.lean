import E414.FedGGPY

namespace Erdos414.EvenFed

def A (x : ℕ) := 154*x+13
def B (x : ℕ) := 20790*x+1763
def C (x : ℕ) := 270*x+23

/-- Both the target and the incoming point have exactly two factors of 2. -/
def Entry (e d : ℕ) : Prop :=
  e%4 = 2 ∧ ∃ n : ℕ, n%8 = 4 ∧ n+d = e^2 ∧ h n = e^2

private theorem coeff {u : ℕ} (hu : IsE2 100 u) :
    Nat.Coprime u 4860 ∧ Nat.Coprime u 2772 ∧ Nat.Coprime u 374220 := by
  have a := E2_coprime_small hu (w := 36) (by decide) (by decide)
  have b := E2_coprime_small hu (w := 27) (by decide) (by decide)
  have c := E2_coprime_small hu (w := 5) (by decide) (by decide)
  have d := E2_coprime_small hu (w := 77) (by decide) (by decide)
  have e : Nat.Coprime u 4860 := (a.mul_right b).mul_right c
  exact ⟨e,a.mul_right d,e.mul_right d⟩

private theorem count {u v k : ℕ} (hu : IsE2 100 u) (hv : IsE2 100 v)
    (ku : Nat.Coprime u k) (kv : Nat.Coprime v k) (uv : Nat.Coprime u v) :
    (k*u*v).divisors.card = k.divisors.card*4*4 := by
  rw [Nat.Coprime.card_divisors_mul (Nat.Coprime.mul_left kv.symm uv),
    Nat.Coprime.card_divisors_mul ku.symm, card_divisors_E2 hu,card_divisors_E2 hv]

private theorem left_count : (4860 : ℕ).divisors.card = 36 := by
  rw [show 4860 = 4*243*5 by decide,
    Nat.Coprime.card_divisors_mul (show Nat.Coprime (4*243) 5 by decide),
    Nat.Coprime.card_divisors_mul (show Nat.Coprime 4 243 by decide)]
  rw [show (243 : ℕ) = 3^5 by decide,Nat.divisors_prime_pow (by decide : Nat.Prime 3),
    Finset.card_map,Finset.card_range]
  decide

theorem ab (x : ℕ) (a : IsE2 100 (A x)) (b : IsE2 100 (B x)) :
    Entry (6*(B x-4)) 576 := by
  have cop := E2_coprime_shift b a (α := 1) (β := 135) (d := 8)
    (by decide) (by decide) (by unfold A B; ring)
  have t := count a b (coeff a).1 (coeff b).1 cop.symm
  rw [left_count] at t
  have eq : 4860*A x*B x+576 = (6*(B x-4))^2 := by
    unfold A B
    rw [show 20790*x+1763-4 = 20790*x+1759 by omega]
    ring
  have parity : 6*(B x-4)%4 = 2 := by
    unfold B
    rw [show 20790*x+1763-4 = 20790*x+1759 by omega]
    omega
  refine ⟨parity,4860*A x*B x,?_,eq,?_⟩
  · unfold A B
    ring_nf
    omega
  · unfold h
    rw [t]
    exact eq

theorem bc (x : ℕ) (b : IsE2 100 (B x)) (c : IsE2 100 (C x)) :
    Entry (6*(B x+4)) 576 := by
  have cop := E2_coprime_shift c b (α := 77) (β := 1) (d := 8)
    (by decide) (by decide) (by unfold C B; ring)
  have t := count b c (coeff b).2.1 (coeff c).2.1 cop.symm
  have k : (2772 : ℕ).divisors.card = 36 := by
    rw [show 2772 = 36*77 by decide,
      Nat.Coprime.card_divisors_mul (show Nat.Coprime 36 77 by decide)]
    decide
  rw [k] at t
  have eq : 2772*B x*C x+576 = (6*(B x+4))^2 := by unfold B C; ring
  refine ⟨by unfold B; omega,2772*B x*C x,?_,eq,?_⟩
  · unfold B C
    ring_nf
    omega
  · unfold h
    rw [t]
    exact eq

theorem ac (x : ℕ) (a : IsE2 100 (A x)) (c : IsE2 100 (C x)) :
    Entry (6*B x) 2304 := by
  have cop := E2_coprime_shift c a (α := 77) (β := 135) (d := 16)
    (by decide) (by decide) (by unfold C A; ring)
  have t := count a c (coeff a).2.2 (coeff c).2.2 cop.symm
  have k : (374220 : ℕ).divisors.card = 144 := by
    rw [show 374220 = 4860*77 by decide,
      Nat.Coprime.card_divisors_mul (show Nat.Coprime 4860 77 by decide),left_count]
    decide
  rw [k] at t
  have eq : 374220*A x*C x+2304 = (6*B x)^2 := by unfold A B C; ring
  refine ⟨by unfold B; omega,374220*A x*C x,?_,eq,?_⟩
  · unfold A C
    ring_nf
    omega
  · unfold h
    rw [t]
    exact eq

/-- External input is the specialization of the admissible triple theorem. -/
def Sieve : Prop :=
  ∀ N : ℕ, ∃ x : ℕ, N ≤ x ∧
    ((IsE2 100 (A x) ∧ IsE2 100 (B x)) ∨ (IsE2 100 (B x) ∧ IsE2 100 (C x)) ∨
      (IsE2 100 (A x) ∧ IsE2 100 (C x)))

theorem unbounded (sieve : Sieve) (N : ℕ) :
    ∃ e : ℕ, N ≤ e ∧ (Entry e 576 ∨ Entry e 2304) := by
  obtain ⟨x,le,pair⟩ := sieve N
  rcases pair with ⟨a,b⟩ | ⟨b,c⟩ | ⟨a,c⟩
  · exact ⟨6*(B x-4),by unfold B; omega,Or.inl (ab x a b)⟩
  · exact ⟨6*(B x+4),by unfold B; omega,Or.inl (bc x b c)⟩
  · exact ⟨6*B x,by unfold B; omega,Or.inr (ac x a c)⟩

end Erdos414.EvenFed
