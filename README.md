# Squares on the orbit of 1 under n ↦ n + τ(n) (Erdős Problem 414)

Spiro's map is h(n) = n + τ(n), where τ(n) is the number of divisors of n. [Erdős Problem 414](https://www.erdosproblems.com/414) asks whether any two orbits eventually meet. A key open step, the "square-hitting" question, asks whether the orbit of 1 (OEIS A064491) lands on infinitely many perfect squares. τ(n) is odd only when n is a square, so the orbit's parity can change only at squares.

This repository records **computations, a heuristic, a conjecture, and one Lean-verified lemma** about that question. It does **not** solve Problem 414.

Every claim carries one status label:
- **Known**: in the literature. The source is cited.
- **Formalized**: checked by Lean 4 with Mathlib, no `sorry`, standard axioms only.
- **Proved (informal)**: a written argument, not machine-checked.
- **Observed**: seen in computed data up to the stated bound.
- **Conjectured**: a precise statement that fits the data.

## Results at a glance

| Claim | Status |
|---|---|
| For odd m, h(2m) = 2h(m). The class n ≡ 2 (mod 4) (the "highway" H) is closed under h, except at n = 2s² with s odd. | Known ([Hyp6666/erdos-414-spiro](https://github.com/Hyp6666/erdos-414-spiro)); independently **Formalized** here |
| `highway_exit`: if an orbit term is ≡ 2 (mod 4) and a later term is a square, some term in between equals 2s² with s odd. | **Formalized** (`lean/E414/Highway.lean`) |
| The orbit of 1 hits exactly 19 squares below 1.1·10¹⁰. Their roots are 1, 2, 3, 8, 9, 28, 39, 172, 185, 364, 369, 2236, 2253, 3936, 3943, 17320, 17323, 43002, 43005. After 1 they come in pairs, an even square and then an odd one. | Observed (the pairing follows from parity) |
| **New (2026-12-20):** the orbit also hits 676284² = 457360048656 and 676289² = 457366811521. The exit is 2s² with s = 478205 = 5·7·13·1051, gap k² − 2s² = 4606, k ≡ 0 (mod 4). There are no other squares below 4.6·10¹¹, so the orbit has 21 squares below 4.6·10¹¹. | Observed (orb3; local path re-walked independently with sympy) |
| The orbit sits almost entirely on H, with visit density ρ_H ≈ c/ln X, c ≈ 3.6 (10⁷–10¹⁰). | Observed |
| An even square k² is reachable only on a short excursion that starts at 2s², so k² − 2s² must be small (≥ 6 and ≡ 2 mod 4), which forces k/s ≈ √2. Of 1,887 excursions below 1.1·10⁹, 63 had an even square in range and 8 hit it. | Observed. We found no earlier source (see "Novelty") |
| **Conjecture A.** If Q(X) is the number of squares on the orbit of 1 below X, then Q(X) = Θ(log X), with heuristic constant 12/(π²√2) ≈ 0.86 (uniform 2-adic weights). | Conjectured |
| Exact return criterion. For n = 2ᵃu (a ≥ 2, u odd), h(n) ≡ 2 (mod 4) iff (a+1)τ(u) ≡ 2 (mod 4). So: a ≡ 3 (mod 4) means return is impossible; a ≡ 1 (mod 4) (a ≥ 5) means return iff u is a square (e.g. 32 → 38); a even means return iff τ(u) ≡ 2 (mod 4). | **Formalized** (`highway_return_iff`, `_a3`, `_a1`, `_even`) |
| A 2-adic trap: excursions entering at 0 (mod 8) (τ(s²) ≡ 3 mod 4) run longer, because they spend many steps at odd v₂(n), where return to H is impossible (a ≡ 3 mod 4) or needs a square odd part (a ≡ 1 mod 4). A 3-adic bias: 38.9% of highway halves are ≡ 0 (mod 3). | Observed; heuristic model by Jordan |
| *Correction (20 Dec 2026):* an earlier version said steps at odd v₂ "cannot return to H". That is false: 18 → 24 → 32 → 38 returns from a = 5. Thanks to Jordan for the counterexample. | — |

Pre-registered test (20 Dec 2026, before the run passed 1.5·10¹⁰): **Q(10¹²) ≈ 23.**

Full notes, tables and caveats: [NOTES.md](NOTES.md).

## Novelty

We searched Li ([arXiv:2606.17926](https://arxiv.org/abs/2606.17926)), Mian–Siddique ([arXiv:2609.22298](https://arxiv.org/abs/2609.22298)), [Hyp6666/erdos-414-spiro](https://github.com/Hyp6666/erdos-414-spiro) (papers and Lean files), the erdosproblems.com page and forum, and general web search. None of them contains the √2 / 2s² excursion mechanism, the count of squares on the orbit of 1, Conjecture A, or the 2-adic and 3-adic statistics. That only means we did not find it. No expert has reviewed this work. Corrections are welcome.

## Reproduce

- `code/`: C programs, compiled with `gcc -O3 -fopenmp file.c -lm`. Use `orb3.c` for the orbit and excursion statistics (it can resume from a checkpoint) and `e414.c` for the all-starts merge check.
- `data/excursions_1.1e9.txt`: one excursion per line, with columns `s, τ(s²) mod 4, entry mod 8, steps, N_even, N_odd-v2, N_odd-number, span, in-span, k mod 4, square hits`.
- `lean/`: Lean toolchain `leanprover/lean4:v4.38.0-rc2`, Mathlib pinned in `lake-manifest.json`. Run `lake exe cache get && lake build`.

## Credits

Jordan ([MARKUS-LEARNING](https://github.com/MARKUS-LEARNING)) directed the project. Jordan derived the heuristic constant 12/(π²√2) and the 2-adic trap, 3-adic bias and v₂-contamination analyses, and corrected the target window and the Lean statement. Claude (Anthropic) wrote the computations, the novelty search and the Lean proof.
