# Corrections, 2026-12-20 (response to Jordan's review of commit 93f0bb5)

Each item says who caught it and what changed. NOTES.md §9 was a working note, not a frozen file. It has been edited, and this file records each change.

1. **Run histogram off by one** (Jordan caught it). §9 gave 15,107 runs of length 1; the correct number is 15,108.
   Cause: my run-counting loop did not close the run still open at j = 10⁵ (j = 100000 is feederless). Fixed in code/feeders/score_b.py.
2. **Completeness of feeder search, and documentation** (Jordan caught the documentation gap). The data were complete, but nothing in the repo showed it.
   - feed2 was run as `./feed2 100000 3000 x x`, so D = 3000.
   - For n < 10¹⁰, the maximum of τ(n) is 2304, reached at 6983776800. This is Known from the highly composite number tables, OEIS A002182 and A002183. So D = 3000 is complete.
   - Odd d never needs checking. If τ(j² − d) = d with d odd, then j² − d = m² is a square, and τ(m²) < 2m + 1 ≤ j² − m² = d. (Proved, routine.)
   - A second, independent program (feed3: an incremental sieve with D = 6720) reproduces feeder_counts_1e5.txt byte for byte.
   - For 10⁵ < j ≤ 10⁶ we used D = 6720, which is the maximum of τ(n) for n < 10¹² (reached at 963761198400; Known, same tables). The fully provable bound D = 2j (from τ(n) < 2√n) is too slow at this size. So completeness there relies on the cited tables, and feed3 prints a warning saying so.
3. **ann.c capacity bugs** (Jordan caught them). It wrote act[na++] before checking capacity, and on depth overflow it still wrote a file containing zeros.
   - It now checks before writing, exits with codes 2/3/4, and writes no output file if any front is unresolved.
   - Output for K = 5000 is unchanged (cmp identical). No earlier run hit either limit (max d = 141 < 390).
4. **Labels softened** (Jordan's point). The geometric run law and the log₃ K longest-run estimate are now labelled **Heuristic** (independence model), not consequences of the data.
   The CRT (Chinese Remainder Theorem) remark is reworded: the *obvious* construction fails. That does not show no construction exists.
5. **B split into B1 and B2** (Jordan's point; agreed).
   - B1: infinitely many feederless squares.
   - B2: arbitrarily long runs of consecutive feederless squares.
   - B2 ⇒ B1, but not conversely. Only B2 gives limsup d = ∞ through the parity-freeze route.
