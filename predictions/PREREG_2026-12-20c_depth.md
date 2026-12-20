# Pre-registration C: collapse depth d(k) on 10^5 < k ≤ 2·10^5
Frozen 2026-12-20 (UTC), before d(k) was computed for any k > 10^5. Never edit this file.

Fits taken from k ≤ 10^5 (fits, not tests): mean d ≈ 1.47 ln k. On 5·10^4 < k ≤ 10^5 the data gave mean d = 16.44 and P(d ≤ 5) = 0.238.
Code: code/ann.c with the 2026-12-20 bounds-check fix. It now exits nonzero and writes no file if any front is left unresolved.

- P14. The mean of d(k) over the window lies in [16.9, 18.1]. (1.47 ln k averaged over the window gives about 17.5.)
- P15. P(d(k) ≤ 5) over the window lies in [0.205, 0.235]. It should fall below the earlier 0.238 if d → ∞ in distribution.
- P16. The maximum d(k) over the window lies in [120, 230].
- P17 (a consistency check, not a test). d(k) ≥ (length of the feederless run starting at (k+1)²) for every k in the window. This uses the feed3 counts.

What would change our minds: a window mean below 16.44 would suggest d(k) is not growing. A flat P(d ≤ 5) would suggest d is bounded in distribution, which would make limsup = ∞ hinge on rare outliers.
