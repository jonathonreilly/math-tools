---
name: Variance bounds from a deterministic comparison flow
does: Control a displacement variance through expected reciprocal edge curvatures of a random Hessian.
use_when: The energy is convex in an ordered chamber but has no useful uniform curvature lower bound.
kind: concentration
field: One-dimensional periodic Riesz gases
status: proved
checked: CHECKED by Codex on comparison direction, low Fourier modes and summation
source: https://hexagonmath.org/2612.07445v1 §2, convexity, network comparison and Brascamp–Lieb
found: 2026-12-28
---

## Statement

PROVED. Take $N\ge2$ points on a circle of length $N$, density proportional to $\exp(-\beta\sum_{v<w} g_N(x_v-x_w))$ against Lebesgue measure, $\beta>0$, $0<a<1$. Up to a constant, on $0\le r<N$ use
\[
 g_N(r)-g_N(0)=-r^a-\sum_{m\ge1}[(mN+r)^a+(mN-r)^a-2(mN)^a].
\]
Translate a uniformly chosen point to zero and order the rest as $Y_i$ clockwise. Then $EY_i=i$ and
\[
 \operatorname{Var}Y_i\le \frac{1}{\beta}
 \frac{2^{(2-a)/2}}{a(1-a)}
 \frac{2^{3-a}}{a\min(3^{2-a}/24,1-\sqrt3/2)}.
\]
More generally, if a positive anchored Hessian dominates the grounded Laplacian of positive edge conductances $c$ and $E(1/c_e)\le B/w_e$ for deterministic connected weights on the same edges, the Brascamp–Lieb bound for an anchored coordinate is at most $BR_w(0,i)/\beta$, where $R_w$ is effective resistance and the Gibbs exponent is $-\beta H$ on a convex domain supporting that inequality.

## Why it works

The Hessian is the grounded Laplacian with $c_{vw}=g_N''(Y_v-Y_w)$. An arc of $d$ consecutive gaps has length $R$ of mean $d$ by cyclic symmetry, with $ER^2\le2d^2$ by log-concavity. Choose the shorter arc **in labels**. One image gives $c\ge a(1-a)R^{a-2}$. Take $w=d^{a-2}$. Test every random network with the same minimizing unit flow for $w$. Its expected energy is bounded by $B\sum\theta_e^2/w_e$. Minimizing before averaging can only improve this.

For $1\le m\le N/12$ sum over $N/(6m)\le d\le N/(3m)$ to lower bound the Fourier eigenvalue by $(3^{2-a}/24)(m/N)^{1-a}$. For larger $m\le N/2$ use $d=1$. The resistance is at most $8/N$ times the half-spectrum reciprocal sum. The integral of $x^{a-1}$ gives the displayed constant.

## Limits

CITED convex-domain Brascamp–Lieb. Truncate all gaps below by the same positive amount, smooth the chamber, then remove the truncation. CHECKED the flow and Fourier calculation, without auditing the full Gibbs-limit passage. Neither arithmetic mean curvature nor a nonconvex Hessian suffices. Constants diverge at both endpoints.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, untested. Try one gauge-fixed, small-field conditional block with deterministic currents orthogonal to gauge directions. First test positivity and integrability of reciprocal curvature at the chamber edge. A flat Abelian Gaussian mode also admits the flow bound, so it cannot by itself distinguish the gap.
