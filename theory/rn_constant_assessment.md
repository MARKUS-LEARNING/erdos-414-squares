---
name: rn_constant_assessment
description: Can the H66 bound R(N) < 0.742 log N be lowered? English summary of its proof; why its method stops at 0.741
---
# The H66 bound R(N) ≤ (0.741… + o(1)) log N: summary and limits (2026-12-28)

R(N) is the number of merging classes (components of the graph n → h(n)) that meet [1, N]. Erdős #414
says R(N) = 1. Li (arXiv 2606.17926, Thm 3.4) proves R(N) ≤ log N + O(1). Hyp6666 (`notes/primorial-cuts.md`,
claimed, unrefereed) proves limsup R(N)/log N ≤ e^{−γ}(2u − 1 − u log u) = 0.7410…, u = 2 log 2.
Audit track 13 asked whether we can lower this constant. **Short answer: not with this method.**
The reasons are below; they are Heuristic (leading-order analysis), not a proof of optimality.

## 1. The H66 proof in five lines (our English summary; read in full 2026-12-28)
1. **Crossings.** For any x > N, each class meeting [1, N] has an orbit that crosses x, and different
   classes cross by different edges m → h(m), m < x ≤ h(m). So R(N) ≤ C(x) := #{m < x : h(m) ≥ x}.
2. **Average over a window.** Average C over the points t + 1, …, t + H, H = (log X)^B. A source m pays
   at most τ(m)/H. So R ≤ 1 + F_t + H⁻¹ Σ_{−U≤d<H, d≠0} τ(t + d), where F_t counts far-left sources
   (d < −U) and the 1 is the source m = t.
3. **Primorial centre.** Take t ≡ 0 (mod Q), Q = ∏_{p≤y} p^{1+⌊log H/log p⌋}, y = c log X. Then the
   y-smooth part of t + d is exactly the y-smooth part g of d, and E τ(t + d) ≈ τ(g)·(φ(P)/P) log X with
   φ(P)/P ~ e^{−γ}/log y.
4. **Smooth parts of small numbers.** The mean over d ≤ H of τ(g) is A(H, y) ~ (2B − 1 − B log B) log y,
   because g ≤ |d| ≤ H. A random section would give e^{γ} log y instead, which is Li's constant 1.
5. **The far left.** F_t = o(log X) needs U = H/log log X ≥ (log X)^{2 log 2 + ε}, so B > 2 log 2.
   Letting B ↓ 2 log 2 gives e^{−γ}(2u − 1 − u log u).

## 2. Why the method stops there (Heuristic)
- **Step 3 is already optimal among centres.** In any window of H consecutive integers, each prime power
  p^e ≤ H divides about H/p^e of them, whatever t is. The only freedom is at prime powers above H, and
  t ≡ 0 (mod Q) removes them all: no smooth part in the window exceeds H. So no other choice of
  residues for t lowers the window mean of τ(smooth part).
- **Taking the best single point does not help at leading order.** R ≤ min_x C(x) is stronger than the
  window average. But C(x) = Σ_{e≥1} 1{τ(x − e) ≥ e}, and its mean is the τ-mass of the sources sorted by
  how far they jump. Sources at distance e have smooth parts of numbers of size e. The τ-mass of a
  y-rough number at height X sits where its number of prime factors is Poisson(2L) (size-biased),
  L ≈ log log X. So the jump lengths that carry the mass are e = (log X)^{2 log 2 + o(1)} = y^{2 log 2 + o(1)},
  the same scale as H in the limit B ↓ 2 log 2. A single point therefore sees the same smooth-part law
  as the window, and the constant is the same.
- **Capping the cost at min(H, τ(m)) does not help.** It gains the mass above H. Step 5's far-left term
  loses the mass above U. With H and U at the mass centre, both are half the mass. With B fixed above
  2 log 2, both are negligible.
- **What would beat it.** Only information that two crossing edges belong to the *same* class, i.e. merging.
  This is H66's own closing diagnosis: their multi-layer valley construction merges k^d sources but only
  at a fraction X^{−1/2+o(1)} of centres, too few to move the average (`notes/CLOSEOUT.md` item 1).

## 3. Verdict for our plan
Drop track 13 unless a merging idea appears. A lower constant from crossing counts alone would need the
smooth parts of a window to be smaller than those of the integers 1, …, H, and they cannot be.

## What would change our mind
A centre family where the τ-mass of jumps concentrates below (log X)^{2 log 2} (for example, by
restricting to sources whose rough part has few prime factors), together with a way to bound the
remaining sources; or any usable lower bound for the number of merges among crossing edges at a point.
