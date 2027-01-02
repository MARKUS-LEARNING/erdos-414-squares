"""Exact checks for theory/pell_cut_sieve.md. No factoring library required."""
from math import gcd


def mul(x, y):
    a, b = x
    c, d = y
    return a*c + 2*b*d, a*d + b*c


def power(n):
    a, b = (1, 0), (3, 2)
    while n:
        if n % 2:
            a = mul(a, b)
        b = mul(b, b)
        n //= 2
    return a


def check(seed, i, m):
    f, s = mul(seed, power(i))
    a, b = power(m)
    e, t = mul(seed, power(i+m))
    assert a*a - 2*b*b == 1
    assert (e, t) == mul((a, b), (f, s))
    assert e*e - 2*t*t == seed[0]**2 - 2*seed[1]**2
    x = e*e - f*f
    assert x == b*(2*b*f*f + 4*a*f*s + 4*b*s*s)
    return e, x, f*f


def main():
    if not __debug__:
        raise RuntimeError("enable assertions")
    for seed in [(4, 1), (6, 3), (8, 1), (12, 7)]:
        for i in range(12):
            for m in range(1, 81):
                check(seed, i, m)

    # Exhibit enough pairwise coprime nontrivial factors directly.
    k = 4
    m = 6**k
    B = power(m)[1]
    factors = []
    for d in sorted(2**i * 3**j for i in range(k+1) for j in range(k+1)):
        v = power(d)[1]
        assert B % v == 0
        for f in factors:
            while (g := gcd(v, f)) > 1:
                v //= g
        if v > 1:
            factors.append(v)
    product = 1
    for f in factors:
        assert f > 1 and gcd(product, f) == 1
        product *= f
    assert B % product == 0
    lower = 2**len(factors)
    print("m, coprime factors, divisor lower bound", m, len(factors), lower)
    for i in range(5):
        e, x, gap = check((4, 1), i, m)
        assert (e-1)**2 < x < e*e and x % 2 == 0 and x % product == 0
        assert x + lower > e*e
        print("index, offset, minimum overshoot", m+i, gap, lower-gap)


if __name__ == "__main__":
    main()
