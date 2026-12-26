---
name: Completing a simplex Gram matrix by the sign of its kernel
does: Select a unique missing inner product from the two determinant roots and certify its simplicity.
use_when: One normal pair is unmeasured and the normals admit a strictly positive dependence.
kind: rigidity
field: Distance geometry
status: proved
checked: CHECKED by scan author by differentiating the Schur complement and applying a positive area relation.
source: https://arxiv.org/pdf/2612.40483v1 Lemmas 20–22 and proof of Theorem 7, p. 14
found: 2026-12-26
---

## Statement

PROVED for the outward unit face normals of a nondegenerate labeled tetrahedron. Any five of their six pairwise inner products determine the sixth uniquely among positive semidefinite rank-three completions with a strictly positive null vector. It is a simple root. With consistently oriented signed dihedral data the tetrahedron is determined up to translation, rotation and positive scale.

## Why it works

CHECKED. Put the missing entry first in $r=xe_1+r_0$ in the first column below the diagonal. The complementary block $C$ is positive definite because any three normals are independent. Set $f(x)=1-r^TC^{-1}r$. At a root the kernel vector normalized at the first coordinate is $(1,-C^{-1}r)$. Its second component is $f'(x)/2$. Positive face areas give a positive dependence by closure. Therefore only the increasing root of the strictly concave quadratic works, and a double root cannot work.

PROVED. Factor the Gram matrix to recover normals up to orthogonal motion. For the matrix $N$ of normal rows and area vector $A>0$, $\mathrm{im}\,N=A^\perp$. Support numbers of any two realizations can be matched by a positive scaling equating $A$-pairings, then by translation. Signed sines exclude reflection.

## Limits

If feasibility is unknown, check the entire kernel vector. Cosines alone allow reflection. Near a zero component the derivative can be arbitrarily small. The stability and graph extension results were not independently checked.

## Tried on

- Yang–Mills (2026-12-26), ARGUED, untested as a check on a truncated Gram reconstruction. Test whether a strictly positive exact null relation and a corank-one block exist before filling a missing correlator. Generic positive definite moment matrices fail this requirement. No direct gap application seen.
