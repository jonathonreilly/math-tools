---
name: Odd-intersection inequality for real minors
does: Control the sum of squared minors of different orders by a parity test on their row and column sets.
use_when: Many determinant observables come from one orthogonal transformation.
kind: bound
field: Matrix analysis and Clifford algebras
status: proved
checked: Codex checked anticommutation, the determinant sign and the five-dimensional unitary exception
source: https://hexagonmath.org/2612.05896v1 §2, odd-intersection lemma and order-five curve
found: 2026-12-22
---

## Statement

PROVED. For $O\in O(n)$ let $|I_s|=|J_s|=k_s$ with possibly different orders. If $|I_s\cap I_t|+|J_s\cap J_t|$ is odd for every distinct pair, then
\[
 \sum_s\det(O[I_s,J_s])^2\le1.
\]

## Why it works

CHECKED. In the real Clifford algebra with $e_i^2=1$ use the increasing words as an orthonormal basis. Left and right multiplication by a unit vector are isometries. Lift a reflection factorization of $O$ to a unit product $q$ of normals, so conjugation acts on vectors by $(\det O)O$. The maps $B_s x=e_{I_s}x e_{J_s}^{-1}$ are orthogonal involutions, since both word squares have the same sign. Commuting two maps gives the parity of $2k_sk_t-|I_s\cap I_t|-|J_s\cap J_t|$. Hence $B_sB_t$ is skew, and $B_s q$ are orthonormal. The scalar product with $q$ reads $(\det O)^{k_s}\det O[I_s,J_s]$ by the exterior product of orthogonal columns. Apply Bessel.

## Limits

PROVED counterexample. On indices modulo five let $D_{ij}$ be the quadratic character of $i-j$ extended by zero, $J$ all ones. For $U=(3J-5I+i\sqrt{15}D)/10$ take rows $k\pm1$, columns $k\pm2$ for each $k$. CHECKED. $D^2=5I-J,DJ=0$ gives unitarity. Each minor has magnitude $12\sqrt{15}/100$, so the sum of squares is $27/25$. This separates the real hull but does not refute the Marcus–de Oliveira conjecture. I did not check the paper's larger finite certificates.

## Tried on

- Yang–Mills (2026-12-22). ARGUED · Open. Apply to a common real adjoint holonomy or direct sum of such rotations before taking expectations. Test the incidence parity and whether the required wedge observables survive centre averaging. An adjoint-only bound cannot read a central sign. Using unrelated matrices for different minors invalidates the argument.
