---
name: Count rest masses from three integrated correlations
does: Obtain a lower bound on the dimension of a rest-mass window without evaluating a vector on a null momentum fibre.
use_when: Translated trial correlations are integrable and define a strict matrix inequality at zero momentum.
kind: counting
field: Relativistic spectral theory
status: proved
checked: CHECKED simultaneous choice of momentum, uniform spectral error and injection (assistant)
source: https://mathpreprints.org/XMKRR.NCGDH/v2.pdf §4.3, (4.6) and Lemmas 4.4–4.5, pp. 15–16, application in §4.4
found: 2026-12-26
---

## Statement

PROVED. Work on the excited space $L^2(\mathbb R^d,dp;\mathfrak h)$ with $U(a)=e^{ip\cdot a}$ and $H(p)=\sqrt{M^2+|p|^2}$ for a nonnegative self-adjoint $M$ on $\mathfrak h$ with zero kernel. Take a linear family $f\mapsto v_f$ on an $n$-dimensional space $V$. Assume all matrix coefficients $\langle v_f,U(a)e^{-jH}v_g\rangle$ are integrable in $a$ for $j=0,1,2$. Write $G_j$ for their integrals. For $E,\epsilon>0$ let $z=e^{-E}$. Each test below must hold for all $f\ne0$ on the diagonal.

* If $G_1>zG_0$, then $\dim 1_{(0,E)}(M)\mathfrak h\ge n$.
* If $G_2-2zG_1+z^2G_0<\epsilon^2G_0$, then $\dim 1_{\{|e^{-M}-z|\le2\epsilon\}}\mathfrak h\ge n$.

## Why it works

CHECKED. Fourier transformation gives continuous matrices agreeing almost everywhere with $(2\pi)^d$ times the fibre Gram matrices at the three times. Intersect the full-measure sets for a single finite basis. Strict definiteness persists in a neighborhood of zero. Choose a common regular momentum there with $|p|\le\epsilon$. A trial vector orthogonal to the first target subspace has $\langle v,e^{-H(p)}v\rangle\le z\|v\|^2$. For the second, the quadratic form on the left is a squared residual. Since $\|e^{-H(p)}-e^{-M}\|\le|p|$, a vector outside the window in the spectral sense has residual at least $\epsilon\|v\|$. Thus each corresponding projection is injective on the trial parameters.

PROVED in the source with a common buffer time $T$ absorbed into the vectors. Flip an interval on one side of a reflection plane. Integrating translations turns the leading two endpoint propagators into a squared Fourier multiplier in the length coordinate. Disjoint translates of a modulated packet give a subspace with uniform momentum control.

## Limits

Infinite-dimensional spectral projection can mean continuum. A particle count needs discreteness on the specified interval, imported in the application. A tie at zero momentum may disappear immediately nearby. I did not verify the flipped-bond estimate or the continuum identification.

## Tried on

- Yang–Mills mass gap (2026-12-26) · ARGUED · Open as a falsifier for a claimed mass threshold. On the reconstructed excited space use centered, buffered loop states. A single positive $G_1-e^{-E}G_0$ direction forces spectrum below $E$. The first obstruction is failure of spatial integrability without prior clustering. Finite tests cannot certify a lower gap on an untested sector.
