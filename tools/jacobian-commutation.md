---
name: Commutation forced by two Jacobian coefficients
does: Force simultaneous diagonalization of a symmetric linear pencil from compatibility of its nonlinear image.
use_when: A limiting matrix field is linear before applying a scalar spectral function and curl-free afterwards.
kind: rigidity
field: Convex geometry
status: proved
checked: CHECKED by Codex by extracting both coefficients and testing the missing quadratic term
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-sharp-entropy-bound-and-the-simplex-inequality-for-isotropic-constants-October-5-2026/isotropic-simplex.pdf §6, rigidity of a linear matrix field
found: 2026-12-22
---

## Statement

**PROVED** Let $X_r$ be real symmetric $m\times m$ matrices, $A(x)=\sum_{r=1}^m x_rX_r$ and $\sum X_r^2=I$. Set $t(a)=-\log\Phi(-a)$ for standard normal CDF $\Phi$ and $q=t'$. If $F\in W_{\rm loc}^{1,2}(\mathbb R^m;\mathbb R^m)$ has $DF=q(A)$ almost everywhere, an orthogonal $U$ and signs $\sigma_i$ give
$$
 U^TF(Uy)=w+(\sigma_i t(\sigma_i y_i))_i
$$
almost everywhere for some constant vector $w$. **CHECKED** Commutation alone needs just a neighborhood of zero, no square normalization and any real analytic $q$ near zero with $q'(0)q''(0)\ne0$.

## Why it works

**CHECKED** Curl freedom gives $(\partial_r q(A))e_s=(\partial_s q(A))e_r$. The constant term gives $X_re_s=X_se_r$, hence $A(x)e_s=X_s x$. In degree one the two terms beginning with $A$ cancel in $(X_r A+A X_r)e_s=(X_s A+A X_s)e_r$. This leaves $[X_r,X_s]x=0$. Diagonalize and rotate the argument in the same basis. In that basis $X_ie_j=X_je_i$ lies on two distinct coordinate lines for $i\ne j$, hence vanishes. The square sum fixes the remaining diagonal entries up to sign. Integrate the diagonal Jacobian.

## Limits

**CHECKED** With $q(a)=a$, the Hessian of $x^2y/2$ gives noncommuting coefficient matrices (the exchange matrix and $\operatorname{diag}(1,0)$). This tests the unnormalized commutation clause. Small integrated curl without jet control does not justify the same conclusion. I did not verify the entropy approximation leading to the limiting pencil.

## Tried on

- **ARGUED** Yang–Mills (2026-12-22), useful as a veto on a transport ansatz only. Compute two coefficient commutators for a proposed local gradient transport. A nonzero one kills the exact analytic pencil model. Commuting examples include abelian ones and supply no gap.
