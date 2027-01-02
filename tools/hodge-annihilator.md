---
name: Recovering infinitesimal Hodge equations from the incidence tangent space
does: Use two multiplication ranks to certify a smooth Hodge germ and count generic extra classes.
use_when: A moving cycle is known but its period functional is expensive to evaluate.
kind: rigidity
field: Algebraic geometry
status: proved
checked: Codex checked the kernel argument and dimensions by hand, without replaying the finite field catalogue.
source: https://arxiv.org/pdf/2612.36481v1 §§5.1–5.3 pp. 8–9, Proposition 6 and Lemma 7
found: 2026-12-28
---

## Statement

PROVED in the following setting. Write \(P_{a,b}\) for bihomogeneous forms on \(\mathbb P^2\times\mathbb P^3\) over \(\mathbb C\). In the smooth \((2,2)\) hypersurface family take a smooth irreducible incidence of hypersurfaces \(F\) with moving surface \(S\), with nonzero projection of \([S]\) perpendicular to the three ambient middle classes. Assume the image has codimension three, and the lifted first variations \(V\subset P_{2,2}\), including the scaling direction, have dimension 57 at the pair. Assume
\[
\dim\sum_{i=0}^2 x_i V=99,\qquad
\operatorname{rank}(G\mapsto(\lambda(x_iG))_{i=0}^2)=3,
\]
where \(x_i\) are plane coordinates and \(\lambda\) spans the annihilator of that sum in \(P_{3,2}^*\). Then the local Hodge locus of the surface is smooth of codimension three there, and very generally in the image the rational Hodge space in degree four has dimension four. In the paper the incidence consists of rational sections obtained from plane systems, with positive marked discriminant.

## Why it works

CITED Jacobian-ring variation identifies \(H^{3,1}\) with the plane linears and primitive \((2,2)\) with the corresponding quotient of \(P_{3,2}\). Differentiation is multiplication. CHECKED the ambient dimensions are \(6\cdot10=60\) and \(10\cdot10=100\). Every persistent primitive class therefore gives a functional killing the 171 products. The line left by the first rank contains the known nonzero functional, and the second rank makes its three equations independent with kernel exactly \(V\). Off the countable union of proper Hodge loci (CITED algebraicity), every additional rational class persists locally, hence lies on this same primitive line by nondegeneracy.

## Limits

Rank in finite characteristic alone only gives a lower bound after lifting. Lift the nested kernels using minors and upper bounds at each stage. The moving class supplies the last upper bound of 99. Integral saturation is a separate question.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED no use seen. Codimension of infinitesimal constraints gives no lower bound on a nonzero singular value uniform in the cutoff.
