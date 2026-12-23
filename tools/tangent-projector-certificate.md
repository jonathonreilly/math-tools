---
name: Centered tangent projector certificate
does: Convert an upper Hessian bound into a dual bound for a correlation matrix SDP and certify exactness at low cost rank.
use_when: The variables are unit vectors and the cost is positive semidefinite.
kind: bound
field: Nonconvex optimization
status: proved
checked: Codex checked the Gram decomposition and both rank cases by hand
source: https://arxiv.org/abs/2612.34824 §§2–3, Theorems 2.1 and 3.1, pp. 3–5
found: 2026-12-22
---

## Statement

PROVED. Let real \(Q\succeq0\) be \(n\times n\), \(Y\) have \(n\) unit rows \(y_i^T\) of width \(k\ge2\), \(F=\operatorname{tr}(Y^TQY)\). Use the product sphere Frobenius metric. If the Riemannian Hessian of \(F\) at \(Y\) is bounded above by \(\tau I\), \(\tau\ge0\), set \(D_{ii}=y_i^T(QY)_i\), \(D\) diagonal and \(c=(k-1)/k\). Then
\[
 D+\tau I/2\succeq cQ,\qquad F\ge c\max_{X\succeq0,\,X_{ii}=1}\operatorname{tr}(QX)-n\tau/2.
\]
At a stationary point with \(\tau=0\) and \(\operatorname{rank}Q\le k\), \(YY^T\) solves the SDP exactly.

## Why it works

CHECKED. Great-circle acceleration gives the tangent Hessian \(2\langle V,(Q-D)V\rangle\). Test with rows \(x_i P_i e_p,\ P_i=I-y_i y_i^T\), sum over \(p\), divide by \(k-1\). The multiplier of \(Q_{ij}\) is \(\operatorname{tr}(P_iP_j)/(k-1)=c+\langle P_i-cI,P_j-cI\rangle/(k-1)\). Drop the PSD Schur product with this last Gram matrix and pair with \(X\).

For exactness delete zero cost rows. Single-row tests give \(D_{ii}\ge Q_{ii}>0\). A missing column direction \(z\) of \(Y\) lets one test \(xz^T\), yielding \(D\succeq Q\). Otherwise stationarity forces \(D^{-1/2}QD^{-1/2}\) to be identity on the \(k\)-dimensional range of \(D^{1/2}Y\), exhausting its rank. Again \(D\succeq Q\), with equality of primal and dual values.

## Limits

Centering costs by diagonal shifts can change rank and ratios. The additive loss is extensive. I did not verify the examples establishing sharpness at rank \(k+1\).

## Tried on

- ARGUED — Yang–Mills (2026-12-22), no direct use. Although an SU(2) link lies on a sphere, a Wilson plaquette is multilinear and lacks the fixed PSD quadratic cost. Even a local reduction must pay the size-dependent Hessian error.
