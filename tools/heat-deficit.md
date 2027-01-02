---
name: Localized negative-part control for a heat-flow defect
does: Carry a one-sided scalar error through two norm regularizations with the volume-change factor explicit.
use_when: A tensor norm enters a scalar constraint and the negative part must be integrated on a noncompact evolving space.
kind: bound
field: Geometric analysis
status: conditional
checked: CHECKED by hand a conditional repair of the local inequality and integration order. The printed global proof has gaps.
source: https://arxiv.org/pdf/2612.36787v1 §5.1 equations (5.2)–(5.3) p. 19, Lemma 5.8 and Proposition 5.9 pp. 21–24
found: 2026-12-29
---

## Statement

CHECKED conditional version. On a smooth evolving manifold write $\partial_t dV_t=h_t\,dV_t$ with $h_t\le a(t)$, $a\ge0$ integrable on $[0,T]$. Let $\rho_\eta=\mu-\sqrt{|J|^2+\eta}$ be smooth with $(\partial_t-\Delta_t)\rho_\eta\ge-E$, $E\ge0$ independent of $\eta>0$. Put $\rho=\mu-|J|$ and $u^-=\max(-u,0)$. For a fixed smooth weight $0\le\phi\le1$, use a smooth precompact exhaustion $B_R$. Assume for all sufficiently large $R$, all small $\eta,\gamma>0$ and a.e. $t$,
$$\int_{\partial B_R}\phi|\nabla\rho_\eta|\,dS_t+\int_{B_R}|\nabla\phi||\nabla\rho_\eta|\,dV_t\le b_R(t)$$
with $b_R\to b$ in $L^1[0,T]$, and integrable $\int\phi E\,dV_t$ and finite initial deficit. Then $Y(t)=\int\phi\rho^-\,dV_t$ satisfies
$$Y(T)\le e^{\int_0^T a}Y(0)+\int_0^T e^{\int_s^T a}\left(b(s)+\int\phi E\,dV_s\right)ds.$$

## Why it works

PROVED local mechanism. The gradient square from differentiating the regularized norm is absorbed by the negative dissipation via Cauchy–Schwarz. In the paper $E$ combines curvature squares, gradients of the second tensor and mixed products. Separate spatial and temporal decay can be assigned to different factors.

CHECKED repair. Apply $f_\gamma(u)=(\sqrt{u^2+\gamma}-u)/2$. Its slope lies in $[-1,0]$ and its second derivative is nonnegative. Thus $(\partial_t-\Delta_t)f_\gamma(\rho_\eta)\le E$. Integrate by parts on $B_R$, use the assumed flux bound, then apply Grönwall. Send the regularizers to zero on this fixed compact region **before** exhausting space.

## Limits

CHECKED against the rendered proof. On p. 22 the asserted nonnegative ratio $\rho_\eta/\sqrt{\rho_\eta^2+\gamma}$ can be negative. On p. 23 a positive growth coefficient has a nonpositive integrated exponent and the source is charged off the support of its weight. On p. 24 the regularized integrand tends to a positive constant at spatial infinity for decaying data, so taking volume first gives infinite integrals. The repaired estimate retains a multiplier on $Y(0)$. I have not established the uniform flux assumptions for that flow or the advertised additive global conclusion.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED no direct gap estimate. Test whether the integrated source, boundary flux and growth exponent stay bounded through the ultraviolet limit before attempting a flow interpolation.
