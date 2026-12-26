---
name: Positive singular loci from the Hessian kernel
does: Reject nonphysical singularities by homogeneous degrees or certify an affine component by polynomial identities.
use_when: A critical limit can lie outside the integration orthant even when its component meets that orthant.
kind: algebraic
field: Real algebraic geometry of parametric integrals
status: proved
checked: CHECKED by hand here, the Euler elimination and the tangent dimension argument for an affine component.
source: https://arxiv.org/pdf/2612.39906 §§4.1–4.2, equations (4.2)–(4.10)
found: 2026-12-26
---

## Statement

**PROVED.** For a real polynomial \(G\) let \(S=\{G=0,\nabla G=0\}\). If \(G=U+F\) with homogeneous degrees \(L,L+1\) and \(U\) nonzero with nonnegative coefficients, then \(S\) misses the strictly positive orthant.

Otherwise take a real point \(p\in S\), set \(K=\ker D^2G(p)\) and substitute \(p+Nt\), with columns of \(N\) a basis of \(K\), in \(G\) and every first derivative. If all are identically zero, the component through \(p\) (using the complex algebraic locus and a real basis) is the plane \(p+K\) after complexification. Its real positive part is nonempty exactly when \(p+Nt>0\) is feasible over the reals.

## Why it works

**CHECKED.** Subtract \((L+1)G\) from \(x\cdot\nabla G\) to get \(-U\). For the second test, select independent gradient equations whose Jacobian has rank \(\operatorname{codim} K\). They define a smooth germ containing the plane, of the same dimension as the plane. The germs coincide. Thus the full singular locus has that single germ, and its irreducible component is the plane. This supplies the local dimension justification for the identity test.

## Limits

**ARGUED.** Failed substitution is inconclusive, for instance \(G=x^4\) at zero. Boundary faces, other components and whether a contour is pinched require separate analysis. No check of the paper's numerical branch tracking.

## Tried on

- **Yang–Mills (2026-12-26), ARGUED, no direct use seen.** Commuting holonomies form a curved constraint set. At the identity the linearized commutation constraints vanish, while generic pairs fail at quadratic order.
