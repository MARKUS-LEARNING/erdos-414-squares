# Correction: the endpoint term, and Lemma P's hypothesis (2026-12-21)

Points B and C of Jordan's review of 21 Dec. Credit to Jordan.

1. **`corrections/2026-12-20_v2-layer-cake_closed.md` overclaims.** It says the Lean lemmas give P_t(q^w | N) ≤ min(1, 2q^{λ+ℓ−w}) + 1/T. They do not. `count_interval_le_class` gives the endpoint term ρ_cl(q^w)/T, which is at most 2q^{λ}/T, not 1/T. The main term is right.
   - *Effect on results: none.* D_near_log §3 already carried a boundary term d^{1/2}∏(3 log X)⁵/T, and v2 had X^{o(1)}/T.
   - The step-by-step derivation is now `theory/D_endpoint_chain.md` Steps 1–5. Its new input, `rhoClass_mul_le`, is Formalized.
2. **D_near_log §3, last bullet: "since d ≤ X^{O(1/L)}" is false.** In Regime 3, d runs up to about 16X². The bullet's conclusion still holds, for a different reason: after Cauchy–Schwarz the endpoint term is d^{1/4}Γ′T^{−1/2}, the d-sum of d^{−7/4+o(1)} converges, and T ≥ X^{2/3}. See D_endpoint_chain Step 5. Found by self-audit while answering Jordan's point B.
3. **The hypothesis of D_proof_v2 §1.3 Lemma P (a ≤ (log Q)^C) was not met by the near-log parameters.** There a can be as large as (log X)^{K₀} = Q^{K₀/(K₀+10)}. D_near_log §6.1 checked the error terms ad hoc. Lemma P′ in D_endpoint_chain Step 6 states and proves the uniform version (any non-square 2 ≤ a ≤ Q, absolute Q₀), with the p = 2 case written out.

Frozen files are not edited. `theory/D_endpoint_chain.md` supersedes v2 §6.3, D_near_log §3 and §6.1, and v2 §1.3 for these points.
