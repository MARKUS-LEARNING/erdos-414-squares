# Data manifest (how every data file was made)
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
