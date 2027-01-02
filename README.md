# Erdős 414 · Squares on the orbit of 1

**Open.** For Spiro’s map h(n) = n + τ(n), where τ counts positive divisors, [Erdős Problem 414](https://www.erdosproblems.com/414) asks whether every two positive starting points eventually meet. We also ask whether the orbit of 1 hits infinitely many squares. Divisors pair up except at a square root, so each square hit flips the orbit’s parity.

## What the evidence establishes

| Status | Result | Inspect |
|---|---|---|
| Observed | The orbit of 1 hits 23 squares below 10¹³. | [Square list](data/orbit/p50/squares_orbit1_to_1e13.txt) · [Census](theory/orbit1_pell_note.md) |
| Finite lower bound | Nine further pairs give at least 41 square visits on the orbit of 1 through 2,426,768,360,172,821,889. Gaps between pairs remain unchecked. | [Exact visits and replay](theory/square_route.md) · [Lean implication](lean/E414/SquareRoute.lean) |
| Proved in Lean | Universal merging is equivalent to every odd start hitting a square **and** all positive multiples of four merging pairwise. | [Proof](lean/E414/OrbitTail.lean) · [Explanation](theory/orbit_tail.md) |
| Proved in Lean | Arbitrarily large odd m with both m and 2m on the orbit would imply infinitely many square hits. Existence of such unbounded pairs remains open. | [Doubling criterion](theory/orbit_tail.md) · [Exploratory data](data/orbit/shadow/) |
| Finite merging | Every positive start through 4,410,007,446,603,142,952 reaches 4,410,007,446,603,693,294. The next start misses this target. | [Finite check and limits](theory/large_odd_roots.md) · [Lean proof of the implication](lean/E414/Offset16.lean) |
| Conditional in Lean | Using Zheng’s linear-form theorem, every fixed positive depth occurs on paths into infinitely many even squares. These starts vary. | [Two-step proof and stronger statement](theory/square_trees.md) · [Lean deduction](lean/E414/SquareTrees.lean) |
| Conditional in Lean | Given the published admissible-triple sieve theorem, there is a fixed offset in {64, 256} that feeds arbitrarily large odd squares. For any chosen bound, these squares can be selected so every two-step entry exceeds the bound in at least one step. | [Statement and limits](theory/isolated.md) · [Proof](lean/E414/AdmissibleTriple.lean) |
| Weighted criterion | Universal merging is equivalent to arbitrarily high intervals where steps missing one common target cover less than the interval length, counted with multiplicity. | [Proof and experiments](theory/edge_loss.md) |
| Odd interval test | For every even a from 2 through 100,000, all odd starts strictly between a² and a²+a merged by (a+1)². In 6,807 cases all hit that square. | [Implication and limits](theory/shifted.md) |
| One-orbit reduction | Universal merging is equivalent to eventual mixing against the orbit of 1 at square cuts together with arbitrarily late visits to multiples of four. Both conditions remain open. | [Precise statement and local tests](theory/anchor_and_gates.md) |
| Conditional rigidity | If landing parity predicts eventual merging at all sufficiently late square cuts for each pair, failure of universal merging forces exactly two classes represented by an odd path and its double. | [Proof and finite test](theory/cut_rigidity.md) · [Corrections](corrections/confluence_review.md) |
| Parallel segments | Arbitrarily late stretches stay a square apart inside a single gap between squares. Even the intervening terms can avoid every square and doubled pair. | [Proof and limits](theory/parallel_segments.md) · [Lean builds](.github/workflows/parallel.yml) |
| Informal candidate | The original square-shift lower bound proof was withdrawn. Its replacement still needs analytic estimates beyond the formal counting lemmas. | [Replacement](theory/square_shift_patterns.md) · [Lean scope](lean/E414/SquareShift.lean) |

## Where to start

- **Review the mathematics.** Read the [corrections](corrections/2026-12-31_review.md) alongside the [status and prior work assessment](docs/STATUS_2026-12-29_414.md). The [theory guide](theory/README.md) separates current arguments from earlier drafts.
- **Check the proofs.** The [Lean guide](lean/README.md) lists theorem statements and assumptions. The [project imports](lean/E414.lean) show what builds together.
- **Reproduce a computation.** Find the [program](code/README.md), [data file](data/README.md) and [recorded commands](MANIFEST.md). The [prediction archive](predictions/) preserves original paths. See the [path changes](docs/PATHS.md).
- **Trace the history.** Consult the [research log](NOTES.md), [early results](docs/archive/RESULTS_2026-12-22.md), [dated reviews](docs/) and [correction history](corrections/).

## Verify from the repository root

```sh
python3 scripts/check_catalog.py
sha256sum -c predictions/SHA256SUMS
(cd lean && lake exe cache get && lake build && lake env lean CheckSquareShift.lean)
```

The checksum command covers the listed entries. The [early orbit result](predictions/RESULT_2026-12-21_orbit1e12.md) is outside that list. See the [automated checks](.github/workflows/ci.yml) for replay and proof checks.

## Credits

Jordan ([MARKUS-LEARNING](https://github.com/MARKUS-LEARNING)) directed the project. Jordan derived the heuristic constant 12/(π²√2) and the 2-adic trap, 3-adic bias and v₂-contamination analyses, and corrected the target window and the Lean statement. Claude (Anthropic) wrote the original computations, the novelty searches, the informal proofs and the Lean proofs. Codex (OpenAI) assisted with subsequent review, formalization and replay checks.
