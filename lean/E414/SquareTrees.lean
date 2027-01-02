import E414.Highway
import E414.AnnularDynamics

namespace Erdos414.SquareTrees

def left (R t i : ℕ) := R*(t-i)+1
def right (R t i : ℕ) := R*(t+i)+1
def node (R t i : ℕ) := 4*(left R t i * right R t i)

/-- Specialization of Zheng, Theorem 2, to 2d primitive forms.
Only the divisor counts are requested. K and M must precede the slope R. -/
def Prescription : Prop :=
  ∀ d : ℕ, 0 < d → ∃ K M : ℕ, 0 < K ∧ 0 < M ∧
    ∀ R : ℕ, 0 < R → M ∣ R → ∀ u : ℕ → ℕ, (∀ i, 0 < i → i ≤ d → 0 < u i) →
    ∀ N : ℕ, ∃ t : ℕ, N ≤ t ∧ d < t ∧
      ∀ i : ℕ, 0 < i → i ≤ d →
        (left R t i).divisors.card = K ∧ (right R t i).divisors.card = K*u i

theorem position {i t : ℕ} (R : ℕ) (le : i ≤ t) :
    node R t i + 4*(R*i)^2 = (2*(R*t+1))^2 := by
  obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le le
  unfold node left right
  rw [Nat.add_sub_cancel_left]
  ring

theorem separate_support {R t i : ℕ} (even : 2 ∣ R) (div : ∀ p : ℕ, p.Prime → p ∣ i → p ∣ R) (le : i ≤ t) :
    Nat.Coprime (left R t i) (right R t i) := by
  change Nat.gcd (left R t i) (right R t i) = 1
  by_contra ne
  obtain ⟨p,hp,hg⟩ := Nat.exists_prime_and_dvd ne
  have l := dvd_trans hg (Nat.gcd_dvd_left _ _)
  have r := dvd_trans hg (Nat.gcd_dvd_right _ _)
  have eq : right R t i = left R t i + 2*R*i := by
    obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le le
    unfold left right
    rw [Nat.add_sub_cancel_left]
    ring
  rw [eq] at r
  have pd := (Nat.dvd_add_right l).mp r
  have pr : p ∣ R := by
    rcases hp.dvd_mul.mp pd with a|b
    · rcases hp.dvd_mul.mp a with c|c
      · exact dvd_trans c even
      exact c
    exact div p hp b
  have one := (Nat.dvd_add_right (dvd_mul_of_dvd_left pr (t-i))).mp l
  exact hp.not_dvd_one one

theorem separate {R t i : ℕ} (even : 2 ∣ R) (div : i ∣ R) (le : i ≤ t) :
    Nat.Coprime (left R t i) (right R t i) :=
  separate_support even (fun _ _ h => dvd_trans h div) le

theorem prescribed_count {K F t i u : ℕ} (it : i ≤ t)
    (div : ∀ p : ℕ, p.Prime → p ∣ i → p ∣ F)
    (a : (left (6*K*F) t i).divisors.card = K)
    (b : (right (6*K*F) t i).divisors.card = K*u) :
    (node (6*K*F) t i).divisors.card = 3*(K*(K*u)) := by
  let R := 6*K*F
  have even : 2 ∣ R := ⟨3*K*F,by unfold R; ring⟩
  have co := separate_support even (fun p hp h => dvd_mul_of_dvd_right (div p hp h) (6*K)) it
  have odd (z : ℕ) : Odd (R*z+1) := by
    obtain ⟨w,hw⟩ := even
    exact ⟨w*z,by rw [hw]; ring⟩
  have parity : Odd (left R t i * right R t i) := (odd (t-i)).mul (odd (t+i))
  have count : (node R t i).divisors.card = 3*(K*(K*u)) := by
    unfold node
    rw [show (4 : ℕ) = 2^2 by decide,card_divisors_two_pow_mul parity,
      Nat.Coprime.card_divisors_mul co]
    change 3*((left (6*K*F) t i).divisors.card * (right (6*K*F) t i).divisors.card) = _
    rw [a,b]
  exact count

theorem step {K F t i j : ℕ} (ji : j < i) (it : i ≤ t)
    (div : i ∣ F)
    (a : (left (6*K*F) t i).divisors.card = K)
    (b : (right (6*K*F) t i).divisors.card = K*(48*F^2*(i^2-j^2))) :
    h (node (6*K*F) t i) = node (6*K*F) t j := by
  let R := 6*K*F
  have count := prescribed_count it (fun _ _ hi => dvd_trans hi div) a b
  have total : (node R t i).divisors.card + 4*(R*j)^2 = 4*(R*i)^2 := by
    rw [count]
    have eq := Nat.sub_add_cancel (Nat.pow_le_pow_left ji.le 2)
    unfold R
    calc
      _ = 144*K^2*F^2*((i^2-j^2)+j^2) := by ring
      _ = _ := by rw [eq]; ring
  have pi := position R it
  have pj := position R (ji.le.trans it)
  change node R t i + (node R t i).divisors.card = node R t j
  omega

/-- Each node chooses any earlier parent. All edges hold at once. -/
theorem realize (input : Prescription) {d : ℕ} (hd : 0 < d)
    (p : ℕ → ℕ) (parent : ∀ i, 0 < i → i ≤ d → p i < i) :
    ∃ R : ℕ, 0 < R ∧ 2 ∣ R ∧ ∀ N : ℕ, ∃ t : ℕ, N ≤ t ∧ d < t ∧
      ∀ i : ℕ, 0 < i → i ≤ d → h (node R t i) = node R t (p i) := by
  obtain ⟨K,M,hK,hM,sieve⟩ := input d hd
  let F := Nat.factorial d * M
  have hf : 0 < F := Nat.mul_pos (Nat.factorial_pos d) hM
  have hr : 0 < 6*K*F := by positivity
  let u := fun i => 48*F^2*(i^2-(p i)^2)
  have hu : ∀ i, 0 < i → i ≤ d → 0 < u i := by
    intro i hi le
    have diff := Nat.sub_pos_of_lt (Nat.pow_lt_pow_left (parent i hi le) (by decide : 2 ≠ 0))
    unfold u
    positivity
  refine ⟨6*K*F,hr,⟨3*K*F,by ring⟩,?_⟩
  intro N
  obtain ⟨t,large,dt,counts⟩ := sieve _ hr (dvd_mul_of_dvd_right (dvd_mul_left M (Nat.factorial d)) (6*K)) u hu N
  refine ⟨t,large,dt,?_⟩
  intro i hi le
  exact step (parent i hi le) (le.trans dt.le) (dvd_mul_of_dvd_left (Nat.dvd_factorial hi le) M)
    (counts i hi le).1 (counts i hi le).2

theorem chains (input : Prescription) {d : ℕ} (hd : 0 < d) (N : ℕ) :
    ∃ x e : ℕ, N < x ∧ e%4 = 2 ∧ h^[d] x = e^2 := by
  obtain ⟨R,hr,evenR,g⟩ := realize input hd (fun i => i-1) (by intros; omega)
  obtain ⟨t,large,dt,edges⟩ := g (N+d+1)
  have run : ∀ i ≤ d, h^[i] (node R t i) = node R t 0 := by
    intro i
    induction i with
    | zero => intro; rfl
    | succ j ih =>
      intro le
      rw [Function.iterate_succ_apply,edges (j+1) (by omega) le]
      exact ih (by omega)
  have big : N < node R t d := by
    have a : t-d ≤ R*(t-d) := by simpa using Nat.mul_le_mul_right (t-d) (show 1 ≤ R from hr)
    have b : left R t d ≤ left R t d * right R t d := by
      simpa using Nat.mul_le_mul_left (left R t d) (show 1 ≤ right R t d by unfold right; omega)
    unfold left at b
    unfold node left
    omega
  refine ⟨node R t d,2*(R*t+1),big,?_,?_⟩
  · obtain ⟨w,hw⟩ := evenR
    rw [hw]
    ring_nf
    omega
  · rw [run d le_rfl]
    simpa using (position R (show 0 ≤ t by omega))


/-- The requested case. Both jumps take place in one gap between squares. -/
theorem two_step (input : Prescription) (N : ℕ) :
    ∃ x e : ℕ, N < x ∧ e%4 = 2 ∧ (e-1)^2 < x ∧ x < h x ∧
      h x < e^2 ∧ h (h x) = e^2 := by
  obtain ⟨R,hr,evenR,g⟩ := realize input (show 0 < 2 by decide)
    (fun i => i-1) (by intros; omega)
  obtain ⟨t,large,dt,edges⟩ := g (N+4*R+3)
  have h2 : h (node R t 2) = node R t 1 := edges 2 (by decide) le_rfl
  have h1 : h (node R t 1) = node R t 0 := edges 1 (by decide) (by decide)
  have big : N < node R t 2 := by
    have a : t-2 ≤ R*(t-2) := by simpa using Nat.mul_le_mul_right (t-2) (show 1 ≤ R from hr)
    have b : left R t 2 ≤ left R t 2 * right R t 2 := by
      simpa using Nat.mul_le_mul_left (left R t 2) (show 1 ≤ right R t 2 by unfold right; omega)
    unfold left at b
    unfold node left
    omega
  have finish : h (h (node R t 2)) = (2*(R*t+1))^2 := by
    rw [h2,h1]
    simpa using (position R (show 0 ≤ t by omega))
  have inc := lt_h (show 0 < node R t 2 by omega)
  refine ⟨node R t 2,2*(R*t+1),big,?_,?_,inc,?_,finish⟩
  · obtain ⟨w,hw⟩ := evenR
    rw [hw]
    ring_nf
    omega
  · rw [show 2*(R*t+1)-1 = 2*(R*t)+1 by omega]
    have bound := Nat.mul_le_mul_left R (show 4*R ≤ t by omega)
    nlinarith only [position R (show 2 ≤ t by omega),bound]
  · exact (lt_h (show 0 < h (node R t 2) by omega)).trans_eq finish

end Erdos414.SquareTrees
