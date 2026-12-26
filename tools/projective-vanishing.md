---
name: Projective frames eliminate measurable primitives
does: Force an alternating five-point cocycle to vanish without finding a bounded primitive.
use_when: A comparison in cohomology is delicate but the preceding cochain space vanishes on generic configurations.
kind: rigidity
field: Continuous bounded cohomology
status: proved
checked: Codex checked the frame symmetry and three oriented face determinants
source: https://hexagonmath.org/2612.08379v1 §3, Corollary 3.3, pp. 3–5
found: 2026-12-26
---

## Statement

PROVED. On $X=\mathbb{RP}^2$ with smooth measure class, any real measurable finite almost everywhere alternating function $f$ on $X^5$ invariant under $\mathrm{SL}_3(\mathbb R)$ as a measurable class, with $\sum_{i=0}^5(-1)^i f(x_0,\ldots,\widehat x_i,\ldots,x_5)=0$ almost everywhere, vanishes almost everywhere. Thus the bounded kernel vanishes as well.

## Why it works

CHECKED. Four generic points are a projective frame. A scalar cube root normalizes every projectivity to determinant one, so all permutations occur and no invariant alternating four-point primitive survives. PROVED. In the measurable projective double complex the only higher incoming sources for position $(4,0)$ are $(0,3),(2,1),(1,2)$. The full line stabilizer kills the first by reflection on the area class after removing the radical by dilation. The two-dimensional standard permutation representation has no sign copy, killing the second. For the last, write $u_i$ for logs of absolute diagonal entries. CHECKED. Since $u_3=-u_1-u_2$, $u_2\wedge u_3-u_1\wedge u_3+u_1\wedge u_2=3u_1\wedge u_2$. This injective first differential removes the last source. Ordinary degree four vanishes by duality on trace-free symmetric matrices. Consequently a measurable cocycle is exact with only the zero primitive possible.

## Limits

CITED machinery includes the projective resolution and van Est comparison. I did not check their foundations. Vanishing of measurable cohomology alone would not give injectivity for bounded cochains. Real four-dimensional frames admit an orientation distinction.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no use seen. Gauge-invariant loop configurations have moduli and lack the required transitivity.
