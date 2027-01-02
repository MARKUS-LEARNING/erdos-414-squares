# Lean formalization (Erdős #414)

Toolchain `leanprover/lean4:v4.38.0-rc2`; Mathlib pinned to commit `cea72d4f9fda605f24268c666ccbb0f17c4f981d` (`lakefile.toml` and `lake-manifest.json`).

```
lake exe cache get
lake build
lake env lean CheckSquareShift.lean
```

Every theorem below compiles with no `sorry`, and `#print axioms` lists only `propext`, `Classical.choice` and `Quot.sound`.

| File | Main results |
|---|---|
| `E414/SquareShift.lean` | `square_shift_lower_of_columns` combines finite counting and weighted truncation under explicit column and numerical hypotheses. `count_with_endpoint` and `pool_rounding` handle the depth estimates. The asymptotic sieve argument remains informal. |
| `E414/Highway.lean` | `h n = n + τ n`; `card_divisors_eq` (divisors below, at, above √n); `h_two_mul` (h(2m) = 2h(m), m odd); `highway_exit`, `highway_exit_between` (leaving n ≡ 2 mod 4 happens only at 2s²); `highway_return_iff` and its cases (exact mod-4 return criterion) |
| `E414/Collapse.lean` | `parity_freeze`, `no_merge`: without feeders, parity is frozen and opposite-parity orbits never meet |
| `E414/AnnularDynamics.lean` | Li's `E`, `A`, `W`; `card_divisors_lt_two_mul` (τ(y) < 2c for y < c², so no annulus is skipped); `exitVal_trans`; **`frontier_two_le`**: m feederless squares ⇒ \|W_{k,s}\| ≥ 2 for s < m, so d(k) ≥ m |
| `E414/Feeders.lean` | `card_divisors_sq_le` (τ(u²) ≤ 2u − 1); **`feeder_offset_even`**: a feeder of a square is a non-square |
| `E414/Kill.lean` | **`card_divisors_ne_of_valuation`**: v_q(N) = ℓ − 1 and ℓ ∤ d ⇒ τ(N) ≠ d |
| `E414/Avoidance.lean` | **`hensel_sq`** (square roots lift mod q^k); **`witness_prime`** (Euclid-style prime with d a square residue); **`avoid_data`** (any admissible primes/exponents give a CRT class where τ((J+i)²−d) ≠ d for all pairs); **`finite_offset_avoidance`** (unconditional); **`limsup_depth_of_tail`**: `TailHyp → ∀ m N, ∃ k ≥ N, ∀ s < m, 2 ≤ |W k s|` (B2 ⇒ D, with the analytic moment bound as the explicit hypothesis `TailHyp`) |
| `E414/Exceptional.lean` | **`kill_shifted_square`** (B2q: the CRT prime of u² also kills (u+k)² one row over); **`decouple`** / **`coincidence_classification`** (a shared CRT prime forces the same pair or an exceptional square pair, under I2); **`prime_pow_dvd_of_dvd_card_divisors`** (Regime 2: p \| τ(n) ⇒ r^(p−1) \| n); `kill_of_exact` |
| `E414/LocalFactor.lean` | **`sqrt_count_le`**: #{x mod p^ν : x² ≡ d} ≤ 2·p^⌊ν/2⌋ for every prime p (replaces Li Lemma 8.5 in Regime 3; ledger §5); **`sqrt_count_le_of_root`**: refined count ≤ 2·p^{v_p(2x₀)} given one root x₀ (Regime 2 root count) |
| `E414/Diagonal.lean` | **`kill_diagonal`**, **`kill_diagonal_block`**: q^(ℓ−1) ∥ J − s kills every square offset (i+s)² with ℓ ∤ i+s, at every position i at once; **`exists_prime_not_dvd_of_prod_gt`** (theory/B2_half.md) |
| `E414/RootCount.lean` | **`sqrt_count_le_val`**: for an odd prime p and d ≠ 0, #{x mod p^ν : x² ≡ d} ≤ 2·p^⌊v_p(d)/2⌋ for every ν; **`two_val_eq_of_root`** (theory/R3_elementary.md §3.2) |
| `E414/Landreau.lean` | **`landreau_weak`**: every n ≠ 0 has e ∣ n, e⁴ ≤ n, τ(n) ≤ 64·τ(e)⁸ (Landreau-type pointwise inequality; replaces Henriot/Shiu in Regime 3, theory/R3_elementary.md §8); **`quarter_subset`**, **`card_divisors_prod_prime_pow`** |
| `E414/Counting.lean` | **`count_interval_le`** / **`count_interval_le_gen`**: #{t ∈ [a, a+n) : E ∣ (x₀+Mt)² − d} ≤ ρ_d(E)·(n/(E/gcd(E,M)) + 1); **`rho_mul_le`**: ρ_d(ab) ≤ ρ_d(a)ρ_d(b) for coprime a, b; **`count_prime_pow_le`**: the single-prime bound of D_full_proof §6.3; **`count_interval_le_class`**, **`rhoClass_le`**: refined count with only roots in the class mod gcd(E, M) (closes corrections/2026-12-20_v2-layer-cake.md) |
| `E414/ClassMul.lean` | **`rhoClass_mul_le`**: rhoClass(ab) ≤ rhoClass(a)·rhoClass(b) for coprime a, b (CRT); **`rhoClass_le_rho`**: rhoClass ≤ ρ_d. Used in theory/D_endpoint_chain.md step 3 |
| `E414/ExitSets.lean` | **`card_le_exitSet`**: 2-adic distinctness, |S| ≤ |E_k| for deficits below 2^V with 2^V ∣ τ(k²−j); **`two_pow_dvd_card_divisors`**: 2^{#p∥n} ∣ τ(n); `exitSet` = Li 2606.17926 verbatim (theory/exit_sets_grow.md) |
| `E414/BlockCollision.lean` | **`overshoot_cross_block`**: equal overshoots with 2^V ∣ t, 2^{V′} ∣ t′, V′ ≤ V, j′ < 2^{V′} force j′ = j mod 2^{V′}; **`overshoot_same_block`**: no collision inside one block; `exit_overshoot_cross_block` (τ(k²−j) form). Elementary core of Theorem 3″ (theory/exit_sets_kubilius.md, PR 29) |
| `E414/Feeding.lean` | **`fed_squares_infinite_of_414`**: #414 ⇒ infinitely many squares m = h(n) (blueprint L2 is necessary); **`fed_squares_infinite_of_hits`**: infinitely many starts reaching a square after ≥ 1 step ⇒ L2 (so L3 ⇒ L2) |
| `E414/FedGGPY.lean` | **`fed_squares_infinite_of_GGPY`**: the GGPY 2009 Theorem 2 for the triple (2310x+61, 154x+3, 30x+1), stated as hypothesis `GGPYTriple`, implies infinitely many fed squares; `fed_of_pair12/13/23` unconditional |
| [Isolated](E414/Isolated.lean) and [AdmissibleTriple](E414/AdmissibleTriple.lean) | [Arbitrarily isolated direct predecessors under the admissible-triple sieve theorem](../theory/isolated.md) |
| `E414/CollisionCount.lean` | **`card_le_overshoots_add_collisions`**: certified deficits have at least |S| − #{x : ∃ V′ < v(x), x mod 2^{V′} ∈ S} distinct overshoots (step 2 of Theorem 3″); `card_le_card_image_add_repeats` (generic) |
| `E414/Crossing.lean` | **`a_eq_crossCount`**: a_k = #{m < k² : h(m) ≥ k²} (the crossing count at k²) for k ≥ 1; `sum_a_eq_sum_crossCount`; `a_eq_a'` (the shift j = 2k−1 never counts) |
| `E414/SimpleDiv.lean` | Lemma C counting core: **`count_periodic`** (periodic predicate counts on n·P), **`count_simple_div`** (#{x mod p² : p ∥ x²−j} = pρ(p) − ρ(p²)), **`count_pair_le`** (CRT: joint count ≤ product of counts). Used by theory/exit_sets_large_deviation.md |
| `E414/CRTEq.lean` | **`count_pair_eq`**: CRT product equality for joint counts over one period (closes audit hotspot 2 of exit_sets_large_deviation.md) |
| `E414/Window.lean` | **`count_window_le`** (incomplete periods: window of length n has ≤ (n/P+1)·R hits), **`simple_all_periodic`**, **`count_simple_all_window`** (corrected T2 endpoint, corrections/2026-12-21_T2-endpoint.md) |
| `E414/PeriodCount.lean` | **`count_simpleAll_eq`** (CRT product over any set T of primes: residues mod ∏p² where every p ∥ x²−j = product of single counts), **`count_simpleAll_le`** (R_T ≤ 2^{\|T\|}·∏p, i.e. 2^{ω(e)}e). Closes the last finite step of the T2 endpoint |
| `E414/Race.lean` | **`race_terminates_iff`** (Li Lemma 9.1: lower-runner race terminates iff orbits meet, a,b ≥ 1), **`race_gap_step`** (Li (9.1)), **`race_gap_parity`** (d′ ≡ d + τ(x) mod 2). Track C |
| [Anchor](E414/Anchor.lean) and [Gates](E414/Gates.lean) | Comparisons with a single orbit, returns to multiples of four and a sufficient condition using two consecutive intervals. [Proof and limits](../theory/anchor_and_gates.md) |
| [EvenGates](E414/EvenGates.lean) | Square recurrence from unbounded even gates and the required doubled odd square. [Tests](../theory/even_gates.md) |
| [GateDescent](E414/GateDescent.lean) | [Descent under a spacing condition and failure of the converse](../theory/gate_descent.md) |
| [Shifted](E414/Shifted.lean) and [OddBand](E414/OddBand.lean) | [Which crossings matter and a shorter interval test](../theory/shifted.md) |
| [ShortWindow](E414/ShortWindow.lean) | [Fourth-power bound, transfer to a full prefix and the shorter odd interval](../theory/short_window.md) |
| [SquareRoute](E414/SquareRoute.lean) | [Parity exclusions and exact predecessor visits on a whole prefix](../theory/square_route.md) |
| [SplitGate](E414/SplitGate.lean) | [Odd ancestors, even windows and exclusion from a prefix](../theory/split_gate.md) |
| [ReverseCut](E414/ReverseCut.lean) | [Exact local test for square coverage](../theory/reverse_cut.md) |
| [LaneCut](E414/LaneCut.lean) | [Three failure modes before an even square](../theory/lane_cut.md) |
| [PellCut](E414/PellCut.lean) | [Nearby doubled squares and necessary divisor bounds](../theory/pell_cut_sieve.md) |
| [EvenFed](E414/EvenFed.lean) | [Even-square entries at offsets 576 and 2304](../theory/even_fed.md) |
| [SquareTrees](E414/SquareTrees.lean) | [Two-step entries and arbitrary finite trees under an explicit sieve input](../theory/square_trees.md) |
| [Offset16](E414/Offset16.lean) | [Factorization, necessary chain length and conditional ancestor transfer](../theory/offset16.md) and [large odd gates and first misses](../theory/large_odd_roots.md) |
| [EdgeLoss](E414/EdgeLoss.lean) and [Predecessor](E414/Predecessor.lean) | [Weighted criterion for universal merging and uniqueness of a qualifying crossing](../theory/edge_loss.md) |
| [SameParity](E414/SameParity.lean), [Rigidity](E414/Rigidity.lean), [SquareCuts](E414/SquareCuts.lean) | Same-parity equivalence, conditional two-class rigidity, and sufficiency of square checkpoints. See [hypotheses and quantifiers](../theory/cut_rigidity.md). |
| [Parallel](E414/Parallel.lean) and [ParallelOrbit](E414/ParallelOrbit.lean) | Arbitrarily late disjoint stretches inside one square gap, conditional here on two estimates. The [separate build](bridge/Bridge.lean) supplies both from pinned OpenAI sources. [Scope and proof](../theory/parallel_segments.md) |
| `E414/OrbitTail.lean` | `all_meet_iff_four`, `recurs_iff_late_shadow`, `paired_square_of_pair`, `recurs_of_late_pairs`. See [proofs and limits](../theory/orbit_tail.md). |
| `E414/Worlds.lean` | **`orbit_parity_const`** (a square-free orbit keeps its parity), **`necessary_square_hitting`** (#414 ⇒ every odd orbit hits a square or every even orbit does; blueprint (C2)) |
| `E414/Averaging.lean` | **`exists_good_choice_sum`**: averaging over independent prime choices from disjoint sets yields a single good choice for all targets (D_full_proof §12); **`sum_choices_prod`**, **`pow_card_le_of_primes_dvd`** |
| `E414/DivisorPower.lean` | **`pow_succ_le_choose`**: (ν+1)^r ≤ C(ν+2^r−1, ν), i.e. τ(p^ν)^r ≤ τ_{2^r}(p^ν) (D_full_proof §13) |
