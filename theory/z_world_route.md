# Fed even squares near 2s², and the P37c deficit (2026-12-26, exploratory)

## 1. Why the GGPY squares have only 0.70 other feeders (Observed, exploratory, not pre-registered)
Command: `gcc -O2 code/feeding/p38x/fcount.c -o fcount && ./fcount 200000 18600000 < data/feeding/p38x/<set>.txt`. The window is W = 2·10⁵, and every feeder has τ < 2·10⁵. Roots m lie in [2.3·10⁶, 1.85·10⁷].

| set (600 roots each, seeded) | mean F(m²) |
|---|---|
| random odd m | 0.973 |
| m ≡ 53, 61, 69 (mod 2310), 200 each | 0.958 |
| m = 2310x + 53 with L₁, L₂ free of primes ≤ 100 (rough, not necessarily E2) | **0.692** |

- **The residue classes are not the cause** (0.96 vs 0.97).
- **The roughness condition is** (0.69). Requiring m − c and m + c to have no small prime factors forbids m² ≡ c² (mod p) for every small p outside 15·77. That shifts the residues of m² − j modulo small primes, and so the chance that τ(m² − j) = j.
- This matches P37's 0.696. It is a post hoc explanation from one exploratory run.
- **Next test:** pre-register F for rough roots of the other two pairs at a new size, with the rough-model value as the prediction.

## 2. Fed even squares near 2s²: the linear-form route is dead (Proved (informal), elementary)
For the orbit of 1, a square must lie a short distance after an exit 2s²:
- the orbit leaves the 2 mod 4 world at 2s² and moves among multiples of 4 for L steps;
- it can hit k² only if 0 < k² − 2s² ≤ L·μ =: D.
- With D fixed, k² − 2s² = d ∈ (0, D] is a Pell-type equation. Its solutions (k, s) form finitely many orbits under the unit 3 + 2√2, so there are O_D(log X) of them up to X.
- A GGPY triple makes k run through linear progressions in a free variable x. A progression meets the exponentially sparse Pell set only O(log) times. So no linear-form construction gives infinitely many fed even squares at bounded distance from 2s².

**What remains.**
- The excursion length L is unbounded along the orbit.
- For a "random" exit s, the chance that some k² lies in (2s², 2s² + D] is about D/(2√2 s). That is the Diophantine content of Conjecture A.
- A proof would need the orbit's exits s to be equidistributed in the fractional part of s√2, at scale 1/s. That is a dynamical statement, not one about sieves.
- **Status of Layer 2 for the orbit of 1:** open. We found no construction route. The question is equidistribution of exits.
