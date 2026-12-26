---
name: Contact derivative by pinning the exceptional site
does: Retain a factor of the source increment in a boundary-density estimate and convert the response to a resolvent.
use_when: A mean estimate has a small absolute error that cannot be differentiated.
kind: decay-and-gaps
field: Gaussian fields and obstacles
status: proved
checked: CHECKED by Codex for the finite-box derivative, coupling comparison and half-space reflection formula
source: https://hexagonmath.org/2612.08341v1 · §4 contact identity and lattice covariance, §5 reflected kernel
found: 2026-12-26
---

## Statement

PROVED. In a finite connected Dirichlet box with simple random walk precision $K=I-P$, $G=K^{-1}$, use density proportional to $\exp(-\phi^TK\phi/2+b^T\phi)$ with lower walls on any subset. Move $b$ along $\Delta b\ge0$. At a constrained x with floor $-h$, let D be the one-sided marginal density at the floor, M the mean and $\bar M$ the mean pinned there (conditional density). Then
$$-D'=D\sum_y\Delta b_y(M_y-\bar M_y),\qquad
0\le-D'\le D(G\Delta b)_x(M_x+h)/G_{xx}.$$
For wall densities λ the exact mean equation is $KM=b+\lambda$ with zeros off the walls.

## Why it works

CHECKED. Log-differentiate the pinned numerator and unpinned denominator. Couple truncated scalar Gaussian updates by equal quantiles. Raising the Gaussian mean by s raises the quantile between 0 and s by stochastic ordering and translating the floor. For a pin increment s, the harmonic extension $sG_{yx}/G_{xx}$ is preserved as an upper bound under these updates. Average over the original pin. A wall-response approximation $\Delta\lambda=-V\Delta M+r$ now gives $(K+V)\Delta M=\Delta b+r$ with the source factor still in the error.

CHECKED. For a half-space potential $2a^2/(1+az)^2$ on $z>0$, $a,p>0$, direct differentiation of $e^{-pz}(1+a/[p(1+az)])$ gives inward logarithmic decay $p+a^2/(p+a)$ at zero. Matching to the free side yields reflected amplitude $-a^2/(2p^2+2ap+a^2)$.

## Limits

The local derivative controls a weighted change. A diagonal effective potential still requires estimating the pinned difference. I did not verify the uniform rare-exterior errors in §§3–4 or the continuum form convergence.

## Tried on

- Yang–Mills (2026-12-26) · CHECKED the conditional variance formula in the [two-step pressure test](../work/2026-12-26/b01/pressure.md). ARGUED. Differentiate the normalized density of the next observed block under the two slab boundary choices before estimating rare exteriors. Kill a bound that loses the source increment or pays an unsuppressed cost per microscopic plaquette. SU(2) lacks the scalar monotone coupling used here. The variance budget remains open.
