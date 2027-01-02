---
name: Packing tree complements with disjoint label pools
does: Compute packing by a cycle-rank density and covering by a shortest weighted cycle, giving a logarithmic comparison.
use_when: A witness chooses a local pattern at each edge missed by a spanning tree, with separate resources for different edges.
kind: local-to-global
field: Extremal topological graph theory
status: proved
checked: CHECKED by Codex by reducing demands to forests, checking the walk count and evaluating the complete graph on five vertices
source: https://hexagonmath.org/2612.09495v1 Theorem 1.1 p. 2, Proposition 5.1 pp. 9–10, Lemma 5.3 and (13) p. 10
found: 2026-12-29
---

## Statement

PROVED for local pairs. CHECKED generalization. Let D be a finite connected multigraph, loops allowed, with cycle rank \(r>0\). At every edge e provide a finite nonempty family of nonempty subsets of a private finite label pool, with maximum disjoint packing \(p_e\) and minimum hitting set \(b_e\le C p_e\). Pools for distinct edges are disjoint. A witness is the union of one such subset per edge outside a spanning tree. Its family has maximum disjoint packing \(\nu\) and minimum hitting set \(\tau\) given by
\[
 \nu=\min_{\beta(A)>0}\left\lfloor\frac{\sum_{e\in A}p_e}{\beta(A)}\right\rfloor,
 \qquad \tau=\min_{\text{cycle }F}\sum_{e\in F} b_e
 \ \le\ 4C(\nu+1)(2+\lceil\log_2(2r)\rceil),
\]
where \(A\subseteq E(D)\) and \(\beta(A)=|A|-|V(D)|+\#\mathrm{components}(V(D),A)\). For pairs take \(C=2\) by covering with endpoints of a maximal matching.

## Why it works

A tree can include all disabled edges exactly when they form a forest. For k disjoint witnesses, edge e must lie in at least \(d_e=(k-p_e)_+\) of k trees. Replace it by that many parallel copies. A partition into k forests is necessary and sufficient since each forest extends to a tree, and private disjoint choices realize all remaining demands. By the CITED Nash–Williams forest theorem the conditions are \(\sum_A d_e\le k(|A|-\beta(A))\) for each A, with a positive loop demand impossible. They imply \(k\beta(A)\le\sum_A p_e\). Conversely use this last inequality on the positive-demand subset and monotonicity of graphic rank.

At \(k=\nu+1\) some connected component of a violating set has positive cycle rank b and total length \(L<kb\) with lengths \(p_e\). For \(b=1\) take its cycle. Otherwise prune leaves and suppress degree-two vertices, adding lengths, leaving \(v\le2b-2,\ m\ge b\) vertices and edges respectively. A stationary nonbacktracking walk of \(t=2+\lceil\log_2(2b)\rceil\) edges started at a uniform oriented edge has expected length at most \(tL/m\). Uniformity persists since each outgoing direction at degree d receives contributions from \(d-1\) predecessors. At least half the probability is on walks of length at most \(2tL/m\), each of probability at most \(1/(2m\,2^{t-1})\). Their number exceeds \(v^2\). A repeat, or two different simple paths with the same endpoints, gives a cycle of length at most \(4tL/m\). Lift the cycle and pay C times its length.

## Limits

A shared label can disable multiple edges or prevent simultaneous choices. In \(K_5\) with a private triangle of pairs on each edge, every witness uses six of ten pools, hence \(\nu=1\), while \(\tau=6\). The source obtains the private pools by extremal genus rigidity. I did not verify the full converse construction of the embedded arrangement.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED. No direct gap use seen. Distinct plaquette surfaces may share the same link variable, so the private-pool hypothesis fails even before accounting for amplitudes. A logarithmic loss in an increasing cycle rank would also need compensation.
