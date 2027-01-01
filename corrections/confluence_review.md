# Corrections to the confluence experiments

Applies to [the original note](../theory/same_parity_confluence.md) and the branch discussion. [Cut rigidity](../theory/cut_rigidity.md) gives the subsequent conditional theorem.

- The height at which the entire front coalesces can exceed the height at which H−1 and H−2 meet. At H = 9 the front is {6,7,8}. The paths 7 → 9 → 12 and 8 → 12 meet at 12. The path 6 → 10 → 14 → 18 joins them only at 18, since 12 → 18.
- The mean differences were small. Exact discrepancies in the four seeded samples were 50, 52, 26 and 11 out of 1,500 respectively. The pair and full-front measurements use the same H in each comparison.
- The 249 / 2,377 maxima came from the scan beginning at 10,000. For the 200,000 consecutive heights beginning at 100,000 the maxima were **267 odd and 3,017 even**. The starting height is a label for the window. The program normalizes by its logarithm.
- The worst-case scan excludes interrupted groups. The median program records interruptions and continues through them. It groups by takeoff parity at the selected front, with no subsequent regrouping. The random samples use H between the displayed base and 1.2 times that base, so the largest sample extends beyond 60 million. The reported growth rates are descriptive.
- An orbit starting at or above H need not pass through the front below H. Arguments about fixed starts take H sufficiently large for those starts.
- The existence of a shadow obstruction has not been proved. Compatibility with the local picture does not prove that local confluence fails to imply universal merging. Also, the example at 400 in the [review](../docs/REVIEW_2027-01-01.md) addresses individual pairings. A finite unpaired hit cannot refute a converse concerning infinitely many hits and arbitrarily late pairs.

The [three original programs](../code/orbit/confluence/) now compute the maximum divisor count across each sieve instead of assuming a fixed search depth. Array access on walks is guarded by assertions. Each was rerun with assertions enabled on Linux. The seeded measurements use the system C library's rand implementation.

```sh
for p in color kingman worst; do
  gcc -O3 "code/orbit/confluence/$p.c" -lm -o "/tmp/$p" && "/tmp/$p"
done
```
