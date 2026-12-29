---
name: Bounding an integer trade by gluing signed triangles
does: Lower-bounds the mass of a three-way integer array using indecomposable mixed moments and zero line sums.
use_when: Line cancellations are cheap individually but the slice moments forbid splitting the occupied labels.
kind: counting
field: Discrete tomography and moment matching
status: proved
checked: Codex checked the two boundary ranks, the incidence count and the prime-level test. No enumeration used.
source: https://doi.org/10.5281/zenodo.25646405 §5, pp. 5–6, Lemmas 5.1–5.2, Proposition 5.3
found: 2026-12-27
---

## Statement

**PROVED** Let \(X,Y,Z\) be finite real sets with \(N=|X|+|Y|+|Z|\). Suppose \(0\ne\mu:X\times Y\times Z\to\mathbb Z\) occupies every level on each axis and sums to zero on every axis-parallel line. Require that each of the three vectors obtained by cycling
\[
c_x=\sum_{y,z} yz\,\mu(x,y,z)
\]
has no proper nonempty zero-sum subfamily. Then \(\|\mu\|_1\ge2(N-2)\).

On three copies of \(\{0,\ldots,p-1\}\) for prime \(p\ge3\), it suffices in place of indecomposability that every moment of total degree at most \(p\) vanishes and none of the three vectors is identically zero.

## Why it works

**CHECKED** Make one triangle with axis-colored vertices per unit of absolute mass, marked by the sign. Pair opposite signs over each fixed edge label by the line sums. Keep repeated glued edges distinct. In a connected component under these gluings with \(F\) faces, \(V\) distinct colored labels, and \(3F/2\) edges, work over \(\mathbb F_2\). The face boundary has kernel the constants because neighbors must have equal coefficients. The edge boundary has rank \(V-1\) by connectivity. Their composition is zero, so \(F/2\ge V-2\). This needs no manifold assumption.

With \(C\) components, the incidence graph between components and \(X\)-labels is connected. Otherwise a proper subset of labels fills entire components and its mixed moments cancel in opposite pairs over \(yz\)-edges. Thus there are at least \(|X|+C-1\) incidences, and similarly for both other colors. Summation yields \(\|\mu\|_1/2\ge N+C-3\).

**CHECKED** At prime level orthogonality against degrees \(0,\ldots,p-2\) makes each nonzero vector proportional to \(((-1)^j\binom{p-1}j)_j\) by finite differences and Vandermonde rank. Every entry of this last vector is one modulo \(p\). No proper nonempty subsum vanishes.

## Limits

**PROVED** For even level count at least four the two end coefficients already cancel. The full five-level result also needs slice estimates for missing levels or nonzero line sums. I did not audit every planar case.

## Tried on

- **ARGUED** Yang–Mills (2026-12-27), no direct use seen. Signed surface expansions would need integer multiplicities, exact line balance and an independent indecomposability argument.
- **ARGUED** Prouhet–Tarry–Escott and multigrade moment matching (2026-12-27), open for other grids. Test the three mixed vectors first. A zero vector defeats the prime-level shortcut.
