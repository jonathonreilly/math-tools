---
name: Replica continuant for complex Gaussian covariances
does: Compute integer Gaussian replica integrals directly from a complex covariance without symplectic diagonalization.
use_when: The phase-space covariance is symmetric with positive real part but the operator need not be self-adjoint.
kind: algebraic
field: Bosonic Gaussian systems
status: proved
checked: Reader derived the block recurrence and the square-root sign by continuation from the isotropic covariance
source: https://arxiv.org/pdf/2612.40867 §III equations (63)–(70), PDF pp. 7–8
found: 2026-12-26
---

## Statement

PROVED formula, CHECKED under explicit convergence hypotheses. Take $C=C^T\in\mathbb C^{2d\times2d}$ with positive definite real part, $J=\left(\begin{smallmatrix}0&I\\-I&0\end{smallmatrix}\right)$ and $n\ge2$ integral. For real $2d$-vectors eliminate $\eta_n=-\sum_{r<n}\eta_r$. Then
$$(2\pi)^{-d(n-1)}\int\exp\!\left[-\tfrac12\sum_r\eta_r^TC\eta_r-\tfrac i2\sum_{r<s}\eta_r^TJ\eta_s\right]\prod_{r<n}d\eta_r
=\prod_{\Re\nu>0}[(\nu+\tfrac12)^n-(\nu-\tfrac12)^n]^{-1},$$
where $\nu$ runs over the eigenvalues of $iJC$ with multiplicity. This is the replica integral for a Gaussian Weyl characteristic function with the displayed phase convention.

## Why it works

CHECKED. Cumulative coordinates $\theta_j=\sum_{r\le j}\eta_r$ have unit Jacobian and endpoints zero. They give block diagonal $2C$ and neighbors $-C\pm iJ/2$ in the tridiagonal precision. Left multiply each row block by $iJ$. All blocks are polynomials in $S=iJC$. Triangularize $S$ over $\mathbb C$ and group coordinates by triangular index. For each eigenvalue $z$ the scalar determinant obeys $D_k=2zD_{k-1}-(z^2-1/4)D_{k-2}$, $D_0=1,D_1=2z$, giving $D_{n-1}=(z+1/2)^n-(z-1/2)^n$.

$S$ is similar to $-S^T$, and $Cv=\nu iJv$ excludes imaginary $\nu$ by taking real parts of the quadratic form. Opposite pairs supply the sign $(-1)^{d(n-1)}$ cancelling the row factors. The positive-half product is continuous and nonzero on the convex domain because $|(\nu-1/2)/(\nu+1/2)|<1$. At $C=I/2$ the integral is one (or continue the imaginary phase from zero with positive real scalar recurrences). This chooses the square root without assuming diagonalizability.

## Limits

Positive real part is a substantive restriction on unequal-time data. I did not check that all simulated covariances meet it, nor the passage to singular limits or entropy branches. This computes integer moments.

## Tried on

- Yang–Mills (2026-12-26), ARGUED. Non-Gaussian cumulants break the precision recurrence. A nonzero connected fourth moment already kills a literal Gaussian substitution. No direct use.
