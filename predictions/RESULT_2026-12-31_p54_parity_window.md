# P54 result: the parity-only window for the constant in C2 (2026-12-31)
Prereg: `PREREG_2026-12-31_p54_parity_window.md` (commit cddb3ea, before any computation).

Commands (gcc -O2; Python 3 + numpy + sympy):
- (a) `python3 code/p54/poisson.py` → `data/p54/poisson.txt`.
- (b) `win int 1000000000 10000000`, `win int 1000000000000 10000000` (0.7 s each) → `int9_c.txt`, `int12_c.txt`;
  check `win int 1000000000 1000000` vs `python3 win.py int 1000000000 1000000`: byte-identical.
- (c) `win fam 1000000 100000 6720` (max τ found 6048) → `famL_c.txt`; check `win fam 100000 10000 2400` vs
  `famchunk.py` (Python, sympy factorint, 4 parallel chunks, j ≤ 1764 = last j with τ ≥ j): byte-identical on all 1764 rows.

| check | prediction | outcome |
|---|---|---|
| (a) Poisson Δ_P → 1/3 | \|Δ_P(100) − 1/3\| < 0.02; within 0.05 for λ₀ ≥ 30 | **PASS** (0.33333; in fact Δ_P = 1/3 + (2/3)e^{−3λ₀} exactly, see theory note §2) |
| (b) integers, split-half Δ ∈ [0.15, 0.40] | x = 10⁹, 10¹² | **FAIL**: 0.109, 0.105 |
| (c) family Δ within 30% of (b) at 10¹² | | **FAIL**: 0.148 vs 0.105 (+41%) |

Why (b) failed (exploratory, after seeing the data): prime squares give τ factors 3 with λ = +1. This smears the
dyadic sign pattern that the squarefree model has. A Poisson model that includes squarefull parts gives 0.115 at
λ₀ = 3.3 (`code/p54/smeared.py`). The prediction used the squarefree model only. That was our error.

Post hoc (exploratory, not preregistered): if the adversary's signs may also depend on the class (τ, λ) of the
W-smooth part (information a sieve has), the window returns to about 1/3. Integers near 10¹², split-half over two
disjoint 2·10⁶ blocks: 0.315 (W = 10), 0.330 (W = 30), against 0.105 for W = 1. Family k² − j, k ∈ [10⁶, 10⁶ + 10⁵),
W = 10: 0.303 (`win famw …`, `famLw10.txt`). The smooth part's λ-bias stays at noise level for W ≤ 30 (weighted
|E λ(r) | class| ≤ 0.0025). At W = 100 it is 0.013, so W = 100 is not used.
