# Theory guide

The research notes are frozen after merge. This guide tracks reading order. Apply [dated corrections](../corrections/) before relying on any manuscript. Start with the [December 31 amendments](../corrections/2026-12-31_review.md) and [prior work assessment](../docs/STATUS_2026-12-29_414.md).

## Square recurrence and merging

See [nine square pairs on the orbit of 1](square_route.md) for exact entries above the earlier census and the limits of the lower bound.
See [odd ancestors and even square entry](split_gate.md) for a test that also excludes candidates.
[Reverse cuts](reverse_cut.md) test square coverage without a local merging assumption.
[Three failure modes](lane_cut.md) separate odd misses, late arrivals and overshoots.
[The Pell sieve](pell_cut_sieve.md) bounds the number of even square targets with very short reverse cuts.
[Even-square entries](even_fed.md) give a quantitative lower bound for the separate one-step question.
[Arbitrary finite square-entry trees](square_trees.md) give infinitely many two-step entries using Zheng’s linear-form theorem. See the [sieve details](square_trees_sieve.md).

See [isolated direct steps](isolated.md) for the limits of bounded incoming jumps at odd squares.

See [large odd roots](large_odd_roots.md) for the largest verified prefix here and its exact boundary for the chosen target.

See [offset 16](offset16.md) for a factorization test, an 88-step counterexample and a conditional ancestor criterion.

See [weighted crossing tests](edge_loss.md) for the equivalence with universal merging and the gap between feeding and reaching a square.

See [short intervals](short_window.md) for the earlier prefix check and the direct predecessor counterexample at root 603.

See [even gates](even_gates.md) for the doubled-square condition, finite prefix checks and the 33 odd-gate retries.

See [gate descent](gate_descent.md) for the implication to a smaller odd gate and counterexamples in the reverse direction.

See [shifted cuts and odd intervals](shifted.md) for the restricted crossing argument and the 50,000-root scan.

See [the one-orbit reduction and two-interval test](anchor_and_gates.md) for the current proof targets and the classification of all 221 missed deadlines.

Start with [cut rigidity](cut_rigidity.md) for the distinction between the [same-parity equivalence](same_parity_confluence.md) and the open condition at square heights. See [measurement corrections](../corrections/confluence_review.md).

[Parallel segments](parallel_segments.md) proves a local limitation on the square-difference method and separates even from odd displacements.

1. [The orbit of 1](orbit1_pell_note.md) gives the finite census and Pell observations. See [landing analysis](pell_landing.md) for details.
2. [Orbit tails and doubling](orbit_tail.md) strengthens the [solution blueprint](solution_blueprint.md). The [Lean proof](../lean/E414/OrbitTail.lean) isolates what would suffice for infinitely many square hits.
3. [Worlds](layer2_worlds.md), [the Z route](z_world_route.md) and [gap dynamics](orbit_gap_dynamics.md) describe other approaches.
4. [Almost-all reduction](almost_all_reduction.md), [fed squares](fed_squares_note.md) and [the three-form argument](fed_squares_ggpy.md) concern squares with predecessors. Their presence somewhere in the graph leaves membership in the orbit of 1 open.

## Active deficits and the proposed constant 2

Start with [the reduction](C2_reduction.md) and [the replacement square-shift argument](square_shift_patterns.md). The lower-bound proof in [the earlier plan](C2_next_steps_2026-12-29.md) was withdrawn. See [formal counting lemmas](../lean/E414/SquareShift.lean) for the precise hypotheses.

[Rough-parity control](rough_parity_control.md) applies the joint Dickman law to a progression at offset four.

For background see [the constant](sigma_a_constant.md), [transfer map](R2_transfer_map_2026-12-30.md), [parity methods](parity_wall_methods_2026-12-30.md) and [constant assessment](rn_constant_assessment.md).

## Track A: collapse depth d(k) (Li's annular framework)

**Informal candidate awaiting expert review.** d(k) ≥ (log k)^{1−o(1)} for infinitely many k. More precisely, d(k) ≥ log k · exp(−A log log k / log log log k).

Reading order for an expert:
1. [D_proof_v2.md](D_proof_v2.md): the elementary proof of unbounded depth via long feederless runs. §8 lists the expert hotspots.
2. [2026-12-20_v2-layer-cake.md](../corrections/2026-12-20_v2-layer-cake.md) and [closure](../corrections/2026-12-20_v2-layer-cake_closed.md): the K₀ = 2^{33} fix, now closed in Lean.
3. [D_near_log.md](D_near_log.md): polylog CRT primes give the (log k)^{1−o(1)} exponent.
4. [D_endpoint_chain.md](D_endpoint_chain.md): Regime 3 written out step by step (endpoint term, uniform Lemma P′). It replaces D_proof_v2 §6.3 and D_near_log §3; see [2026-12-21_endpoint-term.md](../corrections/2026-12-21_endpoint-term.md).

Superseded, kept as the record:

| File | Superseded by | Why |
|---|---|---|
| [B2_feederless_runs_v1.md](B2_feederless_runs_v1.md), [B2_feederless_runs.md](B2_feederless_runs.md) | [D_proof_v2.md](D_proof_v2.md) | Used Henriot's erratum and Shiu. These are now replaced by elementary arguments |
| [B2_quantitative.md](B2_quantitative.md) (exponent 1/3) | [B2_half.md](B2_half.md) | Diagonal kills |
| [B2_half.md](B2_half.md) (exponent 1/2) | [B2_one.md](B2_one.md) | Averaging over CRT primes |
| [B2_one.md](B2_one.md), [R3_elementary.md](R3_elementary.md) | [D_proof_v2.md](D_proof_v2.md) | Consolidated |
| [D_unbounded_depth_draft.md](D_unbounded_depth_draft.md), [D_full_proof.md](D_full_proof.md) | [D_proof_v2.md](D_proof_v2.md) | Earlier consolidations |
| [B2_ledger.md](B2_ledger.md) | (audit record) | Dependency ledger for the Henriot/Shiu route, kept for the audit trail |

## Track B · Exit sets

Read the [frontier audit](audit_hyp6666_frontiers.md) first for stronger prior claims and attribution. Our [reviewer note](exit_sets_reviewer_note.md) summarizes the internal argument. The [consolidated note](exit_sets_note.md) includes the Lean map.

- **Lower estimates.** [Growth](exit_sets_grow.md), [large deviations](exit_sets_large_deviation.md) and [the Kubilius argument](exit_sets_kubilius.md). Apply the [exit-set correction](../corrections/2026-12-21_exit-sets.md) and [endpoint correction](../corrections/2026-12-21_T2-endpoint.md).
- **Upper estimates.** [Initial bound](active_deficits_upper.md) and [refinement](active_deficits_loglog.md). See [P28](../predictions/RESULT_2026-12-21_p28.md) for the finite-scale test.
- **Remaining losses.** [Conjecture E](conjecture_E_anatomy.md) and [large primes](route_large_primes.md).

Further records include the [early audit](audit_2026-12-21_AV_step5.md), [literature check](literature_check_2026-12-26.md), [research log](../NOTES.md) and [prediction archive](../predictions/).
