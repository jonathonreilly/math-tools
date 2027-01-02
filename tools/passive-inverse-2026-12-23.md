---
name: Mode-weighted inverse bound under passive coupling
does: Bound the modulus of a driven response by static compliance, including nondiagonal matrices and variable channel viscosity.
use_when: The dissipative part has a positive lower form, but reactive terms or a spatially varying coefficient prevent diagonalization.
kind: bound
field: Mathematical physics and fluid mechanics
status: proved
checked: CHECKED here, the complex bilinear extension and both flux normalizations
source: https://arxiv.org/pdf/2612.36430 §3.2 and App. B, pp. 12 and 36–37. Prior entry https://hexagonmath.org/pdf/2612.05924v1#page=8 Thm 3.3(a)
found: 2026-12-27
---

## Statement

CHECKED strengthening. For a complex square matrix $Z$ with $H=(Z+Z^*)/2\ge H_0>0$, and any vectors $v,w$,
$$|w^* Z^{-1} v|^2\le (w^*H_0^{-1}w)(v^*H_0^{-1}v),\qquad \Re(v^*Z^{-1}v)\ge0.$$
CITED original setting. For $\omega>0$, $z=-i\omega$, $\gamma_k,\Omega_k>0$, let $D$ be diagonal with $D_k=(z^2+z\gamma_k)/(z^2+z\gamma_k+\Omega_k^2)$, $\Lambda=\sum_j\chi_j w_jw_j^*$ finite with $\omega\Im\chi_j\ge0$, $Z=z(D^{-1}+\Lambda)$. Then for $m>0$
$$0\le m^{-1}\Re(v^* Z^{-1}v)\le m^{-1}|v^* Z^{-1}v|\le m^{-1}\sum_k |v_k|^2\frac{\gamma_k^2+\omega^2}{\gamma_k\Omega_k^2}.$$

PROVED application in the new paper. For fully developed harmonic flow with pressure gradient amplitude $G$, density $\rho>0$, velocity $u$, viscosity $\eta^*$ and no slip, solve $i\omega\rho u-\nabla\cdot(\eta^*\nabla u)=G$ in the section. Take either a channel $[-h,h]$ with even coefficients and unit width or a circular pipe of radius $R$ with radial coefficients and regular center. Assume bounded coefficients and a positive tangent viscosity $\eta_0$ bounded below, $\Re\eta^*\ge\eta_0$, with $\eta^*(0)=\eta_0$ at zero frequency. Writing $Q=\int u$, one has
$$|Q|\le |G|\begin{cases}2\int_0^h y^2/\eta_0(y)\,dy&\text{channel},\\(\pi/2)\int_0^R r^3/\eta_0(r)\,dr&\text{pipe}.\end{cases}$$
The factors are exact at zero frequency.

## Why it works

CHECKED. Set $x=Z^{-1}v$ (strict accretivity implies invertibility). Then $\|x\|_{H_0}^2\le\Re(x^*v)\le\|x\|_{H_0}\|v\|_{H_0^{-1}}$. Apply duality once more to $w$. In the earlier setting $zD_k^{-1}=z+\Omega_k^2/(\gamma_k-i\omega)$ gives the diagonal floor.

PROVED. The memory law $\eta^*=\eta_{\rm frozen}-\Delta\eta/(1+i\omega\tau)$ has this floor for $\Delta\eta\ge0$, $\tau\ge0$, $\eta_0=\eta_{\rm frozen}-\Delta\eta>0$. Testing with $\bar u$ gives $\int\eta_0|\nabla u|^2\le |GQ|$. Integrate the flux by parts, using $Q=-\int_{-h}^h yu'\,dy$ or $Q=-\pi\int_0^R r^2u'\,dr$, then apply weighted Cauchy–Schwarz. The static shear stresses $-Gy$ and $-Gr/2$ saturate the estimates.

## Limits

A soft mode can destroy the lower form. The opposite sign of the viscosity drop can invalidate the static comparison. The earlier matrix specialization was checked algebraically from the library entry. I did not revisit that paper or check the wall-closure simulations.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, untested. Remove skew terms from a block resolvent only after producing a dissipative floor on the relevant subspace. A surviving flat direction with nonzero source overlap defeats it. This step alone works for abelian fields too.
