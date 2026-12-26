---
name: Two rootings and simultaneous branch replacement
does: Grow a subcubic tree with prescribed degree parity by a bounded exchange or decrease the omitted edge count.
use_when: Ordinary leaf attachment violates parity or saturates a compulsory degree-two vertex.
kind: construction
field: Extremal graph theory
status: proved
checked: Codex checked the rerooting contradiction, spare branch count and fourteen-edge budget.
source: https://arxiv.org/pdf/2612.41223v1, pp. 2–3 and 7–11, Lemmas 2.1, 3.1–3.3 and Proposition 3.4
found: 2026-12-26
---

## Statement

PROVED. Let \(G\) be a simple graph on \(n\ge2\) vertices and \(\varnothing\ne S\subset V(G)\) of even size (allow equality with the vertex set). Assume \(d(x)+d(y)\ge n+1\) for distinct \(x,y\) whenever they are nonadjacent or both in \(S\). A tree is admissible if it contains at least two vertices and all of \(V\setminus S\), with degree two there and degree one or three on its remaining vertices. For every nonspanning admissible \(T\) there is an admissible \(T'\) with \(|E(T)\triangle E(T')|\le14\) that either adds two to the order or preserves order and strictly reduces the number of graph edges on omitted vertices.

## Why it works

Write \(R=V\setminus V(T),\ r=|R|\ge2,\ L,C\) for leaves and branch vertices. For omitted \(z\) put \(B_z=N_G(z)\cap V(T),\ b_z=d_L(z)-d_C(z)\). Without a six-change extension, each leaf has at most one omitted neighbor and \(b_z\ge r+1-d_R(z)\) (Lemma 3.1). If \(R\) contains an edge, Lemma 3.2 either subdivides and attaches or replaces one branch to decrease its edge count.

For independent \(R\), suppose a tree edge lies in \(Z=B_z\). Subdivide by \(z\), root there, and take \(Y=B_y\) for another omission. No edge can point from \(Y\) to \(Z\), else reconnect its child to \(z\) and attach \(y\) to its parent. At most one edge points from \(M=Y\cap Z\) to \(Y\setminus Z\). With two, subdivide the shallower by \(y\) in the original tree and root there. The deeper edge keeps its direction, violating the swapped prohibition. Members of \(M\) are nonleaves. Their distinct children require at least \(|M|-1\) vertices outside \(Y\cup Z\), contradicting \(|Y|+|Z|\ge n+1\).

Thus every \(B_z\) is tree-independent. Count edges missing it by \(h_z=n-r-1-2|B_z|+b_z\). Pairwise degree sums give \(\sum h_z\le\sum b_z-r(r+2)\). Write \(L_0,C_0\) for members with no omitted neighbor. Then \(|C_0|\ge |L_0|-2+\sum b_z\). A branch of \(C_0\) whose three tree neighbors do not all belong to every \(B_z\) costs one missed edge. Double charges are safe since an edge between two such branches misses all \(r\) sets. Hence more than \(|L_0|\) branches can each be replaced by any omission. Single replacements force their graph leaf-neighborhoods to be nonempty subsets of \(L_0\). Two share a leaf. They are nonadjacent in the tree, so replace both and attach both old branches to that leaf. CHECKED the cost is at most \(6+6+2\).

## Limits

The degree sum also applies to adjacent pairs inside S. Single-replacement trees must still obey Lemma 3.1 if no fourteen-change improvement exists. The initialization and full running-time proof are separate and not fully checked here.

## Tried on

- Yang–Mills (2026-12-26) ARGUED, no use seen. A four-dimensional nearest-neighbor lattice fails the density hypothesis as its volume grows.
