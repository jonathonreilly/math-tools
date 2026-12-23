---
name: Exact integration of opposite quaternion spokes
does: Eliminate two Wilson variables and locate the first closed term that still detects central pins.
use_when: A vanishing open Haar channel is being used to estimate invariant boundary dependence.
kind: algebraic
field: Lattice gauge theory
status: proved
checked: Codex derived the triangle response by hand and kernel-checked its finite index sum in Review.triangle
source: https://github.com/wirkung-research/ym4d-all13/blob/326c0bf008ac64d67ca8c31b33cd79485013601d/paper/Wirkung_4D_Yang_Mills_Existence_And_Mass_Gap_All13_2026.tex §4, TeX lines 573–647 and 678–699
found: 2026-12-22
---

## Statement

PROVED local reduction. Use probability Haar on unit quaternions. For two spokes with no joint face and fixed remaining variables, integrating $\exp(\beta(x\cdot J+y\cdot K))$ gives $b(\beta|J|)b(\beta|K|)$, $b(t)=2I_1(t)/t,\ b(0)=1$, with $I_1$ modified Bessel.

CHECKED extension. On the eight vertices of $K_{2,2,2,2}$ take i.i.d. Haar $U_i$, central boundary transports $s_{ij}=\pm1$ on its 24 edges, $X_{ij}=U_i\cdot U_j$ and $Z_s=E\exp(\beta\sum_{ij}s_{ij}X_{ij})$. As $\beta\to0$,
$$
\log Z_s=3\beta^2+\frac{\beta^3}{16}\sum_{\triangle ijk}s_{ij}s_{jk}s_{ki}+O(\beta^4).
$$
The sum is over unordered triangles. Flipping one pin from the all-plus choice changes this logarithm by $-\beta^3/2+O(\beta^4)$.

## Why it works

Rotate each field to one axis. The coordinate density $2\sqrt{1-u^2}/\pi$ gives the Bessel factors. Each nonopposite pair has its own corner, so the central pins can be set separately. Sign reversal at any spoke annihilates odd incidence. At order two only doubled edges survive with expectation $1/4$. At order three only triangles survive, in six orders canceling the factorial. Contracting components at each spoke by $E[(U_i)_a(U_i)_b]=\delta_{ab}/4$ leaves one common index, giving $4/4^3=1/16$. There are four triangles through an edge. Analyticity follows from boundedness.

## Limits

The expansion tests the pinned normalizer. It is neither a lower bound on a particular slab norm nor a result on periodic large boxes. The triangle calculation is an addition to the library entry. The paper bounds a Bessel ratio but does not derive the asserted full contraction from it. No verification of the global RG argument is claimed.

## Tried on

- Yang–Mills mass gap (2026-12-22) · ARGUED. Worked as a falsifier of dropping all subquartic pin dependence. The closed product survives the gauge average. Next test the proposed quotient operator on a normalized triangle observable, retaining its denominator. If it is a null direction in that geometry, this example gives no obstruction to its norm.
