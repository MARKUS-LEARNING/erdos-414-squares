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

## 2. Fed even squares near 2s²: what is proved and what is heuristic
For the orbit of 1, a square must lie a short distance after an exit 2s²:
- the orbit leaves the 2 mod 4 world at 2s² and moves among multiples of 4 for a distance Δ;
- it can hit k² only if 0 < k² − 2s² ≤ Δ.

**Proved (informal), elementary count bound.** Fix D. The set P_D = {(k, s) : 0 < k² − 2s² ≤ D} is a finite union of orbits of the unit 3 + 2√2. Its members up to X number O_D(log X). So any construction, GGPY or otherwise, gives at most O_D(log X) fed even squares at distance ≤ D from some 2s² up to X.

**Heuristic, not proved.** P_D is infinite, so this bound alone does not rule out infinitely many. A GGPY-style construction would need E2 values along the exponentially growing Pell sequences. Sieve and GPY methods give nothing there: it is a problem like asking for prime values along a Lucas sequence. We therefore treat the linear-form route as blocked, not disproved.

**What is left.** The excursion length Δ is unbounded along the orbit. For a "random" exit s, a square lies in (2s², 2s² + Δ] with probability about Δ/(2√2 s). That is the Diophantine content of Conjecture A. A proof would need the orbit's exits to be equidistributed in the fractional part of s√2 at scale 1/s. That is a dynamical statement, not a sieve one.

## 3. Equidistribution of exits (Observed, EXPLORATORY: this data was already seen, so this is not a test)
Data: `data/orbit/excursions_merged_to_1e12.txt` (orbit of 1 to 10¹²; column 1 is s, column 8 the excursion length, column 11 the hits).
- Statistic: u = (k² − 2s²)/(2√2 s), with k = ⌊s√2⌋ + 1. This is ≈ 1 − {s√2}.
- Over 40,264 distinct exits with s ≥ 100: Kolmogorov–Smirnov D = 0.0047, below the 5% critical value 0.0068.
- The fractions u < 0.01, 0.05, 0.1, 0.5 are 0.0100, 0.0494, 0.1006 and 0.5016.
- So the exits look uniform in {s√2}.

Ten excursions hit a square. Each had gap k² − 2s² below its length:
- s = 1, 5, 19, 121, 257, 1581, 2783, 12247, 30407, 478205;
- gaps 2 … 4606;
- lengths 16 … 6.8·10⁶.

A real test needs a fresh range, the orbit of 1 beyond 10¹², which is expensive. The alternative is independent walks started at fresh 2s² exits, pre-registered first.

## 4. Designing a fresh test: excursions from Pell-near exits (exploratory, 2026-12-26)
Command: `python3 code/feeding/p38x/sel_pell_near.py 1000001 2000000 200000 | cut -d' ' -f1 | ./exsamp 2000000`, using `code/orbit/exsamp.c`, which is orbit-free. Data in `data/feeding/p38x/`.

We took all 12,249 odd s ∈ [10⁶, 2·10⁶] with gap g = k² − 2s² ≤ 2·10⁵, where k is the next even root. The Z-excursion from 2s² hit a square in 7 cases:

| g | excursions | hits | hit rate |
|---|---|---|---|
| < 1000 | 61 | 4 | 0.066 |
| 1000–3000 | 120 | 0 | 0 |
| 3000–10⁴ | 435 | 3 | 0.007 |
| ≥ 10⁴ | 11,633 | 0 | 0 |

For random s the mean excursion span is 3.7·10³, against gaps of order s ≈ 10⁶. So **square hits come almost entirely from Pell-near exits (g ≲ 10⁴)**.

A pre-registered fresh test of the landing rate needs about 10³ Pell-near exits at s ≈ 10⁷–10⁸ to expect around 10–20 hits. That is feasible, but the Poisson band would be wide (±60%), so we have not frozen it. The informative quantity for Conjecture A remains the orbit-level count Q(X); the P1/P4 pre-registrations already track it.
