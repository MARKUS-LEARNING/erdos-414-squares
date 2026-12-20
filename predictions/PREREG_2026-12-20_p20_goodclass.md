# Pre-registration P20: does a real GoodClass leave the other offsets alone (beyond local factors)?

Frozen 2026-12-20. Status of the data at freezing:
- data/feeders f3_1e6.txt (feeder *counts* per j ≤ 10⁶) already exists. No statistic restricted to this class has been computed from it.
- Per-j feeder *offsets* for j ≤ 10⁶ have not yet been generated.

**Class.** C = {j ≤ 10⁶ : j² ≡ 51 = 2 + 7² (mod 7³)}. This is the GoodClass for offset d₀ = 2, prime q = 7, e = 2. It kills offset 2, because v_7(j² − 2) = 2 and 3 ∤ 2.

**Sanity (S20).** No j ∈ C has a feeder with offset 2. This follows from Formalized lemmas; if it fails, the code is wrong.

**Model.** Over all j in [50, 10⁶], estimate p_d(v) = P(τ(j² − d) = d | v₇(j² − d) = v), with v capped at 3. On C, v₇(j² − d) is fixed (≤ 2) or ≥ 3. Use p_d^C = p_d(v_C(d)), with p_2^C = 0, and p_d^all = P(τ(j² − d) = d) over all j.

**Predicted feederless rate on C:**
R_pred = (observed feederless rate over all j in [50, 10⁶]) × ∏_d (1 − p_d^C)/(1 − p_d^all).

**Prediction P20.** The observed feederless rate on C (j ∈ [50, 10⁶]) satisfies |obs/R_pred − 1| ≤ 0.15.

**What would change our mind.**
- obs/R_pred < 0.85: the class creates feeders at other offsets beyond the local factor at 7. That would be a small-scale failure of the independence that TailHyp's mechanism needs.
- obs/R_pred > 1.15: the class helps more than local factors explain. That is not dangerous, but it is unexplained.

**Second way.** Recompute τ(j² − d) with sympy for 300 random (j, d) pairs drawn from the reported feeders, plus 300 random non-feeder pairs.
