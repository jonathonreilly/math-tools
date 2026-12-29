---
name: Increasing annular capacity at fixed area
does: Transports a radial trial charge to compare planar annuli for the inverse-distance kernel.
use_when: Changing the hole and outer radius together makes pointwise distances incomparable.
kind: comparison
field: Fractional potential theory
status: proved
checked: CHECKED here by a direct integral derivative instead of elliptic differentiation
source: https://mathpreprints.org/BVXGV.XDGGZ/v1.pdf §2.3, Theorem 2(c), pp. 9–11
found: 2026-12-26
---

## Statement

PROVED comparison. For \(0<b<a\) take the closed planar annulus \(b\le|x|\le a\). Define capacity as the reciprocal of the least energy of a probability charge for the kernel \(1/(\pi|x-y|)\). Replacing both squared radii by their values plus \(t>0\) preserves area and strictly increases capacity. The lower right derivative of capacity at \(t=0\) is strictly positive.

## Why it works

CHECKED. A finite-energy minimizer exists by compactness and lower semicontinuity. Rotation averaging cannot increase energy by positivity of the kernel (integrate positive Gaussian kernels with positive weights). For radii \(0<r<R\) the angular average at the transported radii equals
\[
 \frac{2}{\pi^2}\int_0^{\pi/2}(R^2-r^2\sin^2\theta+t\cos^2\theta)^{-1/2}\,d\theta .
\]
To see this, expand \(|1-qe^{i\theta}|^{-1}\) with \(q^2=(r^2+t)/(R^2+t)\). Angular averaging retains the squared coefficients \((\binom{2j}j/4^j)^2\), the same coefficients as the normalized elliptic integral. Differentiating the displayed integrand gives a strictly negative integral. The radial law has no atoms since one circle's self-energy diverges. Push this law forward by \(r\mapsto\sqrt{r^2+t}\) and apply Fatou to the nonnegative energy decrease divided by \(t\). Minimization only increases that decrease. Take reciprocals.

## Limits

This proves the capacity comparison. Converting it to rim release rates needs the shape derivative at a common load. A pull-off comparison at detachment must not be applied to arbitrary subcritical forces, in particular zero. I did not check the full contact model.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use. Wilson averaging has no radial positive kernel of this form.
