---
name: Lifting simple polar intersections to two kernel lines
does: Lower-bound border determinant size by counting selected simple zeros even if excess components occur.
use_when: A polynomial has many simple simultaneous zeros with ambient directional derivatives after an affine restriction.
kind: bound
field: Algebraic complexity
status: proved
checked: CHECKED by Codex by Schur elimination, equation counts and the multidegree estimate. Generic smoothness used as an input.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-cubic-lower-bound-for-border-determinantal-complexity-of-the-permanent-September-24-2026/A-cubic-lower-bound-for-border-determinantal-complexity-of-the-permanent-September-24-2026.pdf §8, ambient polars and smooth hypersurfaces.
found: 2026-12-26
---

## Statement

PROVED · Let \(P\) in \(N\ge1\) complex variables be a coefficientwise limit of affine \(n\times n\) determinants, \(n\ge1\). For \(h\ge0\), an affine \(\Psi:\mathbb C^{h+1}\to\mathbb C^N\) and constant ambient directions \(w_1,\ldots,w_h\), suppose \(P\circ\Psi,(\partial_{w_i}P)\circ\Psi\) have \(\mu\ge1\) distinct common zeros with invertible joint Jacobian. Then
\[
 \mu\le[H^{h+1}U^{n-1}V^{n-1}]
 (H+U)^n(H+V)^{n-1}(U+V)^h
 \le2^h\binom{2n-1}{h+1},\qquad
 n\ge\frac{h+1}{4e}\mu^{1/(h+1)}.
\]
For a homogeneous form of degree \(r\ge2\) in \(d\ge2\) variables defining a smooth projective hypersurface, take \(h=d-2,\ \mu=r(r-1)^{d-2}\) to get \(n\ge(d-1)(r-1)/(4e)\).

## Why it works

PROVED · Simple zeros persist together for **one** nearby determinant \(Q=\det A\). Each has corank one since \(dQ\ne0\). Choose a common first coordinate nonzero on every selected right kernel \(p\). On the product of projective spaces of dimensions \(h+1,n-1,n-1\), homogenize \(A\circ\Psi\), impose \(Ap=0\), all but the first component of \(b^\top A=0\), and \(b^\top(\partial_{w_i}A)p=0\).

CHECKED · The missing equation follows from \(b^\top Ap=0\) on \(p_1\ne0\). Pivot locally on a complementary invertible minor \(E\). Solving for both normalized kernels leaves the Schur complement \(S\) and its ambient derivatives. Indeed for \(S=a-\beta E^{-1}\gamma\), \(dS=(1,-\beta E^{-1})(dA)(1,-E^{-1}\gamma)^\top\) with the right factor interpreted as a block column. The system for \(Q=\pm\det(E)S\) differs by a triangular transformation invertible at the zero. Thus the lifts remain simple.

The \(2n+h-1\) bilinear equations match the product dimension. Replace each by a product of two general linear forms in its indicated factors. A simple zero chooses one vanishing factor per equation subject to dimension counts, giving the coefficient. Interpolation has finitely many exceptional parameters by properness and the nonsingular comparison fiber. The chosen simple zeros persist off that exceptional set. Set \(U=V=1\) for the upper bound. Smooth hypersurfaces supply simple points by the base-point-free polar incidence, generic smoothness and Bézout in one common chart.

## Limits

Ambient differentiation must precede slicing. No multiplicity count for arbitrary singular zeros. Coefficient convergence controls the equations even when individual matrix entries diverge.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no direct use. A determinant representation lower bound gives neither the size nor the sign of a pressure difference.
- Testing the reach of this permanent lower-bound method (2026-12-26) · ARGUED, limited. A direct smooth restriction of an order-\(k\) permanent uses at most \(k^2\) effective variables and degree \(k\). The displayed smooth-form estimate alone cannot pass cubic scale.
