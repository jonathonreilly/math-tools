---
name: Finite interpolation on a null cone
does: Separates products of up to four polarization factors by finitely many arbitrarily small null translations.
use_when: Only lightlike transformations can be applied and the unknowns are distributions in the insertion positions.
kind: algebraic
field: Conformal field theory
status: proved
checked: CHECKED by Codex for divisibility, column rescaling and inverse stability. No claim of uniform conditioning as the sampling radius vanishes.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Scale-and-conformal-symmetry-in-four-dimensional-operational-quantum-field-theory-September-26-2026/main.pdf §7, finite null interpolation
found: 2026-12-28
---

## Statement

PROVED. In four-dimensional Minkowski space choose \(q\le4\) independent real polarizations \(e_j\) extendible to a basis in which the null equation in coordinates \(z_j=b\cdot e_j\) has nonzero squared coefficients. This holds generically. For fixed \(o\) and positions \(x_j\) in fixed compact patches, there exist \(2^q\) arbitrarily small nonzero future null samples \(b_a\) such that the matrix with rows \(a\) and columns \(I\subset\{1,\ldots,q\}\),
\[
 M_{aI}(x)=\prod_{j\in I}\frac{4 b_a\cdot e_j}{1+2b_a\cdot(x_j-o)},
\]
is uniformly invertible on the patches. The inverse is analytic on a complex neighborhood of the real compact sets.

## Why it works

A linear combination of square-free monomials vanishing on a relatively open portion of the cone is divisible by its irreducible quadratic equation. This follows by continuation in a nonsingular chart and polynomial division. Such a multiple has degree at least two in any variable with a nonzero squared coefficient, impossible for a nonzero multi-affine polynomial. Hence evaluation rows on the cone span the dual, so a square invertible sample exists.

CHECKED. Scale the sample vectors by \(\epsilon\) and divide column \(I\) by \((4\epsilon)^{|I|}\). The result converges uniformly on compact sets to the monomial evaluation matrix. Fix one positive scale before multiplying any distributions by the inverse entries. For nongeneric requested polarizations, use finitely many generic decomposable tensors spanning the tensor space by multilinearity.

## Limits

The inverse cost can grow like \(\epsilon^{-q}\). A fixed energy shell adds a constraint that need not preserve independence. The paper recovers only short products here.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, untested. For a continuum Ward identity with the displayed dependence, recover mixed components on separated patches. Check that running logarithms or contact terms do not introduce extra columns. No direct lattice trace application.
