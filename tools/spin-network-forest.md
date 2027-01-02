---
name: A forest bound on spin-network density
does: Bounds the sum of squared basis values in one label sector by charging only the vertices needed to break cycles.
use_when: A Peter–Weyl tail estimate has to hold pointwise on a compact lattice and the bound from one colour is expensive.
kind: bound
field: Compact group representations and lattice gauge theory
status: proved
checked: CHECKED the normalized contraction, leaf identity, cube example and sharp cycle case by hand. No check of the source's numerical gap certificate.
source: Brown project, Claude manuscript, https://github.com/JesseBrown1980/yang-mills-4-dimensional-continum-proof/blob/78ee3638fd6da52f8c8688ec61c4dd19a9d06d43/paper/su2-gap-093/paper.pdf §5, Lemma 8. https://github.com/JesseBrown1980/yang-mills-4-dimensional-continum-proof/blob/78ee3638fd6da52f8c8688ec61c4dd19a9d06d43/docs/certificate-atlas/NOTE-YM4-BOX-R136-20261230.md §3 for an averaged alternative. The forest extension is derived here.
found: 2027-01-01
---

## Statement

**CHECKED.** On a finite loopless graph, orient each edge and label it by a unitary irreducible representation of a compact group, of dimension $d_e$. Use probability Haar measure on each link. At a vertex $v$ let $D_v=\prod_{e\ni v}d_e$ and let $r_v$ be the dimension of invariants in the incident tensor product with duals at the opposite ends. Take the standard orthonormal spin networks with these fixed labels, indexed by orthonormal invariant tensors. If any $r_v=0$ the sector vanishes. Otherwise for every induced forest $F$ of vertices, writing $D=\prod_e d_e$, one has
$$
 \rho(U)=\sum_s|s(U)|^2\ \le\ D^2\prod_{v\in F}\frac{r_v}{D_v}
 =\left(\prod_v r_v\right)\prod_{v\notin F}\frac{D_v}{r_v}.
$$
Parallel edges make a two-cycle. Trivial edges may be discarded. Minimize the sum of $\log(D_v/r_v)$ on a feedback vertex set.

## Why it works

**PROVED** in the source for a single colour on a bipartite graph by a submatrix norm. **CHECKED** for forests as follows. For each edge let $\psi_e$ be the vectorized representation matrix divided by $\sqrt{d_e}$. Its two reduced density matrices are identities divided by $d_e$. By Peter–Weyl normalization, $\rho/D^2$ is the expectation in $\bigotimes_e\psi_e$ of the product of the invariant projections at the vertices. Dropping projections outside $F$ increases it. At a leaf trace out all but its one retained edge against the maximally mixed states. The remaining operator commutes with the irreducible action, so Schur's lemma and the trace make it $(r_v/D_v)I$. Remove the leaf. An isolated vertex has the same scalar expectation. Repeat.

## Limits

**CHECKED.** The Haar mean is $\prod r_v$. For a cycle with a common label, delete one vertex and get $d^2$, attained when the holonomy is the identity. Disjoint cycles multiply this loss. Dense supports can give a factor exponential in volume. A distributional estimate may win. In the cited §3, links on a simple SU(2) character loop that share no plaquette can be averaged independently after freezing the rest. This argument requires checking repeated occurrences before taking products.

## Tried on

- **Yang–Mills, 2027-01-01 · CHECKED.** Put spin one on the twelve edges of one cube. The unique trivalent intertwiner gives $r_v=1$. Keep one colour and one vertex of the other. A star and an isolated vertex give $3^9$, improving the one-colour $3^{12}$ by 27. **ARGUED.** Try the estimate on omitted label sectors in the small-box trace. Reject it as a uniform relative bound on growing boxes by the disjoint-cycle test. The physical-scale estimate is open.
