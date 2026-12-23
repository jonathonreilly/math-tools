---
name: Identifying symmetry orbits from scalar invariants
does: Force an unmarked local isometry to preserve the Killing distribution and its degeneracy locus.
use_when: Candidate geometries have two ignorable coordinates but an isometry need not respect the given marking.
kind: rigidity
field: Lorentzian geometry
status: proved
checked: Codex checked a local version via the Killing equation and Gram determinant
source: https://hexagonmath.org/2612.05933v1 §6, Propositions 6.2–6.5, pp. 14–17
found: 2026-12-22
---

## Statement

PROVED mechanism, CHECKED local formulation. In smooth four-dimensional pseudo-Riemannian charts $(u^1,u^2,x^1,x^2)$ and $(v^1,v^2,y^1,y^2)$, suppose the metrics are independent of $u,v$ respectively. Let a smooth local isometry $\psi$ on a connected open patch preserve a pair of smooth scalar invariants $I=I'\circ\psi$. Assume they depend only on $x,y$ respectively, $\det D_x I\ne0$ throughout the patch, and the source Gram matrix $B$ of the $u$-directions is nonsingular on a dense subset. Then $D_u y=0$, $D_u v=A$ is a constant invertible matrix, and $\det B=(\det A)^2\det(B'\circ\psi)$. In particular the Gram zero sets correspond.

## Why it works

CHECKED. The transverse chain rule makes $D_y I'$ invertible. The other two columns then force $D_u y=0$. Block triangularity gives invertible $A$. Push each translation field to $X=\sum f^i\partial_{v^i}$, a Killing field. On a nondegenerate fiber the fiber part of the Killing equation is that of a constant metric. Differentiate and permute to get zero second fiber derivatives. To force the **first** derivatives to vanish one also needs to use that the two fields together arise from a fiberwise isometry. Differentiate $A^\top B'A=B$ in each $u$ direction. Pairing second derivatives with the two first derivatives gives a tensor symmetric in its first two slots and skew in its last two, hence zero. Thus each $f^i$ is independent of $v$. The mixed Killing equation now gives $B'\partial_y f=0$. Extend constancy by continuity.

## Limits

The paper uses two curvature traces off the equator and the factor $r^2(1-y^2)$ in the determinant. Further horizon jets fix the constant matrix, and the first unequal multipole gives a nonzero obstruction polynomial. This local argument alone does not identify those jets. I did not verify the Einstein equations or replay the reported formalization.

## Tried on

- Yang–Mills mass gap (2026-12-22) · ARGUED. No direct use seen. The gauge action has large stabilizers and two scalar invariants cannot parametrize the full transverse space.
