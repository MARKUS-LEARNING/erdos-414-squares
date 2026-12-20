# Follow-up to corrections/2026-12-20_v2-layer-cake.md (2026-12-20, later)

The gap is now closed in Lean. `lean/E414/Counting.lean` adds:
- **`count_interval_le_class`**: F9 with ρ_d(E) replaced by `rhoClass`, the number of roots in the class of x₀ mod gcd(E, M);
- **`rhoClass_le`**: rhoClass ≤ E/gcd(E, M).

Together with F7 they give, for E = q^w and q^{ℓ} ∥ M:

P_t(q^w | N) ≤ min(1, 2q^{λ+ℓ−w}) + 1/T,

which is exactly what D_proof_v2 §6.3 claimed.

So the d^{1/4} loss in the earlier correction is unnecessary, and K₀ = 2^{32} + 3 works again. We keep K₀ = 2^{33} in D_near_log.md because it is harmless and already checked. Both corrections stand as records: the first was right that the v2 justification was incomplete.
