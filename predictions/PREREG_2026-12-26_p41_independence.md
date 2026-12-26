# P41 — pre-registration: collisions of overshoots match a zero-parameter independence model

Frozen 2026-12-26 before the window below was computed.

Seen beforehand (exploratory, post hoc): at k ∈ [10001, 10300], J = 400, the model below gives
M2/Σa = 1.3969 and the data give 1.4049.

Model (no fitted constants). Pool all values τ(k² − j), 1 ≤ j ≤ J, k in the window, into one
empirical distribution f(s). Treat τ(k² − j) for different j as independent with law f. Then
E[M2 − Σa]/n = Σ_o [(Σ_j f(j+o))² − Σ_j f(j+o)²] and Σa/n = Σ_j Σ_{s≥j} f(s),
and the model ratio is 1 + (first)/(second).

Window: k ∈ (2·10⁶, 2·10⁶ + 120], J = 3000 (max τ below 4·10¹² is 6720; actives with j > 3000 are
expected to be essentially absent and are recorded if any appear in a C run with J = 7000).

- P41a: |observed M2/Σa − model ratio| ≤ 0.04.
- P41b: model ratio ≤ 2 (this is forced by the inequality in conjecture_E_anatomy.md §4; recorded as a code check).

What would change our mind: a gap > 0.04 would mean overshoot collisions carry real correlation
between τ at different shifts of k² (beyond the pooled law), so an independence-type upper bound
would be the wrong target for proving Conjecture E.

Method: python3 code/annular/exitsets/p41/p41_indep.py (sympy divisor_count); second method for the
observed side: code/annular/exitsets/p40/msq.c on the same k with J = 7000.
