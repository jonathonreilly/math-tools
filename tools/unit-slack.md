---
name: Realizing unit extensions by slack coordinates
does: Decide whether selected unit columns realize a full affine face using packings, with an odd-gap construction for cycles.
use_when: An incidence matrix fails total unimodularity minimally and additional simplicial vertices may supply missing dimensions.
kind: construction
field: Polyhedral combinatorics
status: proved
checked: Codex checked the projection, slack perturbation and odd-cycle completion. Perfect graph structure is used as cited. No obstruction enumeration replay.
source: https://github.com/EliotCassidy/Maths/blob/fe8c7b9eac40ecb07ff904ee09d1aaf987ad9595/box-perfect-graphs/extensions/extensions.pdf Lemma 3.1, Theorems 5.9–5.10, pp. 4–5, 8–9
found: 2026-12-28
---

## Statement

**PROVED.** Let $A$ be an $m\times m$ binary matrix that is not totally unimodular but every proper submatrix is. For nonempty $R\subseteq[m]$ append the unit columns indexed by $R$ to obtain $M$. There exists a perfect graph on the columns with each row a clique and $\{z\in\mathrm{STAB}:Mz=\mathbf1\}$ of dimension $|R|$ iff the following test passes. For every collection $P$ of columns of $A$ with disjoint supports, let $U(P)$ be its uncovered rows. The vectors $1_{U(P)}$ with $U(P)\subseteq R$ must affinely span $\mathbb R^R$. Here $\mathrm{STAB}$ is the convex hull of stable set indicators. One can require the displayed cliques to be exactly the tight maximal cliques.

For odd cycle edge-by-vertex incidence this is equivalent to at least three odd forward gaps between successive edges of $R$, counting the return. For matrices other than odd-cycle incidence up to row and column permutations, the equivalent test is existence of $x>0$ with $Ax=\mathbf1$ off $R$ and $Ax<\mathbf1$ on $R$.

## Why it works

**CHECKED.** Projection to new coordinates $s$ inverts as $x=A^{-1}(\mathbf1-I_R s)$. Stable points project to uncovered sets. Where the column intersection graph is perfect and its cliques lie in rows (source Lemmas 2.2–2.3 outside the cycle case), attach a simplicial vertex to each selected row. Packings lift. A spanning average has every coordinate positive because no inverse entry vanishes (**CITED** minimal non-TU structure). Conversely strict slack leaves an open relative neighbourhood in the clique description. Small moves $-\epsilon A^{-1}1_T$ open further slacks.

On an odd cycle some packing must miss at least three edges, by parity and full span. Covered runs between misses alternate, so their lengths are even. Group the gaps into three odd sums, marking the three boundary edges. Delete these edges, then join the three sets of endpoints of the remaining even paths completely across sets. A singleton is allowed. A hole traversing a path interior must return in two steps since the endpoints have identical outside neighbours. Long antiholes exclude degree-two interiors. The endpoint graph is complete tripartite, giving perfection by the **CITED** strong perfect graph theorem. Alternate $1/4,3/4$ from each endpoint. Triangles retain slack $1/4$. For the extra selected edges subtract $A^{-1}1_{R\setminus T}/(8m)$ where $T$ is the triple. Each change is at most $1/16$, preserving strict triangle slack.

## Limits

Extra core edges are allowed. Requiring precisely the original column graph would exclude an odd hole. The zero-unit case has a different feasibility criterion. Deciding a prescribed set does not minimize its size.

## Tried on

- Yang–Mills (2026-12-28) · **ARGUED.** No direct application. Even an exact packing face gives no control of signed amplitudes.
- Minimum positive unit extension (2026-12-28) · **ARGUED, open in §8.** The slack test decides one proposed set. Upward closure alone gives no polynomial optimization algorithm.
