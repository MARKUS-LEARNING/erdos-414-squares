"""Finite boundary reduction for odd-gate descent. Run without -O."""
from itertools import product
from math import isqrt, prod


def h(n):
    return n + 2*sum(n % d == 0 for d in range(1, isqrt(n)+1)) - (isqrt(n)**2 == n)


def exceptions():
    # The proof in theory/gate_descent.md bounds the prime exponents.
    for exps in product(range(1, 5), range(3), range(2), range(2)):
        a = prod(p**e for p, e in zip((2, 3, 5, 7), exps))
        tau = prod(2*e + 1 for e in exps)
        if 2*tau <= a:
            continue
        assert h(a*a) == a*a + tau
        b = a + 1
        r = isqrt(2*b*b) + 1
        if r % 2 == 0 and 2*h(a*a) > (r-1)**2:
            yield r, b


def miss(r, b, m):
    cut, target = (r-1)**2, 2*b*b
    assert 0 < m <= cut < target < r*r
    path = [m, h(m)]
    assert path[1] > cut and path[1] % 4 == 2
    while path[-1] < target:
        path.append(h(path[-1]))
    assert path[-1] > target
    print(r, b, path)


if __name__ == "__main__":
    assert list(exceptions()) == [(10, 7), (44, 31)]
    miss(10, 7, 81)
    miss(44, 31, 1846)
    # Reverse implication fails even when the doubled square reaches r².
    assert {h(x) for x in range(1, 17) if h(x) > 16 and h(x) % 2} == {19, 21}
    assert h(19) == 21 and h(21) == 25 and h(h(50)) == 64
    miss(8, 5, 48)
    # A failure strictly below the target, even with a doubled odd takeoff.
    assert h(103038) == 103054 < 2*227**2
    miss(322, 227, 103038)
    miss(650, 459, 421200)
