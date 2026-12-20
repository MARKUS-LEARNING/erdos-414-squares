# Pre-registration B: feederless squares beyond k = 10^5
Frozen 2026-12-20 (UTC), before any feeder data for k > 10^5 was computed.
Never edit this file. Corrections go in a new dated file that points here.

Definitions. h(n) = n + τ(n). A feeder of j² is any n with h(n) = j².
A square is feederless if it has no feeder. A run is a maximal block of consecutive feederless squares.
Window W = 10^5 < j ≤ 10^6.

Inputs fitted on j ≤ 10^5 (these are fits, not tests): P(feederless) = 0.340, and runs look independent.

Predictions (each is falsified if the stated range is missed):
- P8. The fraction of feederless squares in W lies in [0.330, 0.350].
- P9. For m = 1..5, the ratio (#runs of length m+1)/(#runs of length m) in W lies in [0.29, 0.39].
- P10. The longest run for j ≤ 10^6 is between 11 and 14 inclusive. (Independence model: about 12.4.)
- P11. P(j+1 feederless | j feederless) − P(feederless) lies in [−0.015, +0.015] over W. This tests independence.
- P12. Mean feeders per square over W lies in [0.94, 1.00].
- P13. Exploratory, not a test: P(feederless) split by j mod 2, mod 3 and mod 4.

What would change our minds:
- P8 failing by drift (a fraction that changes with j) would mean the 0.34 is not a constant.
- P11 failing (strong correlation) would break the independence heuristic behind Conjecture B. A positive correlation helps B; a negative one hurts it.
- A longest run below 11 would cast doubt on runs being unbounded at rate log_3.
