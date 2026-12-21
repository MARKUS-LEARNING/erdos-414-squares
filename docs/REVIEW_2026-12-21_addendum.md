# Review addendum: PRs 21–26 (2026-12-21)

`docs/REVIEW_2026-12-21.md` was written before PRs 21–26 and is **superseded where it differs from this file**. It is not edited, because it is a dated record. Each entry below gives its status label.

- **PR 21:** the T2 endpoint is corrected to 2^{ω(e)}e/K (Jordan's catch). Window.lean is Formalized.
- **PR 22:**
  - PeriodCount.lean, R_T ≤ 2^{ω(e)}e: Formalized.
  - P27: three of the four predictions passed; H2 failed.
  - Theorem 4, Σa_k ≪_δ K(log K)^{1+δ}: Proved (informal), candidate.
  - P28: both predictions failed.
- **PR 23:** `theory/exit_sets_note.md`, the self-contained note for an expert.
- **PR 24:** Theorem 4′, Σa_k ≪ K log K log log K: Proved (informal), candidate.
- **PR 25:**
  - P29: squares passed, non-squares failed.
  - (AV) step 5 was audited against Strömbergsson's notes (Pólya–Vinogradov Thm 17.1, Siegel–Walfisz Thm 16.4): correct, with three small repairs. Our own audit, not an outside review.
- **PR 26:**
  - P30: all four predictions passed. The Kubilius cutoff explains most of the P29 drift.
  - Track C note `theory/orbit_gap_dynamics.md`. The race recurrence is Known (Li §9).
  - Race.lean: `race_terminates_iff` and `race_gap_parity` are Formalized.

**Current verdict, unchanged:** no result yet meets the bar for a public claim. The best candidates are Theorems 3 and 4′ (A(K) = K(log K)^{1+o(1)}). They need an outside expert.
