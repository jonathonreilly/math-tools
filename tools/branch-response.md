---
name: Branch jump with a positive momentum integral
does: Get the leading squared response of a logarithmic branch before the analytic tube closes.
use_when: A contour stops at a branch point while large positive momenta are still uniformly damped.
kind: decay-and-gaps
field: Asymptotic analysis
status: proved
checked: Codex checked the jump, integrated gamma coefficient and the extra restriction on the momentum split.
source: https://arxiv.org/abs/2612.40185 Appendix B.2, Theorem B.4 and (B.6), PDF pp. 43–44
found: 2026-12-26
---

## Statement

PROVED leading asymptotic, fixed window. Let $v(0)=0$, $v'=e^\eta$, $\eta$ real on the real line. In $-(h+\delta_0)<\Im z\le0$ with $h,\delta_0>0$, continue analytically except for the downward cut from $z_b=-ih$. Assume bounded $e^\eta$, asymptotically constant real rapidities at both ends uniformly in closed shallower strips, and near $z_b$
\[
 e^{\eta(z)}=A(z)[-i(z-z_b)]^{i\mu},\qquad \mu>0,
\]
with principal branch, $A$ holomorphic nonzero. Suppose $\sup_s\Im v(s-ih)<0$, using the continuous limiting value at $z_b$. Let $\chi$ be entire, nonzero at $z_b$, with $|\chi(s-iy)|\le C e^{-(s^2-y^2)/(2\sigma^2)}$, $\sigma>0$. Set $w=-\Im v(z_b)$, $B=\int_\mathbb R\chi v'e^{-i(Ez+kv)}dz$. As $E\to+\infty$,
\[
\frac1{4\pi}\int_0^\infty k|B|^2dk
=\frac{\mu\sinh(\pi\mu)|\chi(z_b)A(z_b)|^2}{4w^2}\frac{e^{-2hE}}{E^2}
 (1+O(E^{-1})).
\]

## Why it works

CHECKED. Split at $k=\epsilon E$. Above it, shift to depth $h$ for extra exponential damping in $k$. Below it, push past the cut. The two determinations contribute $e^{\pm\pi\mu}t^{i\mu}$ at depth $h+t$. The leading jump therefore has multiplier $2\sinh(\pi\mu)\Gamma(1+i\mu) E^{-1-i\mu}$. Use $|\Gamma(1+i\mu)|^2=\pi\mu/\sinh(\pi\mu)$ and $\int_0^\infty k e^{-2kw}dk=1/(4w^2)$. A cut remainder of order $(1+k)t e^{kct}$ costs an extra $E^{-1}$ after integration if $\epsilon c\le1/2$.

## Limits

Also require $\epsilon V\le\delta/2$ where $V$ bounds the positive part of $\Im v$ on the shifted pieces at depth $h+\delta$ and $0<\delta<\delta_0$ lies inside the local disc. The proof allows reducing $\epsilon$ there. I would not use the initial explicit far-tail constant without checking this. At tube contact the damping can fail. I did not verify the numerical error budgets.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use. The singularity controls large Fourier energy. A Hamiltonian gap requires excluding a low-energy interval, which this calculation does not test.
