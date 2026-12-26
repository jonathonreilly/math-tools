---
name: Square-root warping along a path of metrics
does: Fill a positive sectional curvature sphere by a positively curved disk with an even boundary collar.
use_when: The angular metric has to move along a path without losing the sign of radial curvature.
kind: construction
field: Riemannian geometry
status: proved
checked: Codex differentiated the shape operator and checked the mixed block and endpoint scaling.
source: https://arxiv.org/pdf/2612.41102v1 §3, Theorem 3.1, pp. 11–13
found: 2026-12-26
---

## Statement

PROVED. For $n\ge3$ let $h_s$, $0\le s\le1$, be a continuous path in the smooth topology of metrics of positive sectional curvature on $S^{n-1}$ from the unit round metric to $h$. There is a smooth positively curved metric on $D^n$ inducing $h$ under the given parametrization with collar $dt^2+\rho(t)^2h$ for inward distance $t$, $\rho(0)=1$ and $\rho$ smooth and even. Hence the boundary is totally geodesic.

## Why it works

PROVED. Freeze near both ends, smooth in $s$, and write $\kappa>0$ for a common curvature lower bound, at most one. On $1\le r\le e^L$ use $dr^2+f^2 h_{(\log r)/L}$ with $f=c\sqrt r$. CHECKED. For $A=h_s^{-1}\partial_s h_s$, the shape operator is $S=(I+A/L)/(2r)$. Thus
\[
-S'-S^2=\big[I-(2\partial_s A+A^2)/L^2\big]/(4r^2).
\]
The linear error cancels. For large $L$ this is at least $1/(8r^2)$. The tangential lower bound $\kappa/f^2-C_1/r^2$ exceeds or equals $\kappa/(2f^2)$ for small $c$. The mixed norm $C_2/(Lrf)$ is below their geometric mean once $L>4C_2/\sqrt\kappa$.

PROVED. Extend $v(f)=(f')^2=c^4/(4f^2)$ with negative derivative. Blend from $1-f^2$ on $[c/2,c]$ for a smooth round center. At the outside use an affine terminal segment $\lambda(F-f)$, $\lambda>0$, ending at zero. Then $f=F-\lambda t^2/4$. Scaling lengths by $1/F$ restores the boundary metric.

## Limits

The path is an input. The construction can require exponential radial extent and gives no prescribed uniform curvature lower bound. I did not check the converse cap theorem, the covering argument or the classification applications.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED, no direct use seen. A path of effective actions gives no such geometric curvature equation. Even the annular model has radial scale $e^{-2L}$ at its far end before normalization.
