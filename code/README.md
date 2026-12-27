# code/: which program does what

Compile C with `gcc -O2` (add `-fopenmp -lpthread` where the file uses threads). Every data file's exact command is in `../MANIFEST.md`.

## orbit/: the orbit of 1 under h(n) = n + τ(n)
| File | Role | Status |
|---|---|---|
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
