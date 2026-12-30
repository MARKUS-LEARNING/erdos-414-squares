# P53 result: convolution pieces for squares (2026-12-30)
Prereg: `PREREG_2026-12-30_p53_sparsity.md` (SHA-256 9dcc4ce5…, committed 37af7c9 before any run).

Commands (container, gcc -O2; Python 3 + numpy):
- `code/p53/pieces.c`: `pieces X 2 3 5 6 7` for X = 10⁶ (0.08 s), 10⁷ (1.5 s), 10⁸ (37 s).
- `code/p53/pieces.py` (independent sieve: Ω by prime powers): X = 10⁶ (15 s), 10⁷ (153 s).
- Outputs `data/p53/*`. C and Python files are byte-identical at 10⁶ and 10⁷.

| check | prediction | outcome |
|---|---|---|
| (a) Σ_M S_M = T and T direct | exact | PASS, all 15 pairs |
| (b) median_M \|S_M\|/√X ∈ [0.1, 10] | all pairs | PASS 15/15 (range 0.32–0.84) |
| (c) \|T\|/X^{1/4} ∈ [0.05, 20] | ≥ 13/15 | PASS 15/15 (range 0.11–1.60) |
| (d) max_M \|S_M\|/\|T\| ≥ 10 | ≥ 13/15 | PASS 15/15 (range 69–1716) |

Reading (Observed, X ≤ 10⁸): the dyadic pieces of the identity 1_□ = λ * 1 have size about 0.5√X each,
which is already the trivial bound for T = Σ_{k≤√X} λ(k² − j); T itself is about X^{1/4} (Chowla-random size).
So bounding the pieces separately cannot prove anything about T, even with square-root cancellation in each
piece. The 2026 Type II method saves only (log X)^{−D} per piece. This is the sparsity obstruction of
`theory/R2_transfer_map_2026-12-30.md` §3.
