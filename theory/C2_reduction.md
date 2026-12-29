---
name: C2_reduction
description: What a proof of Conjecture C2 (Σa ~ 2K log K) needs; reformulation; why sieve methods cannot give the constant
---
# Conjecture C2: reformulation and the input it needs (2026-12-29)

C2 (`theory/sigma_a_constant.md`): Σ_{k≤K} a_k ~ 2K log K. Proposition S shows the square shifts are
o(K log K). What is missing is the upper bound Σ N_k ≤ (2 + o(1))K log K for the non-square shifts.
(The matching lower bound has the same difficulty.) Status labels as in the project rules.

## 1. Reformulation (Formalized: lean/E414/Crossing.lean)
Let C(y) = #{m < y : m + τ(m) ≥ y}, the number of edges m → h(m) that pass over or land on y.
This is the quantity in Li's and Hyp6666's component bound (R(N) ≤ C(y) for every y > N).
1. Σ_{k≤K} a_k = Σ_{k≤K} C(k²), since an edge reaching k² from below starts in ((k−1)², k²).
2. C(y + 1) = C(y) + 1 − F(y), where F(y) = #{m : h(m) = y} (feeders of y).
3. Σ_{y≤x} C(y) = Σ_{m<x} min(τ(m), x − m) = x log x + O(x), so the mean of C is log y + O(1).

So **C2 says exactly that crossing counts at the squares have the same mean as at all integers**,
log(k²) = 2 log k. The square shifts push C(k²) up (Proposition S bounds by how much); the non-square
shifts push it down (the depletion θ in P51). C2 says both effects are o(log k).

## 2. What is reachable (Heuristic sketch, each step standard)
Write n = k² − j = a·b, with a the x^ε-smooth part and b the rough part (all prime factors > x^ε),
x = K². Then τ(n) = τ(a)τ(b).
- **Small primes.** The law of a, jointly over k ≤ K and j in a block, is given by the fundamental lemma
  of sieve theory. The pairs (k, j) have level of distribution K^{1−ε}: for d ≤ K^{1−ε},
  #{k ≤ K, j ≤ J : d | k² − j} = (K/d)·N_d(J) + O(N_d(J)), N_d(J) = #{x mod d : x² mod d ∈ [1, J]}.
- **Mean of the rough part.** τ(b) counts the divisors of b made of large primes. They pair up
  (e ↔ b/e), so only e ≤ √b ≤ K is needed, which is inside the level above. Summing the error
  O(N_d(J)) over d ≤ K gives O(KJ), against a main term ≍ KJ log K. So E τ(b) on the family is computable.
- **What linearity buys.** If the number r = Ω(b) of large prime factors were independent of the block of j,
  then Σ_j 1{τ(a)2^r ≥ j}, summed over all blocks, would depend on the law of r only through E 2^r,
  which is the reachable mean above. That gives C2.

## 3. Where it breaks: parity (Heuristic)
The family of (k, j) gives counts by r only up to the parity of r: sieve information fixes
Σ_r N_r(J) and Σ_r N_r(J)·2^r in each block J of shifts, but not the split between even and odd r. The
block contribution g_J(2^r) = #{j ∈ (J, 2J] : τ(a) ≥ j/2^r} is not linear in 2^r. So a split that varies
from block to block changes the total by a constant factor while keeping every sieve-visible statistic
fixed. (Selberg's example of the parity barrier is the same mechanism.) Hence:

**Assessment.** No sieve-based argument gives the constant 2. A proof of C2 needs a parity-breaking
input of this shape:

**Hypothesis Λ_sq.** Σ_{k≤K} Σ_{J<j≤2J} λ(b(k² − j)) = o(KJ), uniformly for J ≤ (log K)^A, where λ is
Liouville's function and b(n) the x^ε-rough part of n.

This is a Chowla-type statement for the quadratic family k² − j, averaged over a polylogarithmic range of
shifts. We found no result of this strength. Known averaged results need much longer ranges of shifts or
coefficients (literature log, 2026-12-29). Chowla for a single quadratic such as n² + 1 is open.

## 4. Consequences for the plan
- C2 stays **Conjectured**, with strong numerical support (P51) and Proposition S proved.
- Track B, L2, C2 and Conjecture A all stop at the same wall. Each needs exact information about the
  large prime factors of values of quadratic polynomials near squares (parity). This matches the
  blueprint's "hardest obstruction" (`theory/solution_blueprint.md` §2) and Hyp6666's closing diagnosis.
- Reachable, but smaller, steps: (a) a lower bound Σ S_k ≫ X(log X)^{2√2−2−ε}, so that the square term is
  ≍; (b) an explicit constant C′ with Σa_k ≤ (C′ + o(1))K log K from the sieve information in §2 (the best
  constant obtainable under every parity split).

## What would change our mind
An averaged Chowla or Bateman–Horn theorem for k² − j over j ≤ (log K)^A; or an argument that the block
dependence in §3 is controlled by a parity-free quantity (for example, by a second divisor-type moment
computable at level K).
