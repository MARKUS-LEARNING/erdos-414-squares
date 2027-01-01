# Even gates and finite merging

**Open question.** Do even gates occur arbitrarily high? A positive answer
would imply infinitely many square hits for every positive start. The finite
checks below establish no asymptotic frequency.

## What the proofs require

Write k = r − 1, S = k², U = r² and V = (r+1)². A landing at a cut S is
h(m) for some 1 ≤ m ≤ S < h(m). An even gate requires even r and every
even landing at S to hit U. An odd gate reverses both parities.

* Every even start through S either hits a square before passing S or
  lands even and reaches U. For an odd start a with 2a ≤ S, avoiding
  squares forever would make the doubled orbit stay 2 modulo 4 forever,
  contradicting the even-start result. Applying this to arbitrary tails
  proves recurrence under the unbounded gate hypothesis.
* If in addition every odd landing at U reaches a common value by V,
  all positive starts through S meet there. Unboundedly many such pairs
  suffice for #414. This uses the [general gate argument](../lean/E414/Gates.lean).
* For odd k ≥ 3, the takeoff m = k² − 3 guarantees a landing congruent
  to 2 modulo 4. Indeed k² ≡ 1 modulo 8, so m/2 ≡ 3 modulo 4 cannot be
  square. The next step preserves m modulo 4 and increases it by at least
  four. To reach U, every such landing must pass through the same
  **2b² with b odd and S < 2b² < U**. There is room for at most one
  integer b since the interval for b has length 1/√2. Its orbit must hit U.

Together these conditions are exact for k ≥ 3 and r even. A path from
2b² to U, capture of every 2 modulo 4 landing by 2b², and capture of
every 0 modulo 4 landing by U are equivalent to the gate
(`even_gate_iff_capture`).

See [EvenGates.lean](../lean/E414/EvenGates.lean) for the conditional
results. The numerical witnesses below were checked by programs outside Lean.

## How much does the doubled square explain?

The [sieve](../code/orbit/confluence/gates.cpp) tests all 3,999 even r
from 4 through 8,000. Each row adds a requirement.

| Requirement | Remaining |
|---|---:|
| An odd b with S < 2b² < U | 1,414 |
| The orbit of 2b² hits U | 29 |
| Every landing congruent to 2 modulo 4 hits U | 6 |
| Every even landing hits U | 5 |

At r = 8, the path 50 → 56 → 64 works, yet 58 → 62 → 66 misses.
At r = 30, both 842 and 846 reach 882 = 2·21² and then 900.
The other residue class defeats the gate via
844 → 850 → 862 → 866 → 870 → 886 → 890 → 898 → 902.
Thus even a successful path from the unique doubled square does not
establish the required capture of incoming paths.

## Local checks of long prefixes

The [archive](../data/orbit/p50/squares_orbit1_to_1e13.txt) selects
squares already visited by the orbit of 1, excluding the initial 1.
Nine of 11 even roots pass both tests. The exceptions 8 and 28 fail the
gate. All 11 odd roots pass the gate and seven also pass the second test.
This selected sample cannot estimate the frequency of gates.

| r | All starts through S | U | Common value for all landings at S |
|---:|---:|---:|---:|
| 1,974,368 | 3,898,125,050,689 | 3,898,128,999,424 | 3,898,128,999,893 |
| 1,974,413 | 3,898,302,745,744 | 3,898,306,694,569 | 3,898,306,694,586 |

The first window has 19 even landings at S and nine odd landings at U.
The doubled square is the [previously recorded](orbit1_pell_note.md)
2·1,396,089². The common value in that row is odd and below the next
row's S. It therefore encounters a square by the next row's U, either
before passing that cut or by the odd gate. This proves a square hit
for every start through the **first** S. The **second** S is the larger
bound for merging.

The [window checker](../code/orbit/confluence/local_gate.cpp) starts at
L = max(1,(r−2)²). A takeoff below L cannot cross S by
[h_lt_succ_sq](../lean/E414/AnnularDynamics.lean). Every positive orbit
increases, so the last takeoff through S is in [L,S]. The checker factors
[L,V] with a segmented sieve and advances the smallest distinct landing
until all coincide or the maximum exceeds V. For each reported prefix
join w, it independently counts divisor pairs on [L,w] and checks every
count against the first computation. Starting with w marked, it marks
x in descending order exactly when h(x) ≤ w and h(x) is marked.
Every integer in [L,S] must be marked. This checks the whole prefix
without iterating trillions of starting values.

## Retrying the 33 odd-gate misses

The [original scan](anchor_and_gates.md) required every even landing at
U to merge by V. Some such landings are unreachable from starts through S.
Checking only trajectories from S recovers 23 cases, raising the count
from 684 to **707 of 717** by the same deadline. The remaining ten
also merge later. In order of increasing r, the excess heights are
2, 146, 50, 1,118, 54, 62, 182, 686, 1,322 and 13,106.
The weaker check changes the set of paths tested, leaving the original
strict counts intact.

## Replay from the repository root

Keep assertions enabled. The last command prints the two largest windows
and the ten delayed roots with their excess heights.

```sh
for p in gates local_gate; do
  g++ -std=c++17 -O3 -Wall -Wextra "code/orbit/confluence/$p.cpp" -o "/tmp/$p"
done
/tmp/gates
python3 code/orbit/confluence/replay_gates.py /tmp/gates /tmp/local_gate
```
