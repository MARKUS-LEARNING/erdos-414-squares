# Computation records

Use the [data inventory](data/README.md) to locate every tracked output and the [program guide](code/README.md) to identify runners. This page records selected commands and cross-checks. Some commands use local executable names or abbreviated parameters. Consult the linked experiment reports for further details.

**Orbit excursion format.** The early `data/orbit/excursions_*.txt` files record one excursion per line with columns s, τ(s²) mod 4, entry mod 8, steps, N_even, N_odd-v2, N_odd-number, span, in-span, k mod 4 and square hits.

## Early runs

Machine: 4-core Linux container. Compiler: gcc with -O2 (version printed by `gcc --version`, 2026-12-20).

| File | Command | Bound | Runtime | Cross-check |
|---|---|---|---|---|
| (completeness of D) | `python3 code/feeders/taumax_cert.py` | max τ(n<10¹⁰)=2304, max τ(n<10¹²)=6720 | seconds | self-test vs brute force at 10⁶ |
| data/feeders/feeder_counts_1e5.txt | `./feed2 100000 3000 x x 2> out` (stderr "k cnt") | j ≤ 10⁵, D = 3000 ≥ max τ(n<10¹⁰) = 2304 | ~1 min | `./feed3 2 100000 6720 3` gives an identical file |
| data/feeders/feeder_counts_1e5_1e6.txt.gz | `./feed3 100001 1000000 6720 3` | 10⁵ < j ≤ 10⁶, D = 6720 = max τ(n<10¹²) | 2m10s real, 3 threads | `python3 code/feeders/pycheck.py 40` (sympy, 40 random j, seed 20261220): 0 mismatches |
| data/annular/annular_depths_1e5.txt | `./ann 100000 out` (old ann.c; output for K=5000 unchanged by the fix) | k ≤ 10⁵ | minutes | reproduces Mian–Siddique k ≤ 5000 exactly |
| data/annular/annular_depths_2e5.txt | `./ann 200000 out` (fixed ann.c) | k ≤ 2·10⁵ | see log | first 10⁵ rows compared with the 10⁵ file |
| scoring | `python3 code/feeders/score_b.py data/feeders/feeder_counts_1e5.txt <(zcat data/feeders/feeder_counts_1e5_1e6.txt.gz)` | | seconds | |
| data/verification/chainver_spotcheck.txt | `./chainver < segK.txt` (segments sampled from data/orbit/orb3_states.txt, seed 414, plus the segment containing 2·478205²) | 241 segments | ~18 min on 3 cores | independent of orb3 (factorization vs sieve) |
| data/feeders/feeder_offsets_5e5_5.4e5.txt | `PRINTD=1 ./feed3d 500000 540000 6720 3 2> out` | j ∈ [5·10⁵, 5.4·10⁵] | seconds | counts match feed3 |

## Files added after 20 Dec 2026

| File | Made by | Provenance and cross-check |
|---|---|---|
| data/annular/annular_depths_2e5.log | `ann.c` run log for the 2·10⁵ file | runtime log of the row above |
| data/annular/exitsets_k20000.txt | `code/annular/exitsets/exitset.c` (k ≤ 2·10⁴; columns k, a_k, \|E_k\|, J*) | theory/exit_sets_grow.md "Data"; reproduces Mian–Siddique exactly; `check_sympy.py` agrees on 548 levels |
| data/annular/p25/omega_star_k900001_1000000.txt.gz | `./p25sieve 900001 1000000 dump` | predictions/RESULT_2026-12-21_p25.md; sympy on 2000 k: 0 mismatches |
| data/feeders/pycheck_40.txt | `python3 code/feeders/pycheck.py 40` | the sympy cross-check row above |
| data/orbit/excursions_1.1e9.txt | orb2/orb3 to 1.1·10⁹ | NOTES.md §1–§3 |
| data/orbit/excursions_run_to_2e11.txt, excursions_run_to_4.6e11.txt | orb3 segments | NOTES.md; superseded by the merged file |
| data/orbit/excursions_merged_to_1e12.txt | merge of two orb3 runs | predictions/RESULT_2026-12-21_orbit1e12.md (8,580 overlapping lines identical) |
| data/orbit/orb3_states_4.86e11_to_1e12.txt | orb3 STATE checkpoints, part 7 onward | predictions/RESULT_2026-12-21_orbit1e12.md |
| data/orbit/squares_orbit1_to_1e12.txt | orb3 SQUARE lines | same RESULT file; newest pair re-walked with sympy |
| data/orbit/near_miss.csv, near_miss_to_1e12.csv | `python3 analysis/near_miss.py …` | same RESULT file, command listed there |
| data/orbit/neven/* | `code/orbit/exsamp.c` and the orbit excursions | predictions/PREREG_2026-12-21_neven_slope.md (hashes of the sample files), RESULT_2026-12-21_p24.md |
| data/regime3/p18_results.txt | `code/regime3/run.sh` | predictions/RESULT_2026-12-20_p18.md |
| data/regime3/p19_100000000.txt, p19_400000000.txt | `r3moment` | predictions/RESULT_2026-12-20_p19.md |
| data/regime3/p20_results.txt | `code/regime3/p20_analysis.py` | predictions/RESULT_2026-12-20_p20.md |
| data/regime3/p22_results.txt | `python3 -I code/regime3/p22_content.py` | predictions/RESULT_2026-12-20_p22.md |
| data/regime3/lay_checks.txt | `code/regime3/lay/*` | NOTES.md §(Lay/Landreau), parts (a)–(d) |
| data/annular/p34/* | `python3 code/annular/exitsets/p34/p34_model_fast.py` (model); `gcc -O3 p34sieve.c -o p34sieve && ./p34sieve 10000000 200000` (run 1, 2.1 s); `./p34sieve 10000000 300` vs `python3 p34check.py 10000000 300 300` (run 2, exact match) | predictions/RESULT_2026-12-22_p34.md |
| data/annular/p35/* | `./p35 90000 92000` (run 1); `python3 code/annular/exitsets/p35/p35check.py 90000 92000 <run1>` (run 2, 5/5 match); explore_* with JMAX = 6720 / 17280 (exploratory, single run) | predictions/RESULT_2026-12-25_p35.md |
| data/annular/p36/lemmaC_check.txt | `gcc -O3 code/annular/exitsets/p36/collide.c -o collide && ./collide 10000 20000; ./collide 1000000 1002000; ./collide 10000000 10000500` | theory/exit_sets_kubilius.md, self-audit of Theorem 3″ |
| data/feeding/python_check_first300.txt | `python3 code/feeding/ggpy_fed_check.py` | theory/fed_squares_ggpy.md §4 |
| data/feeding/c_check_X5060.txt, c_check_X200000.txt | `gcc -O2 code/feeding/ggpy_fed.c -o g && ./g 5060 && ./g 200000` | theory/fed_squares_ggpy.md §4 |
| data/feeding/p37/run1.txt, run2_sympy.txt | `./p37 1000 8000 2000000`; `python3 code/feeding/p37/p37_rewalk.py data/feeding/p37/run1.txt 3` | predictions/RESULT_2026-12-26_p37.md |
| data/feeding/p38/run1_a.txt, run1_b.txt, run2_recount.txt, fit_bins_2e12_to_2e18.txt | `./e2c 1048576 2097152`; `./e2c 4194304 8388608`; `python3 code/feeding/p38/p38_recount.py X0 10000` | predictions/RESULT_2026-12-26_p38.md |
| data/annular/p39/run1.txt, run2_sympy.txt | `./anat 500000 502000`; `python3 code/annular/exitsets/p39/p39_sympy.py 500000 500005` | predictions/RESULT_2026-12-26_p39.md |
| data/annular/p40/*.out | `msq 27000 30000500 < W1_k.txt`; `msq2 J B < W*_k.txt`; `p40_sympy.py` subsets | predictions/RESULT_2026-12-26_p40.md |
| data/annular/p41/*.out | `p41_indep.py 2000001 2000121 3000`; `msq 7000 2000121` | predictions/RESULT_2026-12-26_p41.md |

## Orbit doubling replay, 2026-12-31

[overlap.csv](data/orbit/shadow/overlap.csv) uses the two archived P50 inputs listed in [the reproduction note](theory/orbit_tail.md). Generated by [shadow_overlap.cpp](code/orbit/shadow_overlap.cpp) with assertions enabled. Exploratory.

[controls.csv](data/orbit/shadow/controls.csv) is the separate all-start comparison generated by [pair_controls.cpp](code/orbit/pair_controls.cpp). The endpoint cutoff and reproduction commands are in the same note.

[exceptions.csv](data/orbit/shadow/exceptions.csv) records the unpaired cases from the control, independently traced by [exception_paths.cpp](code/orbit/exception_paths.cpp) as described in the same note.

## Square entry tests

[split_gate.txt](data/orbit/confluence/split_gate.txt) records the 154 selected pairs checked by [split_gate.cpp](code/orbit/confluence/split_gate.cpp). See [the column definitions and replay commands](theory/split_gate.md). Exploratory.

## Reverse cuts

[reverse_cut.txt](data/orbit/confluence/reverse_cut.txt) uses the same 154 inputs as the square entry tests. See [reverse cuts](theory/reverse_cut.md) for the boundary check, columns and replication.

## Failure modes

[lane_cut.txt](data/orbit/confluence/lane_cut.txt) decomposes the reverse cuts on the 154 selected pairs. See [three failure modes](theory/lane_cut.md) for columns and replay.
