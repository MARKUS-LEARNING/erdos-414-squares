# Infinitely many n with n + τ(n) a perfect square (2026-12-25)

**Theorem L2.** There are infinitely many n such that n + τ(n) is a perfect square. Equivalently, infinitely many squares are fed, and F(K) → ∞.

**Status.**
- Proved (informal), using one Known input: Goldston–Graham–Pintz–Yıldırım, *Small gaps between products of two primes*, Proc. London Math. Soc. 98 (2009), arXiv math/0609615, Theorem 2.
- Formalized with that theorem as an explicit hypothesis: `fed_squares_infinite_of_GGPY` in `lean/E414/FedGGPY.lean`, no sorry, standard axioms only.
- Novelty: we did not find it. See §5. Not reviewed by anyone outside the project.

## 1. The idea in one line
If n = (m − c)(m + c), then n + c² = m². So we need τ(n) = c² exactly. Exact values of τ at quadratic polynomials hit the parity barrier, but here n factors into two **linear** forms in m. For linear forms GGPY overcame the parity barrier for E2 numbers (exactly two distinct primes).

## 2. The input (Known)
GGPY Theorem 2: let {L₁, L₂, L₃} be an admissible triple of linear forms. Then two of them, L_i and L_k, are simultaneously E2 numbers for infinitely many x, with every prime factor larger than x^{1/144}.
- "Admissible" means that for every prime p some x has p ∤ L₁L₂L₃(x).
- The arXiv 0803.2636 paper of the same authors restates it as its "Basic Theorem" (prime factors > C, any C).

## 3. The construction
Take a = (1, 15, 77) and t = (61, 45, 77), and the forms

  L₁ = 2310x + 61,  L₂ = 154x + 3,  L₃ = 30x + 1,  so that a_i·L_i = 2310x + t_i.

They are admissible:
- each form is reduced (gcd of coefficients 1);
- all three are odd;
- modulo 3 they are 1, x, 1, so x = 1 works;
- for p ≥ 5 a reduced triple is automatically admissible (we also checked every p < 200).

Why these numbers. Let τ(a_i) = s_i², with s = (1, 2, 2). Pair (i, k) needs |t_k − t_i| = 2c and c² = 16·τ(a_i)τ(a_k), so c = 4 s_i s_k. That is three points at mutual distances 8s_is_k: 16, 16, 32. They are collinear because 1/s₁ = 1/s₂ + 1/s₃. Chinese remaindering then fixes t.

For each pair, when both forms are E2 with primes > 100:

| pair | n | τ(n) | n + τ(n) |
|---|---|---|---|
| (1,2) | (2310x+45)(2310x+61) | τ(15)·4·4 = 64 = 8² | (2310x+53)² |
| (1,3) | (2310x+61)(2310x+77) | τ(77)·4·4 = 64 | (2310x+69)² |
| (2,3) | (2310x+45)(2310x+77) | τ(15)τ(77)·16 = 256 = 16² | (2310x+61)² |

Why τ is multiplicative here. Two prime factors above 100, one from each of L_i and L_k, can't coincide: such a prime would divide (a_kL_k − a_iL_i) = ±2c ∈ {16, 32}. Nor do they divide 15 or 77.

Whichever pair GGPY gives, infinitely many x yield distinct fed squares (m grows with x). ∎

## 4. Checks (Observed)
- Python with sympy (`code/feeding/ggpy_fed_check.py`): the first 300 hits (x ≤ 5060) all satisfy n + τ(n) = m², 0 violations. Per pair: 127, 123, 50.
- An independent C program with trial division (`code/feeding/ggpy_fed.c`): the same 300 hits and the same per-pair counts at x ≤ 5060. To x ≤ 2·10⁵ it finds 23,660 hits with 0 violations (7790 / 10544 / 5326).
- Output in `data/feeding/`. Commands: `python3 code/feeding/ggpy_fed_check.py`; `gcc -O2 code/feeding/ggpy_fed.c -o g && ./g 5060 && ./g 200000`.

## 5. What this does and does not do
- It settles blueprint L2. Before this we listed L2 as open and parity-blocked. Li (arXiv 2606.17926, Prop. 12.3 and Rem. 12.4) calls the equation τ((k+1)² − j) = j the first layer of a "genuine roadblock". The fixed case j = 2 is Bunyakovsky, but j ∈ {64, 256} is reachable by GGPY.
- It does **not** give square gates in Li's dynamic frontier (his second layer).
- It does not give L3 (a positive density of orbits hitting squares), and it says nothing about #414 itself. Feeding.lean shows L2 is necessary for those, not sufficient.
- Our earlier note (`almost_all_reduction.md` §2) called the j = c² factoring "twin-type, parity-blocked for fixed c". That was wrong in spirit. It is blocked for a fixed pair of forms, but GGPY's triple trick picks the pair. We correct it here.
- Novelty search:
  - Covered: erdosproblems.com/414 (no comments on this), Li 2606.17926, Mian–Siddique 2609.22298, the GitHub repositories on #414, and web and arXiv searches.
  - Nothing found.
  - GitHub issue 1206 in `1337isnot1337/solved-conjectures` ("Erdős–Graham coalescence problem"). Jordan pasted its text on 2026-12-25. It is another worker's reservation of #414, claimed for 24 hours. It cites Li, frontier certificates and the forum's computation to 10¹⁶, and it plans to study invariant colourings and parity changes. **It has no fed-squares or GGPY argument.** Another group is actively working on #414, so we should keep watching that repository.
  - The erdosproblems.com forum thread for 414 blocks automated reading.
