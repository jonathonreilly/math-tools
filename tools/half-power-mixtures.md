---
name: Half-power subordination for two Gaussian scales
does: Turn a reciprocal power that fails the usual Bernstein test into a positive Laplace kernel through exponent two.
use_when: A reciprocal linear factor accompanies a fractional resolvent in a heat-flow formula.
kind: comparison
field: Heat flow and information theory
status: proved
checked: CHECKED by Codex by Laplace integration and the isotropic radial change of variables
source: https://hexagonmath.org/2612.08297v1 §3, common centre, dimensions one to four and dimension five and above
found: 2026-12-26
---

## Statement

PROVED. For \(a,p>0,\ 0<\alpha\le2\), \(1/[y(a+p y^\alpha)]\) is completely monotone for \(y>0\), i.e. all derivatives of order \(j\) have sign \((-1)^j\) allowing zero. Consequently for \(X\) drawn from \(qN(0,v_1 I_d)+pN(0,v_2 I_d)\), \(0\le v_1<v_2,\ p+q=1,\ pq>0\), the Fisher information \(J(t)=\int|\nabla\log p_t|^2p_t\) of \(X+\sqrt t Z\) with independent standard normal \(Z\) has this property for \(d\le4\).

## Why it works

Rescale to \(a=p=1\). CHECKED by subtracting the elementary Laplace transforms of one and cosine,
\[
 \frac1{y(1+y^\alpha)}
 =\int_0^\infty(1-\cos u)y^{\alpha/2-1}e^{-u y^{\alpha/2}}du .
\]
The power outside is completely monotone. The exponent uses a Bernstein function since \(\alpha/2\le1\). CITED closure under composition with Bernstein functions and positive averaging.

Normalize variances to zero and one by scaling and translating heat time. Set \(\alpha=d/2,\ y=t/(t+1)\). Subtract the posterior variance of the component score from the average score square. For component densities including weights \(A_1,A_2\), use \(A_1A_2/(A_1+A_2)=A_1-A_1^2/(A_1+A_2)\). With \(z=|x|^2/(2t(t+1))\) this gives
\[
 J(t)=\frac d{t+1}+\frac{dq}{(t+1)^2}
 +\frac{2q^2}{\Gamma(\alpha)}\int_0^\infty
 z^\alpha e^{-z(t+2)}\frac{(t+1)^{\alpha-2}}{y(qe^{-z}+p y^\alpha)}\,dz .
\]
Now \(y\) is Bernstein and all remaining time factors have the desired sign.

## Limits

CHECKED. Radial volume contributes \([2t(t+1)]^\alpha\) and the squared score difference contributes \(2z/[t(t+1)]\). In \(d\ge5\) the paper exhibits failure if \(p/q>(\cos(2\pi/d))^{-d/2}\). The denominator reaches zero at the integration endpoint along a complex arc in the right half-plane. This threshold is sufficient for failure. I did not check the general displaced-mixture interval certificate.

## Tried on

- Yang–Mills (2026-12-26) — Complete monotonicity allows spectral support all the way to zero. No gap conclusion, and the dimension here counts Gaussian coordinates.
- Alternating entropy derivatives — Try splitting a posterior variance before analytic continuation to see whether the extra reciprocal factor survives.
