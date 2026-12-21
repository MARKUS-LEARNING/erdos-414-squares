# Audit of (AV), step 5, against Strömbergsson's notes (2026-12-21)

**Source.** A. Strömbergsson, lecture notes on analytic number theory, following Davenport. The PDF was uploaded by Jordan to the project files and is not redistributed here.
- Theorem 17.1 (Pólya–Vinogradov): |Σ_{M<n≤M+N} χ(n)| ≤ 2√q log q for **every non-principal** χ mod q, including imprimitive χ.
- Theorem 16.4 (Siegel–Walfisz): ψ(x; q, a) = x/φ(q) + O_N(x e^{−c√log x}) for q ≤ (log x)^N. The constant is ineffective.

**Target.** Step 5 of (AV) in `theory/active_deficits_loglog.md`, which is not edited. Steps 1–4 were re-read as well.

## Verdict
Step 5 is **correct**, with three small repairs to the write-up. Each one changes only constants or wording; none changes the bound. Theorem 4′ stays **Proved (informal), candidate**. This is our own audit, not an outside review.

## The argument, written out
Fix a non-square n ≤ N, and write n = 2^a n′ with n′ odd. For squarefree s > 1, χ_s(n) = (D_s/n), a Kronecker symbol, where D_s = s if s ≡ 1 (mod 4) and D_s = 4s otherwise.

1. **s ≡ 1 (mod 4).** Here χ_s(n) = (s/2)^a (s/n′). The Jacobi symbol (s/n′) is periodic in s with period n′. It is a character mod n′ in s directly, so **no reciprocity is needed**; the write-up says it uses reciprocity, which is harmless but unnecessary. For odd s, (s/2) = (2/s) is the character of conductor 8. So ψ_n(s) := (2/s)^a(s/n′) is a character mod 8n′.
2. **s ≡ 2, 3 (mod 4).** Here D_s = 4s, so χ_s(n) = 0 when n is even, and χ_s(n) = (s/n′) when n is odd.
3. **Non-principality.** ψ_n is principal if and only if a is even and n′ is a square, that is, if and only if n is a square.
   - The class conditions add only the characters χ₀ and χ₄ mod 4: 1_{s≡1(4)} = ½(1 + χ₄(s)) on odd s.
   - χ₄ψ_n is never principal for non-square n. The conductor of (·/n′) is odd and > 1 unless n′ is a square. In the case n = 2m², the possible products are (2/·) and (−2/·), with conductor 8, never 1.
4. **Removing squarefreeness and the divisor condition d | s.** This is the first repair. The write-up says "μ²(s) = Σ_{e²|s} μ(e)", which is not enough on its own: writing s = dt also requires gcd(d, t) = 1. Use
   - μ²(dt) = μ²(d)·Σ_{f | (d,t)} μ(f)·Σ_{e² | t} μ(e),
   - then t = f e² t″, and the inner sum is Σ_{t″ ≤ S/(dfe²)} ψ(t″)·(class character mod 4)(t″).
   That character is non-principal by item 3, with modulus ≤ 8n (ψ(d f e²) is a fixed constant). Theorem 17.1 bounds it by 2√(8n) log(8n).
5. **Counting the terms.** Σ_d g(d)·#{f | d}·#{e ≤ √S} ≤ √S·Σ_{d≤S} μ²(d)(2C)^{ω(d)}/d ≪ √S·(log S)^{2C}. This is the second repair: the write-up has (log S)^C. Only the constant changes.
6. **Summing over n.** Σ_{n≤N} (1/n)·√S·√n·log n·(log S)^{2C} ≪ √S·√N·(log S)^{2C+1} = S^{0.8+o(1)} = o(S) for N = S^{0.6}. ✓

## Steps 1–4, re-read
- **Step 1, third repair.** L(1, χ_j) and L(1, χ_s), with j = su², differ by at most the Euler factors at p | u. Each is ≤ (1 − 1/p)^{−1}, so the ratio is ≤ u/φ(u) ≪ log log 3u. The reduction then needs Σ_u D_C(u)(u/φ(u))/u² < ∞, which is true. The write-up writes χ_j = χ_s and silently ignores these factors.
- **Step 2.** Truncating at N via partial summation and Theorem 17.1 (χ_s is non-principal because s > 1 is squarefree) gives a total error ≪ S·(log S)^C·√S·log S/N = S^{0.9+o(1)}. ✓ The write-up states the exponent arithmetic loosely, but the result is the same.
- **Step 3 ✓. Step 4 ✓.** Squares n = m² give χ_s(m²) ∈ {0, 1}.
- **Step 2′ (Siegel–Walfisz use).** The conductor is ≤ 4j ≤ (log M)^A on the range used. That is the q ≤ (log x)^N range of Theorem 16.4. ✓ The constant is ineffective, as already stated.

## What would change this verdict
- A non-square n for which some product of ψ_n with a character mod 4 is principal. Item 3 rules this out by conductors.
- Or Li's D_C(j) failing to be submultiplicative, D_C(su²) ≤ D_C(s)D_C(u). That holds if D_C(j) = Σ_{d|j} μ²(d)C^{ω(d)}/d, the form we use. **Still to check:** that this matches Li's definition 8.5 verbatim.
