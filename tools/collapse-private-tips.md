---
name: Collapsing private replacement points in a minimal obstruction
does: Reduce an unbounded choice of replacement points to two extra names and prune lists using a necessary blocking test.
use_when: Success means avoiding intersections, so extra conflicts preserve failure and local constraints involve fixed rows.
kind: computation-to-proof
field: Extremal set theory
status: proved
checked: CHECKED by Codex — checked the six target faces, the direction of compression and pruning, and the obstruction with two exceptions
source: https://github.com/Javilop/erdos-719-double-insertions/blob/4990f0eb15e77079e43042ef1163618c5156a6a3/paper.pdf §§5–8 pp. 5–8, Lemma 3, correction p. 9 and example p. 12
found: 2026-12-26
---

## Statement

PROVED reduction. Write strings for sets. Touch means at least three common points, and avoid means otherwise. Fix $U=0123,\ T=1234,\ S=0235$. Take pairwise avoiding four-sets $V$ that avoid $U$ and touch $T$ or $S$. The primary target $A$ is $T$ if touched, otherwise $S$. Every option replaces one point of its row by a point outside that row and must avoid $U$ and every other row. It is live if it avoids both targets.

An ordinary list consists of $V-p+y$ for all three $p\in V\cap A$, using one $y\notin V\cup A$. At most one list may instead have either form below.

- Two of the same three deletions. If the row touches both targets require at least one live option.
- Two extensions of one triple of $V$ contained in neither target, by distinct tips outside $V$. Require at least one live option.

If a pairwise avoiding choice of one live option per row can fail, it can fail on at most six rows and fourteen points, even after the iterative filter below. The paper reports exhaustive checks giving existence of a choice.

## Why it works

CHECKED. Every row claims at least one of $124,134,234,025,035,235$. No two claim the same one, and only $2345$ can claim two. Thus at most six further row points are needed beyond $0,\ldots,5$. Fix all these points. Map unused tip names to two new symbols, separating the two tips in the exceptional common-triple list. Each individual option remains injectively labeled. Status against fixed sets stays unchanged. A conflict survives and a new one is harmless because an avoiding choice in the image lifts. Start with a failure of minimum row count among all instances. Its image remains minimal by that global choice.

Generate possible lists with the exception position fixed. Drop a list if no choice of one live option at every other row, from the union of surviving lists there, can block all its live options. Ignore conflicts among those chosen blockers. Iterate. In a minimal failure, deleting any row admits a choice that must block the entire missing list. Induction preserves all its lists.

PROVED application in the paper using the reported search. For a maximum packing, two uncovered noncontacting targets touching one common row would permit replacing that row by both targets and replacing every other touched row by a private live choice. This increases the packing by one. When two faces were already bought at the common row the remaining targets therefore use either a single deletion or the same new tip. One more face covers them.

## Limits

CHECKED counterexample to allowing two short lists. Rows $2346,0256$ have live lists $(2467,2367)$ and $(2567,0267)$. Every choice shares $267$. A target avoiding the original row can also block two book tips, as the source correction explains. I did not replay the exhaustive searches or the separate one-insertion lemma.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No use seen for continuous group integration. Identifying two link values changes weights even if it preserves a forbidden intersection.
- Erdős 719 (2026-12-26) · PROVED in the paper with a computer step for the stated lists. A larger exception class needs an additional compatibility condition.
