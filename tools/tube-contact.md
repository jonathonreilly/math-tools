---
name: First contact of a shifted contour with the spectral tube
does: Extract the exponent and prefactor of a positive-frequency integral from a moving complex saddle.
use_when: A family of Fourier amplitudes is squared and then integrated over a positive momentum.
kind: decay-and-gaps
field: Quantum field theory
status: proved
checked: Codex derived the two curvatures and normalization and checked the off-saddle shift directions.
source: https://arxiv.org/abs/2612.40185 §3.1–3.2 and Appendix B, Theorems B.1–B.2, PDF pp. 15–18 and 40–42
found: 2026-12-26
---

## Statement

PROVED, fixed window. Let $\eta$ be real on the real line and holomorphic in $-h<\Im z<0$, continuous to the real line, with $e^\eta$ bounded on every closed shallower strip. Assume $\eta(s-iy)\to\eta_\pm\in\mathbb R$ uniformly on compact depth intervals as $s\to\pm\infty$. Set $v'=e^\eta$, $v(0)=0$. Let $\chi$ be entire with $|\chi(s-iy)|\le C e^{-(s^2-y^2)/(2\sigma^2)}$ for $\sigma>0$. Define
\[
 B(E,k)=\int_\mathbb R\chi e^\eta e^{-i(Ez+kv(z))}dz,\qquad F(E)=\tfrac1{4\pi}\int_0^\infty k|B(E,k)|^2dk.
\]
Suppose $M(y)=\sup_s\Im v(s-iy)<0$ for $0<y<y_*$, $0<y_*<h$, and $M(y_*)=0$ at a unique nondegenerate maximum $s_*$. With $z_*=s_*-iy_*$ assume $\chi(z_*)\ne0$. Then as $E\to+\infty$,
\[
 F(E)=\tfrac12|\chi(z_*)|^2\sqrt{\pi E/\Im\eta'(z_*)}\ e^{-2Ey_*}(1+O(E^{-1})).
\]

## Why it works

CHECKED. Tangency and first contact give $e^{\eta(z_*)}=-1/\kappa_*<0$ and $M'(y_*)=1/\kappa_*$. For $k=E\kappa$ the exponential bound uses $-y+\kappa M(y)$. Shift slightly deeper for $\kappa$ below the saddle band and shallower above it. For the moving saddle $1+\kappa e^{\eta(z_s)}=0$, $z_s'=-1/(\kappa\eta')$. Thus the decay function $g=-\Im(z_s+\kappa v(z_s))$ has $g''_*=\Im\eta'_*/(\kappa_*^2|\eta'_*|^2)$. The first Gaussian integration gives squared prefactor $2\pi|\chi_*|^2/(E\kappa_*^2|\eta'_*|)$. Multiply by $E^2\kappa_*/(4\pi)$ and $\sqrt{\pi/(Eg''_*)}$.

## Limits

A nearer motion or switching singularity invalidates the deeper deformation. Multiple maxima or a vanishing window require new leading terms. I did not check window removal, the branch-cut constants, or the numerical crossover.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, failed as a low-energy test. Exponential decay as detector energy grows does not exclude spectral weight arbitrarily close to zero. An added low-energy component can leave a high-energy tail unchanged.
