---
name: Gaussian quartic potential for parabola bands
does: Convert changes of a smoothed intensity norm into a quartic difference plus a divisible modulation error.
use_when: A one-dimensional spatial dispersion has quadratic phase and the input changes between frequency scales.
kind: multiscale
field: Fourier analysis
status: proved
checked: CHECKED by Codex by completing the frequency square and factoring the resonance polynomial
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Endpoint-convergence-for-the-planar-Schrodinger-equation-September-24-2026/paper.pdf §5, positive frame iteration and quartic control of growth bands
found: 2026-12-22
---

## Statement

**PROVED** (identity used in the lemma). For Schwartz $g(x,t)$, use Fourier variables $(\xi,\tau)$ with frequency integration $d\xi\,d\tau/(2\pi)^2$. Fix $c>0$, $G_d(u)=e^{-cu^2/d^2}$, and let $Q_{d,a}$ have spatial symbol $G_d(\xi-a)$. Put $P_d(g)=\sqrt{4c/\pi}\int\|Q_{d,a}g\|_4^4\,da/d$. For $0<d<D$,
$$
 P_D-P_d=2\int(G_D-G_d)(u)|\widehat{|g|^2}(u,\tau)|^2\,\frac{du\,d\tau}{(2\pi)^2}+\mathcal Q_g(E).
$$
Here $\mathcal Q_g$ integrates $\widehat g_1\overline{\widehat g_2}\widehat g_3\overline{\widehat g_4}$ times the indicated symbol over three free frequencies with the fourth fixed by alternating sum zero in both coordinates. Use the above measure per free frequency. With $u=\xi_1-\xi_2$, $v=\xi_1-\xi_4$,
$E=(1-G_D(u))(1-G_D(v))-(1-G_d(u))(1-G_d(v))$.

## Why it works

**CHECKED** The four squared distances to $a$ sum to $4(a-(\xi_1+\xi_3)/2)^2+u^2+v^2$. Integrate the center and expand the resulting product. Interchanging slots 2 and 4 gives identical single-variable terms. $E$ vanishes quadratically on each axis, so $E/(2uv)$ extends smoothly. The multiplier $2uv$ is the alternating sum of the four $\tau_i+\xi_i^2$. Move one modulation onto an input, expand that input alone as the initial field minus earlier removals, then telescope in $d$.

## Limits

**PROVED** The paper uses positive masks in a tight frame so removed squares are bounded by lost energy, and earlier losses at width $d_m$ carry $(d_m/d)^2$ for $d\ge d_m$ in a geometric sequence. Smooth divisibility alone does not give those norm bounds. I did not recheck all kernel estimates. In higher dimensions $u\cdot v=0$ can hold off the coordinate axes.

## Tried on

- **ARGUED** Yang–Mills (2026-12-22), no direct use. Orthogonal nonzero momentum differences invalidate this division already for a multidimensional free quadratic dispersion.
- **ARGUED** Endpoint planar Schrödinger local maximal bound into $L^3$ (2026-12-22), test whether quartic control survives the stronger output weights. The paper concludes a local $L^1$ estimate.
