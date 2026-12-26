---
name: Support-function test for inverse Hessians
does: Control directional integrals of an inverse second form by the area and height of a convex cap.
use_when: A stationary convex graph has no available pointwise lower curvature bound.
kind: bound
field: Affine differential geometry
status: proved
checked: Codex differentiated the support function, checked both coefficients and derived the explicit frame bound by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-affine-Bernstein-theorem-in-dimensions-three-through-nine-September-24-2026/main.pdf §3, cap identity, and §5, inverse Hessian estimate on a cell
found: 2026-12-22
---

## Statement

**PROVED.** Take a smooth Euclidean-complete locally strictly convex graph of $u$ on an open convex domain in $\mathbb R^n$, bounding its epigraph. Assume
\[
 U^{ij}\partial_{ij}(\det D^2u)^{-(n+1)/(n+2)}=0,\qquad U=\operatorname{cof}D^2u .
\]
Let $X$ parametrize the graph or any invertible affine image $M$ of it. Write $dA=K^{1/(n+2)}dS$ for affine area in terms of Gauss curvature and Euclidean surface area. Pick any inward conormal $\nu$ with $H_{ij}=\nu(X_{ij})>0$ as a matrix, any interior point $o$ of the convex body and an ambient affine function $\ell$. Put $q=\ell(X)$ and $Z=\nu(o-X)$. For smooth $\psi$ with $\psi,\psi',\psi''$ evaluated at $q$ supported in a compact subset of $M$,
\[
 \int_M Z |dq|_{H^{-1}}^2\psi''(q)\,dA
 = n\int_M[(n+1)\psi(q)+(q-\ell(o))\psi'(q)]\,dA .
\]

**CHECKED.** Suppose the body contains $B_r(o)$, $r>0$, and $C=\{q\le b\}$ on $M$ is compact. For an interval $J$ compactly contained in $(-\infty,b)$ take a smooth $\rho\ge0$ supported compactly below $b$, with $\rho\ge1$ on $J$. Use $\psi(t)=\int_t^b(s-t)\rho(s)\,ds$. Then
\[
 \int_{\{q\in J\}}|\nu|\,|dq|_{H^{-1}}^2\,dA
 \le \frac{n A(C)}{r}\sup_C\big((n+1)|\psi(q)|+|q-\ell(o)|\,|\psi'(q)|\big).
\]
For several such tests, on a common chart region with all $q_j\in J_j$, if $\sum dq_j\,dq_j^\top\succeq cI$ with $c>0$ in those coordinates, sum their bounds and divide by $c$ to control the weighted trace of $H^{-1}$ there.

## Why it works

**CHECKED.** On the graph choose $\nu=(-Du,1)$, $H=D^2u$, $dA=(\det H)^{1/(n+2)}dx$. The divergence-free cofactor identity and two integrations by parts give $\int \operatorname{tr}(H^{-1}D^2\eta)dA=0$ for every compactly supported smooth $\eta$. Insert $\eta=Z\psi(q)$. With $o'$ the horizontal part of $o$, $DZ=H(x-o')$ and
\[
 \operatorname{tr}(H^{-1}D^2Z)=n+(x-o')\cdot D\log\det H,\qquad D^2q=\ell_z H .
\]
Integrating the log derivative against the area density subtracts $(n+2)[n\psi+(x-o')\cdot Dq\,\psi']$. This leaves $-n(n+1)\psi$ and $n(\ell(o)-q)\psi'$. An affine change with linear part $L$ multiplies area by $|\det L|^{n/(n+2)}$ and transports the conormal by $L^{-1}$. Its scaling cancels in $ZH^{-1}$. The supporting plane gives $Z\ge r|\nu|$. Positivity lets us discard the rest of the cap.

## Limits

**ARGUED.** Uniform estimates require bounded cap heights relative to $\ell(o)$, area and an interior ball. A cap extending to infinity requires a separate boundary estimate. Bounded averages of inverse curvature give no pointwise ellipticity.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), no direct use.** Test stationarity first. Convexity of a pressure in linear sources gives a covariance Hessian, but supplies no cofactor equation for its negative determinant power. Even a one-variable nonquadratic pressure generally fails that equation.
