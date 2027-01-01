"""Replay selected archive windows and retry the failed odd-gate deadlines."""
import csv
from pathlib import Path
import re
import subprocess
import sys


def run(args, roots=()):
    output = subprocess.check_output(args, input="".join(f"{r}\n" for r in roots), text=True)
    return [tuple(map(int, row)) for row in list(csv.reader(output.splitlines()))[1:]]


def delayed_joins(roots):
    # Full divisor sieve, independent of the segmented windows.
    limit = 1_000_000
    tau = [0] * (limit + 1)
    for d in range(1, limit + 1):
        for n in range(d, limit + 1, d):
            tau[n] += 1
    max_tau = max(tau)
    for r in roots:
        cut = (r - 1)**2
        paths = {x + tau[x] for x in range(max(1, cut - max_tau + 1), cut + 1)
                 if x + tau[x] > cut}
        while len(paths) > 1:
            x = min(paths)
            paths.remove(x)
            paths.add(x + tau[x])
        yield paths.pop() - (r + 1)**2


if __name__ == "__main__":
    _, gates, local = sys.argv
    archive = Path(__file__).resolve().parents[3] / "data/orbit/p50/squares_orbit1_to_1e13.txt"
    archive_roots = [int(r) for r in re.findall(r"^SQUARE .* root=(\d+) s=", archive.read_text(), re.M)]
    roots = [r for r in archive_roots if r % 2 == 0]
    rows = run([local], roots)
    assert len(roots) == 11 and [row[0] for row in rows] == roots
    assert [r for r, _, _, _, gate, join, _ in rows if not (gate and join)] == [8, 28]
    assert rows[-1] == (1974368, 3898125050689, 19, 9, 1, 3898128999893, 3898128999893)
    print("Largest archived even gate", rows[-1])

    odd = [r for r in archive_roots if r % 2]
    odd_rows = run([local], odd)
    assert len(odd) == 11 and [row[0] for row in odd_rows] == odd
    assert all(row[4] for row in odd_rows)
    assert [row[0] for row in odd_rows if not row[5]] == [3, 9, 39, 185]
    assert [row[0] for row in odd_rows if not row[6]] == [9]
    assert odd_rows[-1] == (1974413, 3898302745744, 9, 23, 1, 3898306699094, 3898306694586)
    assert rows[-1][-1] < odd_rows[-1][1] and rows[-1][-1] % 2 == 1
    print("Largest archived odd gate", odd_rows[-1])

    missed = [k + 1 for k, _, _, join in run([gates, "--detail"]) if not join]
    retries = run([local], missed)
    assert len(missed) == 33 and [row[0] for row in retries] == missed
    assert all(row[4] and not row[5] for row in retries)
    late = [row[0] for row in retries if not row[6]]
    assert late == [5, 9, 19, 99, 137, 195, 197, 531, 615, 931]
    delays = list(delayed_joins(late))
    assert delays == [2, 146, 50, 1118, 54, 62, 182, 686, 1322, 13106]
    print("Late middle roots and excess heights", dict(zip(late, delays)))
