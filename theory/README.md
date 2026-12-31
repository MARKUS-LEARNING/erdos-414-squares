# theory/: what to read, and in what order

Each file is **frozen** once merged. Corrections go in `corrections/` (dated), and newer files supersede older ones. This index says which file is current.

## December 31 review

Start with the [correction ledger](../corrections/2026-12-31_review.md) for amendments to the frozen notes, including the interpretation of P53 and the depth estimates. [Square-shift patterns](square_shift_patterns.md) replaces the withdrawn Proposition S⁻ sketch. See the [current assessment](../docs/STATUS_2026-12-29_414.md) for prior art and the open problems.

## Track A: collapse depth d(k) (Li's annular framework)

**Current claim (Proved (informal), candidate, not expert-reviewed).** d(k) ≥ (log k)^{1−o(1)} for infinitely many k. More precisely, d(k) ≥ log k · exp(−A log log k / log log log k).

Reading order for an expert:
1. `D_proof_v2.md`: the elementary proof of unbounded depth via long feederless runs. §8 lists the expert hotspots.
2. `../corrections/2026-12-20_v2-layer-cake.md` and `..._closed.md`: the K₀ = 2^{33} fix, now closed in Lean.
3. `D_near_log.md`: polylog CRT primes give the (log k)^{1−o(1)} exponent.
4. `D_endpoint_chain.md`: Regime 3 written out step by step (endpoint term, uniform Lemma P′). It replaces D_proof_v2 §6.3 and D_near_log §3; see `../corrections/2026-12-21_endpoint-term.md`.

Superseded, kept as the record:

| File | Superseded by | Why |
|---|---|---|
| `B2_feederless_runs_v1.md`, `B2_feederless_runs.md` | `D_proof_v2.md` | Used Henriot's erratum and Shiu. These are now replaced by elementary arguments |
| `B2_quantitative.md` (exponent 1/3) | `B2_half.md` | Diagonal kills |
| `B2_half.md` (exponent 1/2) | `B2_one.md` | Averaging over CRT primes |
| `B2_one.md`, `R3_elementary.md` | `D_proof_v2.md` | Consolidated |
| `D_unbounded_depth_draft.md`, `D_full_proof.md` | `D_proof_v2.md` | Earlier consolidations |
| `B2_ledger.md` | (audit record) | Dependency ledger for the Henriot/Shiu route, kept for the audit trail |

## Track B: Li's exit sets E_k

**Start here:** `exit_sets_note.md`, then `active_deficits_loglog.md` (Theorem 4′ sharpens Theorem 4 to K log K·log log K). `exit_sets_note.md` is a self-contained note with Theorems 1, 3 and 4, the corrected T2, the Lean map and an expert checklist. The files below are the record it was assembled from.
- `orbit_gap_dynamics.md`: Track C. The lower-runner race (Li §9) with Known and Formalized pieces, exploratory race statistics, and open targets.
- `solution_blueprint.md`: **what a full proof of #414 must contain**, with each part marked Known, ours or open; the hardest obstruction (exact landing, the parity barrier); and the almost-all assessment. Read this first if you are new.

**Current claim (Proved (informal), candidate, not expert-reviewed).** Σ_{k≤K} |E_k| ≥ K(log K)^{1−o(1)}.

1. `exit_sets_grow.md`: Lemmas A, B and C. Theorem 1 (|E_k| → ∞ for almost all k; the qualitative version has prior art, trureturing#25602). Theorem 2 (exponent log 2).
2. `../corrections/2026-12-21_exit-sets.md`: repairs (character-sum chain, small k, μ_j error).
3. `exit_sets_large_deviation.md`: Theorem 3, exponent 1 − o(1). It supersedes Theorem 2's exponent.
4. `../corrections/2026-12-21_T2-endpoint.md`: the Lemma T2 off-G endpoint is 2^{ω(e)}e/K, not 2^{ω(e)}/K (found by Jordan). Corrected, and the theorem survives.

6. `exit_sets_kubilius.md` (2026-12-22): Theorem 5, Σa_k ≫ K log K/log log K, and Theorem 3′, Σ|E_k| ≫ K log K/(log log K)^{3/2}. Sharpens Theorem 3's o(1).

5. `active_deficits_upper.md` (its closing "Numerics" heuristic, Σa_k ≈ 2K log K, was then refuted at K ~ 10⁵ by pre-registered P28: see `../predictions/RESULT_2026-12-21_p28.md`): Theorem 4, Σa_k ≪_δ K(log K)^{1+δ}. Together with Theorem 3, Σ|E_k| = K(log K)^{1+o(1)}.

## Orbit of 1 (squares)

[Orbit tails and doubled pairs](orbit_tail.md) strengthens the necessary condition in the frozen solution blueprint and gives a sufficient condition for square recurrence on one orbit.

`conjecture_E_anatomy.md`: where the loss in Conjecture E comes from (P39), and a multiplicity route.

`exit_sets_reviewer_note.md`: **expert-ready summary** of Track B (Theorems 3″, 5, 4′) with hotspots and reviewer questions.

`fed_squares_note.md`: **expert-ready version** of the L2 theorem with reviewer questions (start here).

`fed_squares_ggpy.md`: **L2 settled modulo GGPY (Known)**: infinitely many n with n + τ(n) a square, via three linear forms (Formalized as GGPY ⇒ L2 in FedGGPY.lean).

`orbit1_pell_note.md`: **self-contained write-up** of the orbit-of-1 census to 10¹³ and the Pell-near mechanism (2026-12-28).

`sigma_a_constant.md`: the constant in Σa_k; square-shift term (Proposition S); Conjecture C2 (C = 2).

`almost_all_reduction.md`: almost-all merging (blueprint L3/L4) and #414 each imply L2, infinitely many fed squares (Formalized in Feeding.lean); routes to L2. `route_large_primes.md`: why the log log losses in Track B resist elementary routes.

Conjecture A and its heuristic are in `../NOTES.md` §1–§12 and in the pre-registrations under `../predictions/`.
