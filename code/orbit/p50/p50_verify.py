# P50 verification and scoring (protocol frozen in predictions/PREREG_2026-12-26_p50_orbit_1e13.md).
# Usage: python3 p50_verify.py RUNDIR BINDIR   (RUNDIR has exc.txt, orbO.log; BINDIR has exsamp, chainver)
import sys, os, subprocess, random, math, csv
from sympy import factorint
run, bind = sys.argv[1], sys.argv[2]
REPO = __file__.rsplit('/code/', 1)[0]
X12, X13 = 10**12, 10**13
def tau(n):
    t = 1
    for e in factorint(n).values(): t *= e + 1
    return t
exc = [l.strip() for l in open(f'{run}/exc.txt') if l.strip()]
log = [l.split() for l in open(f'{run}/orbO.log')]
sq = [(int(w[1][2:]), int(w[2][5:]), int(w[3][2:])) for w in log if w and w[0] == 'SQUARE']
states = sorted(set(int(w[2][2:]) for w in log if w and w[0] == 'STATE'))
done = [w for w in log if w and w[0] == 'DONE']
print('DONE line:', ' '.join(done[0]) if done else 'MISSING')
res = {}
# V1
old = set(l.strip() for l in open(f'{REPO}/data/orbit/excursions_merged_to_1e12.txt') if l.strip())
low = set(l for l in exc if 2 * int(l.split()[0])**2 < X12)
miss = old - low
res['V1_exc'] = (len(miss) == 0, f'old {len(old)} lines, orbO {len(low)} lines below 1e12, missing {len(miss)}, extra {len(low-old)}')
oldsq = [tuple(int(t.split('=')[1]) for t in l.split()[1:]) for l in open(f'{REPO}/data/orbit/squares_orbit1_to_1e12.txt') if l.startswith('SQUARE')]
newlow = [q for q in sq if q[0] < X12]
res['V1_squares'] = (set(oldsq) <= set(newlow) and len(newlow) == 20, f'orbO squares <1e12: {len(newlow)} (file lists {len(oldsq)}; 21 counts the square 1)')
# V2
hi = [l for l in exc if X12 <= 2 * int(l.split()[0])**2 < X13]
ss = '\n'.join(l.split()[0] for l in hi) + '\n'
smax = max(int(l.split()[0]) for l in hi)
out = subprocess.run([f'{bind}/exsamp', str(smax)], input=ss, capture_output=True, text=True).stdout.split('\n')
out = [l.strip() for l in out if l.strip()]
res['V2_exsamp'] = (out == hi, f'{len(hi)} exits with 2s^2 in [1e12,1e13); exsamp lines identical: {out == hi}')
# V3
pairs = list(zip(states, states[1:]))
pick = random.Random(50).sample(pairs, 40)
a0 = max(n for n in states if n < 999989182934)
pick.append((a0, 999989182934))
procs = []
for c in range(4):  # 4 parallel chainver processes over interleaved pairs
    p = subprocess.Popen([f'{bind}/chainver'], stdin=subprocess.PIPE, stdout=subprocess.PIPE, text=True)
    p.stdin.write(''.join(f'{a} {b}\n' for a, b in pick[c::4])); p.stdin.close(); procs.append(p)
outs = [(p.stdout.read(), p.wait()) for p in procs]
okseg = sum(int(o.split('ok=')[1].split()[0]) for o, _ in outs)
res['V3_chainver'] = (all(rc == 0 for _, rc in outs) and okseg == len(pick), f'{okseg}/{len(pick)} segments land exactly (incl. bracket {a0} -> 999989182934); ' + ' | '.join(o.strip().split(chr(10))[-1] for o, _ in outs))
# V4 + scoring
new = [q for q in sq if X12 <= q[0] < X13]
v4 = True
for x, r, s in ([] if os.environ.get('SKIPV4') else new):
    n = 2 * s * s; t = tau(n); n += t
    while n < x and n % 4 != 2:
        n += tau(n)
    ok = (n == x and r * r == x); v4 &= ok
    print('V4 re-walk', x, r, s, 'OK' if ok else 'FAIL')
res['V4_sympy'] = (v4, f'{len(new)} new squares re-walked')
for k, (ok, msg) in res.items(): print(k, 'PASS' if ok else 'FAIL', '|', msg)
pairs_new = len(new) // 2
print('new squares in [1e12,1e13):', len(new), ' pairs:', pairs_new, ' (odd count!)' if len(new) % 2 else '')
print('P50a [0,4] pairs:', 'PASS' if pairs_new <= 4 else 'FAIL')
Q = 21 + len(new); print('P2 Q(1e13) =', Q, 'in 21..25:', 21 <= Q <= 25)
cand = {int(r['s']): int(r['gap']) for r in csv.DictReader(open(f'{REPO}/predictions/candidates_1e11_1e13.csv'))}
for x, r, s in new:
    if r % 2 == 0:
        g = x - 2 * s * s
        from math import isqrt
        k0 = isqrt(2*s*s) + 1; k0 += k0 % 2
        print(f'even hit root {r} s {s}: P49b next even square reached {r == k0}, gap {g}, k mod 4 = {r%4}, gap<1e4 {g<10**4}, in candidates {s in cand}')
