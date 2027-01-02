---
name: Common-threshold rounding in an obtuse superbase
does: Bound covering radius by all dual successive minima via a weighted frame of difference forms.
use_when: A lattice admits a basis whose augmentation by its negative sum has pairwise nonpositive inner products.
kind: bound
field: Geometry of numbers
status: proved
checked: CHECKED the common-threshold variance, projected trace inequality and layer integration by hand.
source: https://hexagonmath.org/2612.09673v1 §6.5, frame lemma for lattice covering
found: 2026-12-29
---

## Statement

PROVED. If $\Lambda$ is a Euclidean lattice in dimension two or three, and $\ell_1\le\cdots\le\ell_d$ are the successive minima of the dual in the Euclidean unit ball, its covering radius satisfies
$$4R(\Lambda)^2\le\sum_{i=1}^d\ell_i^{-2}.$$
CHECKED. The argument applies in any dimension admitting an obtuse superbase $b_0,\ldots,b_d$ summing to zero with any $d$ a lattice basis and $b_i\cdot b_j\le0$ for $i\ne j$.

## Why it works

In dimension three, if $b_i\cdot b_j>0$, negate $b_i$, leave $b_j$ and add the old $b_i$ to the other two. This preserves the superbase and reduces total squared length by $2b_i\cdot b_j$. In dimension two use a minimum total squared length basis with signs making the dot product nonpositive, then add its negative sum.

For $v=\sum a_i b_i$ let $f_{ij}(v)=a_i-a_j$ and $p_{ij}=-b_i\cdot b_j$. The zero row sums of the Gram matrix give the identity frame $I=\sum_{i<j}p_{ij}f_{ij}f_{ij}^t$. Fix $a_0=0$ and round each coefficient up when its fractional part exceeds one common uniform number. Every difference rounds to one of its two adjacent integers without bias. Thus expected squared error is at most $\sum p_{ij}/4$.

CHECKED. Taking the trace on the span of forms of length at most $t$ bounds their combined $p_{ij}|f_{ij}|^2$ by that dimension, at most $\#\{i:\ell_i\le t\}$. Integrating against $2t^{-3}dt$ gives the result.

## Limits

Independent coordinate rounding loses the difference variance bound. The superbase reduction displayed here is dimension specific. A linear change to a ball must also transform the dual lattice.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED. No direct use for noncommuting links. Linearized torus variables would have growing rank, and this rounding also works in an abelian model.
- Lattice covering problem (2026-12-29) · Test the bound in a candidate metric before a full Voronoi analysis. Equality holds for orthogonal lattices. No general high-dimensional extension without the frame is asserted.
