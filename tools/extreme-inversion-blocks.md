---
name: Ordered blocks from maximal rank displacement
does: Keep a constant fraction of incidences in disjoint ordered blocks with an extreme edge in each.
use_when: Two endpoint orders conflict and only one side has distinct endpoints.
kind: construction
field: Ordered graphs
status: proved
checked: CHECKED by hand here, tie ordering, removal width and strict separation.
source: https://arxiv.org/pdf/2612.39949 §3, Lemma 3.2, pp. 9–10 and Claim 3.4
found: 2026-12-26
---

## Statement

**PROVED.** For finitely many edges between two disjoint linearly ordered vertex sets, assume distinct left endpoints. Select blocks \(S_h=\{f_h\}\sqcup T_h\) in strictly increasing order on **both** sides (all endpoints of one block precede all of the next). Within each block \(f_h\) is leftmost on the left and rightmost on the right, or the reverse. Ties are allowed on the right within a block. With \(t\) blocks one can ensure
\[
 |E|\le t+4\sum_h |T_h|.
\]

## Why it works

**CHECKED.** Rank by left endpoint \(p\) and by right endpoint \(q\), breaking right ties by decreasing \(p\). Increasing both ranks guarantees strict vertex order. If \(d=\max|p-q|=0\) keep singletons. Reverse both orders if needed to get an edge \(f\) with \(p=k,\ q=k+d\). At least \(d\) edges have \(p>k,\ q<k+d\). Choose \(d\) of them. In this block \(k\le p\le k+2d,\ k-d<q\le k+d\). Recurse on \(p\le k-2d\) and \(p>k+2d\). The displacement bound separates both ranks strictly, at cost at most \(4d\) removed ranks.

**PROVED application.** One can combine a choice inside a block with maximal savings in earlier or later blocks to separate attainable sums or differences across blocks.

## Limits

**ARGUED.** This need not retain many blocks of a specified size or orientation. I checked the extraction, not all of the path concatenations in §3.

## Tried on

- **Yang–Mills (2026-12-26), ARGUED, untested.** Apply to a matching of link occurrences in two ordered transport words. First check if the chosen blocks contain genuine inversions. Perfectly aligned lists may give only singletons and no commutator gain.
