# Erdős Problem 414: squares on the orbit of 1 (self-contained bundle for review)

Repo (for reference): github.com/MARKUS-LEARNING/erdos-414-squares

## Setup
h(n) = n + τ(n), where τ(n) is the number of divisors of n. Orbit of 1: 1, 2, 4, 7, 9, 12, 18, … (OEIS A064491).
τ(n) is odd exactly when n is a perfect square, so the orbit's parity changes only at squares.

## Claims to verify (status labels)
1. **Formalized (Lean 4 + Mathlib, no sorry, standard axioms only):** for odd m, h(2m) = 2h(m). The class n ≡ 2 (mod 4) ("highway" H) is closed under h except at n = 2s² with s odd, where h(2s²) ≡ 0 (mod 4) and h(2s²) ≥ 2s² + 6 for s > 1. *highway_exit_between:* if h^[i](a) ≡ 2 (mod 4), j ≥ i and h^[j](a) is a square, then some h^[l](a) with i ≤ l < j equals 2s² with s odd. (The highway idea is already known: github.com/Hyp6666/erdos-414-spiro.)
2. **Observed:** the orbit of 1 hits exactly 19 squares below 1.1·10¹⁰. Their roots are 1, 2, 3, 8, 9, 28, 39, 172, 185, 364, 369, 2236, 2253, 3936, 3943, 17320, 17323, 43002, 43005. Below 10⁸ the orbit has 4,919,478 terms and 627 highway exits. Two independent programs (Python below, C below) agree.
3. **Observed:** every even-square hit happens on a short excursion from 2s² with k² − 2s² small, so k/s ≈ √2. Below 1.1·10⁹ there were 1,887 excursions; 63 had an even square in range and 8 hit it.
4. **Conjectured (Conjecture A):** Q(X), the number of squares on the orbit of 1 below X, is Θ(log X). Heuristic constant 12/(π²√2) ≈ 0.86. Pre-registered prediction: Q(10¹²) ≈ 23.

What we'd like checked: (a) does the Python code correctly compute the orbit and the squares? (b) do the Lean statements say what claim 1 says? (c) is the heuristic behind claim 4 sound? (d) is any of this already in the literature?

## A. Python verifier (independent, simple; run `python3 verify.py 100000000`)
```python
"""Independent check of the squares on the orbit of 1 under h(n) = n + tau(n).
Pure Python + numpy. Default bound 10**8 (about 200 MB RAM, ~1-2 min).
Expected below 10**8: square roots 1,2,3,8,9,28,39,172,185,364,369,2236,2253,3936,3943
4,919,478 orbit terms and 627 highway exits (matches the C program)."""
import numpy as np, math, sys
N = int(sys.argv[1]) if len(sys.argv) > 1 else 10**8
tau = np.zeros(N + 1, dtype=np.int16)          # tau[n] = number of divisors of n
for d in range(1, N + 1):                      # divisor-count sieve
    tau[d::d] += 1
n, terms, roots, exits = 1, 0, [], 0
prev_on_H = False
while n <= N:
    terms += 1
    t = int(tau[n])
    if t % 2 == 1:                             # tau odd  <=>  n is a perfect square
        r = math.isqrt(n); assert r * r == n
        roots.append(r)
    on_H = (n % 4 == 2)
    if prev_on_H and not on_H:
        exits += 1                             # previous term was 2*s^2, s odd
    prev_on_H = on_H
    n += t
print("bound", N, "orbit terms", terms, "highway exits", exits)
print("square roots on orbit of 1:", roots)
```

## B. C program (fast, parallel; `gcc -O3 -fopenmp orb3.c -lm`; run `./orb3 1100000000 exc.txt`)
```c
// Orbit of 1 under h(n)=n+tau(n) to M with per-excursion statistics.
// Excursion: from 2s^2 (last H term) to next H term. Line: s taus2mod4 entrymod8 steps Neven Noddv2 Noddnum span inspan kmod4 hits
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <math.h>
#include <omp.h>
typedef uint64_t u64;
static u64 isq(u64 y){u64 r=(u64)sqrtl((long double)y); while(r*r>y)r--; while((r+1)*(r+1)<=y)r++; return r;}
static int v2(u64 x){return __builtin_ctzll(x);}
int main(int c,char**v){
  u64 M=strtoull(v[1],0,10); u64 X0=c>3?strtoull(v[3],0,10):1; u64 c3=0,c3e=0,c9=0; int T=omp_get_max_threads(); FILE*ex=fopen(v[2],"a");
  u64 lim=isq(M)+2; char*isc=calloc(lim+1,1); u64*pr=malloc(8*lim); u64 np=0;
  for(u64 i=2;i<=lim;i++) if(!isc[i]){pr[np++]=i; for(u64 j=i*i;j<=lim;j+=i) isc[j]=1;}
  const u64 S=1<<23; u64**rem=malloc(sizeof(u64*)*T); uint16_t**tau=malloc(sizeof(void*)*T);
  for(int t=0;t<T;t++){rem[t]=malloc(8*S); tau[t]=malloc(2*S);}
  u64 mo=X0, prev=0, prevt=0; int onhw=0;
  u64 es=0,etau=0,eentry=0,steps=0,ne=0,no=0,nodd=0,hits=0, startx=0; int inexc=0;
  u64 decH=0,decAll=0, nextdec=1000000; u64 dlo=100000; while(nextdec<=X0){dlo=nextdec;nextdec*=10;}
  for(u64 base=X0; base<M; base+=S*T){ printf("STATE mo=%llu\n",(unsigned long long)mo); fflush(stdout);
    #pragma omp parallel for schedule(static,1)
    for(int t=0;t<T;t++){ u64 lo=base+(u64)t*S; if(lo>=M) continue; u64 hi=lo+S; if(hi>M) hi=M; u64 n=hi-lo;
      u64*r=rem[t]; uint16_t*ta=tau[t];
      for(u64 i=0;i<n;i++){r[i]=lo+i;ta[i]=1;}
      for(u64 j=0;j<np;j++){u64 p=pr[j]; if(p*p>=hi)break; u64 st=((lo+p-1)/p)*p;
        for(u64 m=st;m<hi;m+=p){u64 i=m-lo;uint16_t e=1; r[i]/=p; while(r[i]%p==0){r[i]/=p;e++;} ta[i]*=(e+1);} }
      for(u64 i=0;i<n;i++) if(r[i]>1) ta[i]*=2; }
    for(int t=0;t<T;t++){ u64 lo=base+(u64)t*S; if(lo>=M) break; u64 hi=lo+S; if(hi>M) hi=M;
      while(mo<hi){ u64 x=mo, tt=tau[t][x-lo]; int hw=((x&3)==2);
        while(x>=nextdec){ printf("DECADE m%%3==0:%.4f 3exact:%.4f [%llu,%llu) H-terms=%llu all-terms=%llu rhoH=%.5f rhoH*lnX=%.4f\n",decH?(double)c3/decH:0,decH?(double)c3e/decH:0,(unsigned long long)dlo,(unsigned long long)nextdec,(unsigned long long)decH,(unsigned long long)decAll,decH/((nextdec-dlo)/4.0),decH/((nextdec-dlo)/4.0)*log((double)nextdec)); fflush(stdout); dlo=nextdec; nextdec*=10; decH=decAll=0; c3=c3e=c9=0; }
        decAll++; if(hw){ decH++; u64 m=x/2; if(m%3==0){c3++; if(m%9) c3e++; else c9++;} }
        if(onhw && !hw){ inexc=1; startx=prev; es=isq(prev/2); etau=(prevt/2)%4; eentry=x%8; steps=ne=no=nodd=hits=0; }
        if(inexc && hw){ // excursion ends at x
          u64 k=isq(startx); k++; if(k&1)k++; int insp=(k*k<x); 
          fprintf(ex,"%llu %llu %llu %llu %llu %llu %llu %llu %d %llu %llu\n",(unsigned long long)es,(unsigned long long)etau,(unsigned long long)eentry,(unsigned long long)steps,(unsigned long long)ne,(unsigned long long)no,(unsigned long long)nodd,(unsigned long long)(x-startx),insp,(unsigned long long)(k%4),(unsigned long long)hits);
          inexc=0; }
        if(inexc && !hw){ steps++; if(x&1) nodd++; else if(v2(x)%2==0) ne++; else no++; if(tt&1){ hits++; printf("SQUARE x=%llu root=%llu s=%llu\n",(unsigned long long)x,(unsigned long long)isq(x),(unsigned long long)es); fflush(stdout);} }
        onhw=hw; prev=x; prevt=tt; mo=x+tt; } } }
  fclose(ex); printf("DONE %llu\n",(unsigned long long)M);
}
```

## C. Lean 4 proof (`lean/E414/Highway.lean`; toolchain leanprover/lean4:v4.38.0-rc2, Mathlib master Dec 2026)
```lean
import Mathlib

/-!
# Erdős Problem 414: the highway lemma

`h n = n + τ n`. On the residue class `n ≡ 2 (mod 4)` the orbit stays put
unless `n = 2 s²` with `s` odd. Consequently, an orbit that is on the class
`2 mod 4` can only reach a perfect square after passing through some `2 s²`, `s` odd.
-/

namespace Erdos414

open Finset

/-- Spiro's map `h(n) = n + τ(n)`. -/
def h (n : ℕ) : ℕ := n + n.divisors.card

/-- Divisors split into those below the square root, those above it, and the root itself;
the first two sets have the same size (via `d ↦ m / d`). -/
theorem card_divisors_eq (m : ℕ) (hm : 0 < m) :
    m.divisors.card = 2 * (m.divisors.filter (fun d => d * d < m)).card
      + (m.divisors.filter (fun d => d * d = m)).card := by
  classical
  set A := m.divisors.filter (fun d => d * d < m)
  set B := m.divisors.filter (fun d => m < d * d)
  set C := m.divisors.filter (fun d => d * d = m)
  have hsplit : m.divisors = (A ∪ B) ∪ C := by
    ext d
    simp only [A, B, C, mem_union, mem_filter]
    constructor
    · intro hd
      rcases lt_trichotomy (d * d) m with h1 | h1 | h1
      · exact Or.inl (Or.inl ⟨hd, h1⟩)
      · exact Or.inr ⟨hd, h1⟩
      · exact Or.inl (Or.inr ⟨hd, h1⟩)
    · rintro ((⟨hd, _⟩ | ⟨hd, _⟩) | ⟨hd, _⟩) <;> exact hd
  have hAB : Disjoint A B := by
    rw [Finset.disjoint_left]; intro d hA hB
    simp only [A, B, mem_filter] at hA hB; omega
  have hABC : Disjoint (A ∪ B) C := by
    rw [Finset.disjoint_left]; intro d hAB' hC
    simp only [A, B, C, mem_union, mem_filter] at hAB' hC; omega
  have hcard : B.card = A.card := by
    apply Finset.card_bij (fun d _ => m / d)
    · intro d hd
      simp only [B, A, mem_filter, Nat.mem_divisors] at hd ⊢
      obtain ⟨⟨hdm, -⟩, hlt⟩ := hd
      obtain ⟨e, rfl⟩ := hdm
      have hd0 : 0 < d := Nat.pos_of_mul_pos_right hm
      rw [Nat.mul_div_cancel_left e hd0]
      refine ⟨⟨Dvd.intro_left d rfl, by omega⟩, ?_⟩
      by_contra hge
      rw [not_lt] at hge
      have : d * e ≤ e * e := by nlinarith
      nlinarith
    · intro a ha b hb hab
      simp only [B, mem_filter, Nat.mem_divisors] at ha hb
      exact (Nat.div_eq_iff_eq_of_dvd_dvd hm.ne' ha.1.1 hb.1.1).1 hab
    · intro e he
      simp only [A, B, mem_filter, Nat.mem_divisors] at he ⊢
      obtain ⟨⟨hem, -⟩, hlt⟩ := he
      obtain ⟨d, rfl⟩ := hem
      have he0 : 0 < e := Nat.pos_of_mul_pos_right hm
      refine ⟨d, ⟨⟨Dvd.intro_left e rfl, by omega⟩, ?_⟩, ?_⟩
      · by_contra hle
        rw [not_lt] at hle
        have : e * d ≤ d * d := by nlinarith
        nlinarith
      · have hd0 : 0 < d := Nat.pos_of_mul_pos_left hm
        exact Nat.mul_div_cancel e hd0
  rw [hsplit, card_union_of_disjoint hABC, card_union_of_disjoint hAB, hcard]
  ring

/-- A non-square has an even number of divisors (true for every `m`; `0` is a square). -/
theorem even_card_divisors_of_not_isSquare {m : ℕ} (hsq : ¬ IsSquare m) :
    Even m.divisors.card := by
  have hm : 0 < m := Nat.pos_of_ne_zero (fun h0 => hsq (h0 ▸ ⟨0, rfl⟩))
  have hC : (m.divisors.filter (fun d => d * d = m)) = ∅ := by
    ext d; simp only [mem_filter, Finset.notMem_empty, iff_false, not_and]
    intro _ hd; exact hsq ⟨d, hd.symm⟩
  rw [card_divisors_eq m hm, hC, Finset.card_empty, add_zero]
  exact even_two_mul _

/-- A positive square has an odd number of divisors. -/
theorem odd_card_divisors_sq {s : ℕ} (hs : 0 < s) : Odd (s ^ 2).divisors.card := by
  have hm : 0 < s ^ 2 := by positivity
  have hC : ((s ^ 2).divisors.filter (fun d => d * d = s ^ 2)) = {s} := by
    ext d
    simp only [mem_filter, Nat.mem_divisors, Finset.mem_singleton]
    constructor
    · rintro ⟨-, hd⟩
      have : d * d = s * s := by rw [hd, sq]
      exact Nat.mul_self_inj.1 this
    · rintro rfl
      exact ⟨⟨dvd_pow_self _ two_ne_zero, hm.ne'⟩, (sq _).symm⟩
  rw [card_divisors_eq _ hm, hC, Finset.card_singleton]
  exact odd_two_mul_add_one _

/-- `τ(2m) = 2 τ(m)` for odd `m`. -/
theorem card_divisors_two_mul {m : ℕ} (hm : Odd m) :
    (2 * m).divisors.card = 2 * m.divisors.card := by
  have hcop : Nat.Coprime 2 m := (Nat.coprime_two_left).2 hm
  rw [Nat.Coprime.card_divisors_mul hcop, Nat.Prime.divisors Nat.prime_two]
  rfl

/-- Doubling commutes with `h` on odd numbers: `h(2m) = 2 h(m)`. -/
theorem h_two_mul {m : ℕ} (hm : Odd m) : h (2 * m) = 2 * h m := by
  unfold h
  rw [card_divisors_two_mul hm]
  ring

/-- No number `≡ 2 (mod 4)` is a perfect square. -/
theorem not_isSquare_of_mod_four {n : ℕ} (hn : n % 4 = 2) : ¬ IsSquare n := by
  rintro ⟨r, rfl⟩
  rcases Nat.even_or_odd r with ⟨k, rfl⟩ | ⟨k, rfl⟩ <;> ring_nf at hn <;> omega

/-- The highway step: if `n ≡ 2 (mod 4)` and `n / 2` is not a square, then `h n ≡ 2 (mod 4)`. -/
theorem h_mod_four {n : ℕ} (hn : n % 4 = 2) (hsq : ¬ IsSquare (n / 2)) : h n % 4 = 2 := by
  obtain ⟨m, hm, rfl⟩ : ∃ m, Odd m ∧ n = 2 * m := ⟨n / 2, ⟨n / 4, by omega⟩, by omega⟩
  rw [h_two_mul hm]
  have hsq' : ¬ IsSquare m := by simpa [Nat.mul_div_cancel_left m (by norm_num : 0 < 2)] using hsq
  obtain ⟨t, ht⟩ := even_card_divisors_of_not_isSquare hsq'
  obtain ⟨k, rfl⟩ := hm
  unfold h
  rw [ht]
  omega

/-- If `n ≡ 2 (mod 4)` and `n / 2` is a square, then `n = 2 s²` with `s` odd. -/
theorem exit_form {n : ℕ} (hn : n % 4 = 2) (hsq : IsSquare (n / 2)) :
    ∃ s, Odd s ∧ n = 2 * s ^ 2 := by
  obtain ⟨s, hs⟩ := hsq
  refine ⟨s, ?_, by rw [sq, ← hs]; omega⟩
  rcases Nat.even_or_odd s with ⟨k, rfl⟩ | hodd
  · exfalso; ring_nf at hs; omega
  · exact hodd

/-- **Highway lemma.** If some orbit term `h^[i] a` is `≡ 2 (mod 4)` and a later term
`h^[j] a` (`i ≤ j`) is a perfect square, then some term `h^[l] a` with `i ≤ l < j`
equals `2 s²` with `s` odd. -/
theorem highway_exit (a : ℕ) :
    ∀ d i, (h^[i] a) % 4 = 2 → IsSquare (h^[i + d] a) →
      ∃ l, i ≤ l ∧ l < i + d ∧ ∃ s, Odd s ∧ h^[l] a = 2 * s ^ 2 := by
  intro d
  induction d with
  | zero =>
    intro i hi hsq
    exact absurd hsq (not_isSquare_of_mod_four hi)
  | succ d ih =>
    intro i hi hsq
    by_cases hx : IsSquare ((h^[i] a) / 2)
    · obtain ⟨s, hs, he⟩ := exit_form hi hx
      exact ⟨i, le_rfl, by omega, s, hs, he⟩
    · have hnext : (h^[i + 1] a) % 4 = 2 := by
        rw [Function.iterate_succ_apply']
        exact h_mod_four hi hx
      have hsq' : IsSquare (h^[(i + 1) + d] a) := by
        rwa [show i + 1 + d = i + (d + 1) by omega]
      obtain ⟨l, hl1, hl2, s, hs, he⟩ := ih (i + 1) hnext hsq'
      exact ⟨l, by omega, by omega, s, hs, he⟩

/-- `h` preserves parity away from squares. -/
theorem h_mod_two {n : ℕ} (hsq : ¬ IsSquare n) : h n % 2 = n % 2 := by
  obtain ⟨t, ht⟩ := even_card_divisors_of_not_isSquare hsq
  unfold h; rw [ht]; omega

/-- The exit point `2 s²` (`s` odd) really leaves the highway: `h (2 s²) ≡ 0 (mod 4)`. -/
theorem h_two_mul_sq_mod_four {s : ℕ} (hs : Odd s) : h (2 * s ^ 2) % 4 = 0 := by
  have hs2 : Odd (s ^ 2) := hs.pow
  rw [h_two_mul hs2]
  obtain ⟨t, ht⟩ := odd_card_divisors_sq hs.pos
  obtain ⟨k, hk⟩ := hs2
  unfold h; rw [ht, hk]; omega

/-- The first step out of `2 s²` jumps by at least `6` when `s > 1`, so the negative Pell
values `k² = 2 s² + 2` are never hit from `2 s²`. -/
theorem h_two_mul_sq_ge {s : ℕ} (hs : Odd s) (h1 : 1 < s) : 2 * s ^ 2 + 6 ≤ h (2 * s ^ 2) := by
  have hs2 : Odd (s ^ 2) := hs.pow
  rw [h_two_mul hs2]
  have hsub : ({1, s, s ^ 2} : Finset ℕ) ⊆ (s ^ 2).divisors := by
    intro d hd
    simp only [Finset.mem_insert, Finset.mem_singleton] at hd
    rw [Nat.mem_divisors]
    refine ⟨?_, by positivity⟩
    rcases hd with rfl | rfl | rfl
    · exact one_dvd _
    · exact dvd_pow_self _ two_ne_zero
    · exact dvd_rfl
  have h3 : ({1, s, s ^ 2} : Finset ℕ).card = 3 := by
    have hs1 : s ≠ 1 := by omega
    have hss : s ≠ s ^ 2 := by nlinarith
    have h1s : (1 : ℕ) ≠ s ^ 2 := by nlinarith
    rw [Finset.card_insert_of_notMem (by simp [hs1.symm, h1s]),
      Finset.card_pair hss]
  have := Finset.card_le_card hsub
  unfold h; omega

/-- `highway_exit` with explicit indices `i ≤ j`. -/
theorem highway_exit_between (a i j : ℕ) (hij : i ≤ j)
    (hi : (h^[i] a) % 4 = 2) (hj : IsSquare (h^[j] a)) :
    ∃ l, i ≤ l ∧ l < j ∧ ∃ s, Odd s ∧ h^[l] a = 2 * s ^ 2 := by
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hij
  exact highway_exit a d i hi hj

end Erdos414
```
