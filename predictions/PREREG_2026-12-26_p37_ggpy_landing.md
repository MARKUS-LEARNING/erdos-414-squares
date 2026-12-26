# P37 pre-registration: do odd orbits land on GGPY-type fed squares at the hypothesis-(T) rate? (2026-12-26)

Frozen before any walk in the target range. Hash in `predictions/SHA256SUMS`.

## Why this test (what Li's second layer needs)
Li (arXiv 2606.17926, Thm 12.2, Prop 12.3, Rem 12.4) needs infinitely many *square gates*, meaning 0 ∈ U_k: a surviving branch of the dynamic frontier lands exactly on (k+1)².
- **Layer 1** is that fed squares exist infinitely often. `theory/fed_squares_ggpy.md` settles it modulo GGPY.
- **Layer 2** is that the frontier, i.e. actual orbits, reaches them.

The local question is: when an orbit crosses a fed square S = m², does it land on S with probability 2F(S)/μ_orb, as for a generic square? Here F(S) counts all feeders of S, and μ_orb is the orbit's own mean step. This is hypothesis (T), Observed at 10¹¹ for generic odd squares in P32. GGPY squares are odd, so only odd orbits can land on them.

## Design (code `code/feeding/p37/p37.c`)
- **Squares.** S = m² for m = 2310x + {53, 69, 61}, x ∈ [1000, 8000], whose GGPY pair is E2 with both primes > 100. We pre-counted 559 squares, with m from 2.3·10⁶ to 1.85·10⁷ and S up to 3.4·10¹⁴. The count used only factorizations of the forms; no walks were run.
- **Per square.**
  - Sieve τ exactly on [S − W, S] with W = 2·10⁶.
  - F(S) = #{n ∈ [S − W, S) : n + τ(n) = S}. The program checks that the GGPY feeder is among them.
  - Run **one** walk from a random odd non-square start in [S − W, S − W/2), using xorshift seeded by S, until it reaches ≥ S.
  - Record: hit (lands on S), steps, Στ, and whether the last step came from the GGPY feeder.
- **Independence.** Consecutive squares are 2m > 4·10⁶ > W apart, so a window contains one square and walks for different S never share points.
- **Timing check before freezing:** `./p37 200 300 2000000`, a range not used here: 3 squares, 1 hit, 0.3 s.

## Model (frozen)
Each walk hits S with probability p_S = 2F(S)/μ_S, where μ_S = Στ/steps along that walk, as in P32. Write E = Σ p_S and σ² = Σ p_S(1 − p_S). For hits through the GGPY feeder, E_g = Σ 2/μ_S.

## Predictions
| id | statement | rule |
|---|---|---|
| P37a | hits / E | within [0.78, 1.22] |
| P37b | GGPY-feeder hits / E_g | within [0.70, 1.30] |
| P37c | F(S) ≥ 1 for every square; mean F(S) − 1, the *other* feeders, is close to the generic feeder count per odd square, about 1.00 at 10¹⁰ | F ≥ 1 always; mean(F) − 1 ∈ [0.75, 1.35] |

**What would change my mind.**
- If P37a fails low, orbits avoid GGPY squares. The structured feeders would then sit where orbits don't go, and Layer 2 needs a new idea.
- If it fails high, GGPY squares are easier gates than generic ones.
- If P37b fails while P37a passes, the GGPY feeder is visited at a different rate from the other feeders.

## Second method
A Python re-walk with sympy `divisor_count` (no sieve) for the first 3 target squares, comparing F, hit, steps and Στ exactly.

## Known limitation, stated in advance
The orbit of 1 lives mostly in the even world (n ≡ 2 mod 4). It can't land on these odd squares. Layer 2 for the orbit of 1 needs an even-world analogue of the GGPY construction, and that is the next construction to try.
