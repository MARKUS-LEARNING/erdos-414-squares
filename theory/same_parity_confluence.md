# Two waters: merging within a parity class is equivalent to #414

1 January 2027. Inspired by river confluences: two rivers of different colour can flow side by side without mixing, with a barrier (Arabic *barzakh*, برزخ) between them.

## 1. The equivalence (Formalized)

SameParityMeet says any two positive starts of the same parity meet. **Theorem** `all_meet_iff_same_parity`: AllMeet ⇔ SameParityMeet. See [SameParity.lean](../lean/E414/SameParity.lean).

Proof idea. Only one cross-parity merge is needed, and it is explicit: h(4) = 7 = h(h(3)). Suppose an odd m never hits a square. Then m meets 3, so the orbit of 7 is eventually the odd orbit of m. Also 2m meets 4, so the orbit of 7 is eventually 2·(orbit of m), which is even. That is a contradiction, so every odd start hits a square. After that, `all_meet_iff_four` finishes the proof.

Caution. Parity here means parity of the **starting point**. An orbit changes colour at every square, so SameParityMeet still hides square hits. The statement is logically clean, but the squares have not gone away. We did not find this equivalence stated elsewhere. Priority is unchecked, and it may be folklore.

## 2. The two time scales (Observed)

Setup. The front at height H is the set of points m < H whose step reaches at least H, so every orbit passes through it. [Programs](../code/orbit/confluence/).

| H | pair H−1, H−2 (odd gap) | all strands | odd strands only, median / worst\* | even strands only, median / worst\* |
|---|---|---|---|---|
| 10⁵ | 4,120 | 4,196 | 35 / 249 (2.9 L²) | 439 / 2,377 (3.0 L³) |
| 10⁶ | 15,569 | 15,875 | 53 / 369 (1.9 L²) | 726 / 3,541 (1.3 L³) |
| 10⁷ | 57,180 | 57,268 | 74 / 445 (1.7 L²) | 1,113 / 4,289 (1.0 L³) |
| 6·10⁷ | 183,776 | 183,803 | 103 | 1,424 |

- Entries are the height above H at which merging completes. The first two columns are means over 1,500 random H.
- L = log H.
- \*Worst case over 200,000 consecutive H starting at the start of each decade, excluding H where a strand hits a square before merging.
- The full coalescence equals the merge of the odd-gap pair H−1, H−2 to within 2%. That merge happens on the square scale (≈ 13–24·√H).
- Within one colour, merging finishes in polylog height, far below the gap between squares. Even strands are slower. The classes 2 mod 4 and 0 mod 4 form a weaker, one-way barrier: entry into 2 mod 4 is free, and the only exit is at 2s².
- This matches Li's Remark 8.34 ("same-parity annular coalescence") and the observation from issue 49 that surviving walkers at squares have opposite parity.

## 3. What this suggests

**Local Confluence, LC (Conjectured).** There is a C such that for every large H, two front strands of the same *current* parity merge below H + (log H)^C, unless one of them hits a square first.

- LC implies that between consecutive squares, the front eventually consists of at most two rivers, one odd and one even. This is the non-annular form of the issue 49 observation |U_k| ≤ 2 with opposite parity, so it is **not new as a phenomenon**.
- **LC does not imply #414.** The shadow pair (m, 2m), with m odd and avoiding squares, is consistent with LC: an odd river and its double flowing side by side forever. LC together with Conjecture A (the main river hits squares infinitely often) does give #414, because each square hit lets the two rivers join.
- So the problem splits as **local mixing within a colour** (LC, a short-interval statement about τ) plus **crossing the barrier at squares** (the Pell-type square hitting of Conjecture A). The second part is the old parity wall. It remains the hard core.
