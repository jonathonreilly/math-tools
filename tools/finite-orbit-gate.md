---
name: Gate projection with simultaneous finite-wall avoidance
does: Removes a whole invariant family of forbidden regions by minimizing their incidence count.
use_when: Projection may introduce constraints individually but every finite set of tests can be matched by an orbit point.
kind: construction
field: CAT(0) cube complexes
status: proved
checked: Codex checked the coset avoidance and strict decrease without assuming a finite total number of constraints.
source: https://arxiv.org/pdf/2612.34594 §3 Lemma 3.3 pp. 10–11 and Proposition 3.9 pp. 12–13
found: 2026-12-22
---

## Statement

PROVED in the source for its corners. CHECKED reusable formulation — Let \(G\) act by cubical automorphisms on a CAT(0) cube complex. Let \(\mathcal C\) be an invariant family of subsets of vertices, each a finite intersection of halfspaces. Some vertex lies in only finitely many members. For each \(C\) assume a subgroup \(Q\) exists whose finite-orbit vertices \(F_Q\) are nonempty and disjoint from \(C\). Then a vertex avoids all members. For any subgroup \(H\) with \(F_H\ne\varnothing\), one such vertex lies in \(F_H\).

## Why it works

Finite-orbit vertices form a convex set since intervals between fixed vertices are finite. A hyperplane has finite \(Q\)-orbit exactly when it crosses \(F_Q\). In the reverse direction gate a finite-orbit vertex into its carrier. A finite-index subgroup fixes the gate and the unique edge through it dual to the hyperplane.

Let \(y\) be the gate (nearest vertex) of \(x\) in \(F_Q\). The finite set separating \(x,y\) consists of hyperplanes of infinite orbit even under the finite-index stabilizer \(Q_y\). Given a finite wall list, avoid all equations taking one separator to a listed wall. Each excludes at most one coset of an infinite-index subgroup, so CITED Neumann covering gives \(a\in Q_y\) avoiding all. Thus \(ax\) and \(y\) agree on the list.

CHECKED — For any finite selection of forbidden sets through \(y\) use their defining walls together. Its size is bounded by the count at \(x\) by invariance. Now minimize that count. If \(x\in C\), choose its avoiding subgroup and match all sets through \(y\), now known finite. In addition \(ax\in aC\) whereas \(y\notin aC\) by invariance of \(F_Q\) under \(Q\). This contradicts minimality. Project once more into \(F_H\).

## Limits

Finite orbit need not mean fixed point. Infinite intersections need not be detected by any one finite wall list. A singleton forbidden set equal to a one-vertex complex shows why the avoiding subgroup is necessary. The paper’s verification of the hypotheses for its specific walls is separate.

## Tried on

- Yang–Mills (2026-12-22) — No clear application. Local gauge orbits on a compact Lie group do not supply this cubical gate or the infinite-index avoidance property.
