---
name: Recognizing projection corners by derived centralizers
does: Recover a projection lattice from a projective connected unitary group with no specified topology.
use_when: Central scalar ambiguity obscures which unitaries are supported on one corner.
kind: algebraic
field: Operator algebras
status: proved
checked: CHECKED by Codex for scalar rotation, center size and the orthogonality test
source: https://hexagonmath.org/2612.08340v1 · §§2–4, projective group recognition and projection geometry
found: 2026-12-26
---

## Statement

PROVED. Let A be a unital purely infinite simple complex $C^*$-algebra, $G=U_0(A)/\mathbb T$ where $U_0$ is the norm identity component. For every element g of order three put $D=[C_G(g),C_G(g)]$. Keep those with exactly two elements of $Z(D)$ killed by squaring. Pull back to D the two minimal nontrivial normal subgroups of $D/Z(D)$. Over all g these give exactly
$$H_p=\{[u+1-p]:u\in U_0(pAp)\},\qquad 0<p<1\ \text{a projection}.$$
These recover p without duplicates. Pairing at g gives complementation. Elementwise commutation is orthogonality. Add 0 and 1, then use $p\le q\iff p\perp(1-q)$.

## Why it works

CITED. Connected corner unitary groups are perfect with nonabelian simple scalar quotients, and component groups are abelian. CHECKED. Rescale a lift to cube 1. A centralizing lift can rotate the spectral blocks only by a cube root, a character killed by derivation. All connected corner groups lie in D by perfection. Its center is block scalars modulo one scalar, with $2^{r-1}$ elements killed by two for r occupied roots. For r=2 no nontrivial rotation preserves the support. Thus D is exactly the product of connected blocks modulo scalars. Removing a complementary scalar gives the asserted pullbacks.

Projective commutation with a one-parameter group translates its self-adjoint generator by a scalar. Compact spectrum forbids nonzero translation. Commuting corners with nonzero intersection projection pq would make its noncommutative corner abelian.

## Limits

Each proper nonzero corner has nonzero complement, needed for the lift to be injective. I did not verify the cited automatic continuity or classification results. Separability is used for later conclusions.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use. Recovering an abstract projection order supplies neither a chosen Hamiltonian nor estimates of its low-energy spectral projections.
