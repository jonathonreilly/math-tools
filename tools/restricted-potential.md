---
name: A potential for a coloring with asymmetric predecessor bounds
does: Turns positive induced-subgraph slack into a three-color order with a designated high-capacity class.
use_when: Deleting a vertex is easy only if its neighbors can be barred from one color.
kind: construction
field: Extremal graph theory
status: proved
checked: CHECKED by Codex — minimal-counterexample reduction, tight intersections and the charge balance
source: https://github.com/Javilop/erdos-568-clique-test/blob/e3a8692f0732271bc353a6acea7498e5b37a7031/paper.pdf §2 Lemma 2 pp. 2–3
found: 2026-12-26
---

## Statement

PROVED. Partition the vertices of a finite simple graph into $U,R$. Assume for every nonempty $S$ that $\phi(S)=4|S\cap U|+3|S\cap R|-3e(S)>0$, where $e$ counts induced edges. There is a proper coloring $A,B,C$ with $A\subseteq U$ and a linear order with the following property. Each vertex in $A$ has at most three earlier neighbors in total. Each vertex in $B$ or $C$ has at most one.

## Why it works

In a smallest counterexample minimum degree is two, since a leaf can use $B$ or $C$. For each free vertex $v\in U$ of degree two or three delete it and restrict its neighbors to $R$. A witness $S$ losing positivity meets $j$ neighbors. Its old potential is at least $3j-3$ from $S+v$ and it loses at most $j$, forcing $j=1$ and potential one. Draw an arrow to that unique free neighbor.

CHECKED. Intersect all tight witnesses pointing to $w$. Intersecting tight sets stay tight by $\phi(S)+\phi(T)=\phi(S\cap T)+\phi(S\cup T)+3e(S\setminus T,T\setminus S)$. The intersection contains $w$ and excludes every source. Removing $w$ leaves a nonempty set of positive potential, hence at least two neighbors of $w$ cannot send to it. Start charges $8-3d$ on free vertices and $6-3d$ on restricted ones. Send $4-d$ along each arrow. Receipts at most $2(d-2)$ leave all final charges nonpositive, impossible since the total is $2\phi(V)>0$.

## Limits

Strict inequality is needed. Testing the whole graph alone misses dense subgraphs. The subsequent triangle argument also requires no four-cycle.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use seen. The potential measures unweighted graph sparsity, absent in the four-dimensional lattice.
- Erdős 568 (2026-12-26) · PROVED use. A clique Ramsey bound forces the induced sparsity via the paper's Lemma 1.
