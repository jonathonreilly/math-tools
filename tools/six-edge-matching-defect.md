---
name: A six-edge budget for cubic matching defects
does: Classify every perfect-matching failure after deleting a vertex set and forbidding edges within a small cut budget.
use_when: Tutte deficiency is even and every minimum odd cut is trivial.
kind: rigidity
field: Matching theory
status: proved
checked: Codex by hand, all equality cases in the cut count
source: https://arxiv.org/pdf/2612.40745v1, Lemma 2.5, p. 3
found: 2026-12-26
---

## Statement

PROVED. In a finite loopless 3-edge-connected cubic graph G in which every three-edge cut isolates a vertex, delete A with |A|≥2 and |V(G)∖A| even. Forbid a set F of edges in G−A. Write b for the number of edges leaving A. Assume b+2|F|≤6. If G−A−F has no perfect matching, equality holds and it is bipartite with parts P,Q satisfying |Q|=|P|+2. Every edge out of A lands in Q, and both ends of every forbidden edge belong to Q.

## Why it works

CITED. Tutte's theorem gives a set P leaving q>|P| odd components. CHECKED. Parity forces q≥|P|+2. Their total original boundary is at least 3q and at most 3|P|+b+2|F|, hence every bound is tight. Each odd component is a singleton because its complement contains A. These vertices form Q. All incidence slots at P and all edges from A run to Q. Forbidden edges each account for two boundaries. An even component could now have no exterior edge, contrary to connectivity.

## Limits

A nontrivial three-cut permits a nonsingleton odd component. The threshold is attained by deleting two vertices in the same part of K₃,₃ with no forbidden edges. Planarity plays no role.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No use seen. A four-dimensional gauge lattice lacks the cubic degree and matching constraints giving this rigidity. Untested.
