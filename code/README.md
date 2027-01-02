# code/: which program does what

Compile C with `gcc -O2` (add `-fopenmp -lpthread` where the file uses threads). See [recorded commands](../MANIFEST.md) and the [data inventory](../data/README.md).

## Additional experiments

| Source | Purpose | Outputs |
|---|---|---|
| [feeding](feeding/) | Squares with predecessors, including experiments P37 and P38 | [feeding](../data/feeding/) |
| [race](race/) | Walk comparisons and bias measurements | [race](../data/race/) |
| [issue49](issue49/) | P52 counts and walk checks. Use G = 98 for the corrected run. | [issue49](../data/issue49/) |
| [p53](p53/) | Sparsity checks in C and Python | [p53](../data/p53/) |

## orbit/: the orbit of 1 under h(n) = n + τ(n)
| File | Role | Status |
|---|---|---|
| [gates.cpp](orbit/confluence/gates.cpp) and [returns.py](orbit/confluence/returns.py) | [Two-interval certificates and counts of multiples of four](../theory/anchor_and_gates.md) | finite checks |
| [local_gate.cpp](orbit/confluence/local_gate.cpp) and [replay_gates.py](orbit/confluence/replay_gates.py) | [Archived gates and delayed merging](../theory/even_gates.md) | finite checks |
| [descent.py](orbit/confluence/descent.py) and [descent_scan.cpp](orbit/confluence/descent_scan.cpp) | [Finite spacing exceptions and counterexamples](../theory/gate_descent.md) | finite checks |
| [shifted.cpp](orbit/confluence/shifted.cpp) and [odd_band.cpp](orbit/confluence/odd_band.cpp) | [Shifted cuts, odd intervals and boundary check](../theory/shifted.md) | finite checks |
| [short_window.cpp](orbit/confluence/short_window.cpp) | [Search and independent divisor-pair check of a large prefix](../theory/short_window.md) and [the large-root replay](../theory/large_odd_roots.md) | finite checks |
| [square_route.cpp](orbit/confluence/square_route.cpp) and [search_routes.cpp](orbit/confluence/search_routes.cpp) | [Verify and discover consecutive square pairs on the orbit of 1](../theory/square_route.md) | finite checks |
| [split_gate.cpp](orbit/confluence/split_gate.cpp) | [Separate odd ancestry from the final square approach](../theory/split_gate.md) | finite checks |
| [reverse_pairs.cpp](orbit/confluence/reverse_pairs.cpp) | [Independent check of the largest reverse cut](../theory/reverse_cut.md) | finite check |
| [odd_probe.cpp](orbit/confluence/odd_probe.cpp) | [Fixed-offset counterexamples and lane classification](../theory/lane_cut.md) | finite checks |
| [pell_cut.py](orbit/confluence/pell_cut.py) | [Pell differences and five forced overshoots](../theory/pell_cut_sieve.md) | exact integer check |
| [even_fed.cpp](orbit/confluence/even_fed.cpp) | [Even-square entries and predecessor checks](../theory/even_fed.md) | finite check |
| [entry.cpp](orbit/confluence/entry.cpp) | [Shortest incoming steps at offset 16](../theory/isolated.md) | finite checks |
| [offset16.py](orbit/confluence/offset16.py) | [Predecessor and ancestor profiles](../theory/offset16.md) | finite checks |
| [edge_loss.cpp](orbit/confluence/edge_loss.cpp) and [check_triples.cpp](orbit/confluence/check_triples.cpp) | [Weighted tests and direct checks of two triples](../theory/edge_loss.md) | finite checks |
| [confluence](orbit/confluence/) | [Landing parity scan](../theory/cut_rigidity.md) and [front comparisons](../corrections/confluence_review.md) | finite checks |
| [parallel.cpp](orbit/parallel.cpp) | [Square displacements and localization](../theory/parallel_segments.md) through two million | exploratory |
| [shadow_overlap.cpp](orbit/shadow_overlap.cpp), [pair_controls.cpp](orbit/pair_controls.cpp), [exception_paths.cpp](orbit/exception_paths.cpp) | [Doubling replay, controls and exception traces](../theory/orbit_tail.md) | exploratory |
| `orb5.c` | Resumable segmented-sieve orbit runner, full-state restart, FNV orbit hash (CI restart test) | **current** |
| `orbO.c` | Orbit via its H-world shadow (odd m, odd-only division-free sieve), about 5× orb5; byte-identical to orb5 on overlaps; ran to 10¹³ (P50) | **current** (orb5 kept as the check) |
| `orb4.c` | orb3 with counters printed and excursions flushed | superseded by orb5 |
| `orb3.c` | Runner that produced the 10¹² data (Q(10¹²) = 21) | historical; outputs frozen |
| `orb.c`, `orb2.c`, `e414.c` | Early orbit / all-starts merge checkers | historical |
| `exsamp.c` | Computes the excursion from 2s² directly, without the orbit (P24, P50 V2; prime-limit fix 2026-12-27) | current |
| `exc.c`, `exit.c`, `visit.c`, `visit2.c` | Excursion and visit statistics | historical |
| `verify.py`, `walk_check.py`, `neven_rewalk.py` | Independent Python/sympy re-walks | current cross-checks |

## feeders/: feeders of squares (n with n + τ(n) = k²)
| File | Role | Status |
|---|---|---|
| `feed3.c` (sieve) and `feed2.c` (independent method) | Feeder counts; the two agree byte for byte | current |
| `feed3d.c` | Feeder offsets | current |
| `feed.c` | First version | historical |
| `pycheck.py` | sympy cross-check | current |
| `score_b.py`, `resid_oos.py`, `dshape.py` | Scoring and residue analysis | current |
| `taumax_cert.py` | Certifies max τ(n) below 10¹⁰ and 10¹² | current |

## annular/: Li's framework
| File | Role | Status |
|---|---|---|
| `ann.c` | Frontier W_{k,s} and collapse depth d(k) | current |
| `exitsets/exitset.c` and `check_sympy.py` | Exit sets E_k, two ways | current |
| `exitsets/tilt_check.py` | Tilted moments E[y^{ω*}] versus the CRT model | current |
| `exitsets/p25_model.py`, `p25sieve.c`, `p25check.py`, `diag.py` | P25 model, sieve, sympy check, diagnosis | current |

## regime3/: moment tests behind Track A
| File | Role | Status |
|---|---|---|
| `r3moment.c`, `run.sh` | P18/P19 moment runs | current |
| `p20_analysis.py`, `p22_content.py` | P20/P22 scoring | current |
| `lay/` | Checks of Lay's and Landreau's divisor inequalities, ρ counts, split primes | current |

## verification/
| File | Role | Status |
|---|---|---|
| `chainver.c` | Re-walks orb3 checkpoints by factorization | current |
