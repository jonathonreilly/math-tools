---
name: Finite boundary types and capacity descent
does: Gives a well-founded complexity for Boolean cuts even if the associated subgroups can descend indefinitely.
use_when: Translates of one bi-invariant cut generate many boundaries and descending stabilizers need not terminate.
kind: local-to-global
field: Geometric group theory
status: proved
checked: Codex checked the finite dictionary and the disjointness test on a directed edge.
source: https://arxiv.org/pdf/2612.34594 §2.2–2.3 Lemmas 2.3–2.10 pp. 4–8
found: 2026-12-22
---

## Statement

PROVED — Let \(G\) have finite symmetric generating set \(S\), \(H\le G\), \(HAH=A\). Suppose neither \(A\) nor its complement lies in finitely many right \(H\)-cosets and \(\Delta_t A=A\triangle At^{-1}\) does for every \(t\). For every Boolean combination \(B\) of finitely many left translates of \(A\), every \(\Delta_s B\), \(s\in S\), is a finite symmetric difference of left cosets from one fixed finite list of intersections of conjugates of \(H\).

Order the commensurability classes by \(P\preceq Q\) iff \([P:P\cap Q]<\infty\). Replace each class by the intersection of its representatives in the list. The expression in distinct such cosets is unique. Label classes by longest strict-chain length ending there. For a nonempty proper cut use maximal occurring height as rank and number of occurrences at that height (counted by generator and coset) as capacity. A corner, the intersection of a side of each of two cuts, if nonempty and proper, has rank at most the larger rank and at that height uses only occurrences from the original cuts.

## Why it works

Choose finite \(E_t\) with \(\Delta_t A=\bigcup_{f\in E_t} Hf\). On a possible boundary patch \(uHf,\ f\in E_s\), membership of \(uh\) in any translate \(vA\) is independent of \(h\in H\). Membership at \(uhf,uhfs\) differs by tests in \(vHqf,\ q\in E_f\cup E_{fs}\). Thus only conjugates by \(f,qf\) and their intersections occur when indicators are multiplied over \(\mathbb F_2\). CITED Neumann's coset covering lemma gives a point on any top coset avoiding every distinct coset of equal or lower height, simultaneously for a finite list. That proves uniqueness and detects the boundary inclusion.

CHECKED — When two adjacent corners partition \(E\) and both have top occurrences inherited solely from \(E\), these lists are disjoint. Otherwise the detecting edge crosses both pieces and \(E\), impossible since a crossing of \(E\) has exactly one endpoint in one piece. Hence they cannot both equal or exceed a positive minimal capacity of \(E\). Lemma 2.10 supplies the inheritance in the comparable case.

## Limits

The finite dictionary uses right invariance at \(uh\). Merely tracking the subgroup can lose termination. I did not check the final tree construction or external formalization.

## Tried on

- Yang–Mills (2026-12-22) — No direct use seen. Even a fixed finite collection of loop shapes at one mesh is generally enlarged by later blocking. The argument needs a common finite list closed under the boundary operations.
