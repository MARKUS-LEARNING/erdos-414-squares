"""Summarize edge_loss --offsets rows. Use Python with assertions enabled."""
from collections import Counter
from math import gcd, isqrt
import sys


def divisor_table(limit):
    tau = [0] * (limit + 1)
    for d in range(1, limit + 1):
        for x in range(d, limit + 1, d):
            tau[x] += 1
    return tau


def check_examples(tau):
    for b in (31, 61):
        n = b*b - 16
        assert tau[b-4] == tau[b+4] == 4
        assert n + tau[n] == b*b
        assert not any(x + tau[x] == n for x in range(1, n))


def check_long_miss(tau):
    # Independent trial division on two paths in the gap at 155439.
    b = 155439
    primes = [p for p in range(2, b+1) if tau[p] == 2]

    def step(x):
        y, count = x, 1
        for p in primes:
            if p*p > y:
                break
            e = 1
            while y % p == 0:
                e += 1
                y //= p
            count *= e
        return x + count * (2 if y > 1 else 1)

    n = b*b - 16
    x = 24161281433
    for _ in range(88):
        x = step(x)
    assert x == n and step(x) == b*b
    y = b*b - 36*(isqrt(b-1)+1)
    while y < n-20:
        y = step(y)
    assert y == n-20 and step(y) == n+76


def report(rows, tau):
    qualified, fed, both = Counter(), Counter(), Counter()
    factors, chosen, depth = Counter(), Counter(), Counter()
    spans = Counter()
    unjoined, missed = [], []
    levels = (0, 1, 2, 4, 8, 16, 32, 64)
    for b, q, f, d, span, joined in rows:
        assert joined in (0, 1)
        if not joined:
            unjoined.append(b)
        assert b % 2 and 24*(isqrt(b-1)+1) <= b
        assert gcd(b-4, b+4) == 1
        pair = tau[b-4], tau[b+4]
        assert bool(f & 128) == (pair[0]*pair[1] == 16)
        assert (q & f).bit_count() <= 1
        for j in range(2, 65, 2):
            mask = 1 << (j//2-1)
            qualified[j] += bool(q & mask)
            fed[j] += bool(f & mask)
            both[j] += bool(q & f & mask)
        if f & 128:
            factors[pair] += 1
            chosen[pair] += bool(q & 128)
            for k in levels:
                depth[k] += d >= k
            w = 12*(isqrt(b-1)+1)
            assert not q & 128 or span >= 3*w-16
            for k in (1, 2, 3):
                if span >= k*w-16:
                    spans[k] += 1
                    if k == 2:
                        spans['joined'] += joined
            if not q & 128:
                missed.append((d, b, span))
    print('roots', rows[0][0], rows[-1][0], 'count', len(rows))
    for j in sorted(both, key=both.get, reverse=True):
        print('offset', j, 'qualified', qualified[j], 'fed', fed[j], 'both', both[j])
    for pair in sorted(factors):
        print('pair', *pair, 'fed', factors[pair], 'both', chosen[pair])
    print('depth', *(f'{k}={depth[k]}' for k in levels))
    print('span', spans[1], spans[2], spans[3], 'joined_at_2', spans['joined'])
    print('unjoined', len(unjoined), 'first', unjoined[:10])
    print('max_failed_depth_root_span', max(missed, default=None))


if __name__ == '__main__':
    lo, hi = map(int, sys.argv[1:])
    rows = sorted(tuple(map(int, line.split())) for line in sys.stdin)
    assert [r[0] for r in rows] == [b for b in range(lo, hi+1, 2)
                                    if 24*(isqrt(b-1)+1) <= b]
    tau = divisor_table(max(hi+4, 4000))
    check_examples(tau)
    if lo <= 155439 <= hi:
        check_long_miss(tau)
    report(rows, tau)
