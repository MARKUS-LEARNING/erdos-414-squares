# Correction to theory/D_proof_v2.md §6.3 (2026-12-20)

**What v2 says.** P_t(q^w | N) ≤ min(1, 2q^{λ_q+ℓ_q−w}) + 1/T, justified "by F9 … plus F7".

**The problem.** F9 counts roots of y² ≡ d modulo E = q^w over *all* residues. It does not count only the residues in the fixed class mod q^{ℓ_q}. For w ≤ ℓ_q, F9 plus F7 therefore gives 2q^{λ_q}, not 1. The inequality itself is true, since at most one class mod q^{ℓ_q} is involved, but F9 as Formalized does not prove it.

**Fix (no change to the result).** Use the weaker bound that F9 does prove: the factor per prime is 2q^{λ_q}(ℓ_q + λ_q + 2)⁴.
- The extra factor is ∏_{q∈G} q^{λ_q} ≤ d^{1/2}.
- After Cauchy–Schwarz it becomes d^{1/4}.
- So Regime 3 sums d^{−7/4+o(1)} instead of d^{−2+o(1)}, giving D₁^{−3/4+o(1)}.
- That needs (3/4)K₀ > 2^{32} + 2. So take K₀ = 2^{33}, not 2^{32} + 3.
- Nothing else changes: every other constraint holds for any fixed K₀.

Found while re-auditing v2 for the near-log note (theory/D_near_log.md). Credit: self-audit.
