"""Count multiples of four in the archived orbit-1 excursions."""
from gzip import open as gzopen
from pathlib import Path

archive = Path(__file__).resolve().parents[3] / 'data/orbit/p50/excursions_orbit1_to_1e13.txt.gz'
bounds = [64_000_000, 10**8, 10**10, 10**12, 10**13]
rows = 0
four = 0
resume = 2
print('bound,excursions,visits_to_four')
with gzopen(archive, 'rt') as source:
    for row in source:
        s, _, entry, steps, ne, no, nodd, span, _, _, _ = map(int, row.split())
        start = 2*s*s
        assert s%2 and start >= resume and entry in (0,4)
        assert steps == ne + no + nodd and ne + no >= 1
        # Each recorded excursion omits its 2 mod 4 endpoints. All its
        # even terms are multiples of four, irrespective of valuation.
        while bounds and bounds[0] <= start:
            print(bounds.pop(0), rows, four, sep=',')
        resume = start + span
        assert span > 0 and resume%4 == 2 and resume <= bounds[0]
        rows += 1
        four += ne + no
for bound in bounds:
    print(bound, rows, four, sep=',')
