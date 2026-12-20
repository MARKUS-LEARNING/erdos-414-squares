"""Independent check of the squares on the orbit of 1 under h(n) = n + tau(n).
Pure Python + numpy. Default bound 10**8 (about 200 MB RAM, ~1-2 min).
Expected below 10**8: square roots 1,2,3,8,9,28,39,172,185,364,369,2236,2253,3936,3943
4,919,478 orbit terms and 627 highway exits (matches the C program)."""
import numpy as np, math, sys
N = int(sys.argv[1]) if len(sys.argv) > 1 else 10**8
tau = np.zeros(N + 1, dtype=np.int16)          # tau[n] = number of divisors of n
for d in range(1, N + 1):                      # divisor-count sieve
    tau[d::d] += 1
n, terms, roots, exits = 1, 0, [], 0
prev_on_H = False
while n <= N:
    terms += 1
    t = int(tau[n])
    if t % 2 == 1:                             # tau odd  <=>  n is a perfect square
        r = math.isqrt(n); assert r * r == n
        roots.append(r)
    on_H = (n % 4 == 2)
    if prev_on_H and not on_H:
        exits += 1                             # previous term was 2*s^2, s odd
    prev_on_H = on_H
    n += t
print("bound", N, "orbit terms", terms, "highway exits", exits)
print("square roots on orbit of 1:", roots)
