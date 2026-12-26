---
name: A uniform loss floor from two velocity balls
does: Convert spatially averaged equilibrium control into a pointwise collision rate independent of a large bootstrap bound.
use_when: A loss estimate is needed everywhere but only an integral distance to a reference gas is small.
kind: local-to-global
field: Hard-sphere Boltzmann equation
status: proved
checked: CHECKED by Codex by deriving the deleted-time and survival losses and the separation constant.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Nonuniqueness-with-local-conservation-for-the-hard-sphere-Boltzmann-equation-October-5-2026/paper.pdf §7.1, averaging over two balls (07-global.tex)
found: 2026-12-22
---

## Statement

PROVED, sufficient form. On a fixed flat three-torus of volume one let $F\ge0$ satisfy the mild gain-loss equation along free flights with rate
$\nu(t,x,v)=2\pi\int\min(b,|v-p|)F(t,x,p)\,dp$, $b\ge1$, and nonnegative gain $G$. Fix $t_1>0$, $\Delta=t_1/2$ and two closed velocity balls $V_i$ of positive radius at mutual distance $>3$. On their union suppose $G\ge m-CD_F$, $\nu\le C(1+D_F)$ with fixed $m,C>0$, where $D_F\ge0$ depends only on time and position. For times $\ge t_1/2$ assume $\|D_F\|_\infty\le B$ and $\sup_s\|D_F(s,\cdot)\|_1\le\varepsilon$. For $\varepsilon$ sufficiently small depending also on $B$, at times $t\ge t_1$ one has essentially everywhere
$$
 \nu(t,x,v)\ge \pi\min_i\{|V_i|(\Delta/2)m e^{-C\Delta}\}.
$$
In the source $D_F=\int\sqrt{1+|p|^2}|F-\mu|\,dp$ for the fixed Maxwellian $\mu$.

## Why it works

Retain only gains at times $s\in[t-\Delta,t-\Delta/2]$. With $X_r=x-(t-r)v$ their surviving contribution is at least
$m e^{-C\Delta}(1-C\int_s^tD_F(r,X_r)dr)-CD_F(s,X_s)$ per unit time. Separate the negative term before estimating survival.

CHECKED. On a ball of velocity radius $R$ and lag $\tau\ge\rho$, changing variables gives a factor $\tau^{-3}$ and at most $C_\Lambda(1+\tau R)^3$ cells. Integrated errors on either ball are $\le C_\rho\varepsilon+C'B\rho$, since only survival samples lags below $\rho<\Delta/2$. Choose $\rho$ then $\varepsilon$ to leave half the constant mass in each ball. Every $v$ has distance at least one from one of them. In the manuscript the gain lower bound comes from discarding the Maxwellian deficit inside a small collision diagonal at cost $O(r^2)$ and paying $O(D_F/r)$ outside.

## Limits

The floor is independent of $B$ only if $m,C$ were fixed before $B$. The smallness threshold depends on it. A gap for the full collision operator would require further work. I did not check the complete entropy and gain bootstrap.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no direct use. A counterpart would require an averaged lower bound for two separated sets of transports with no volume factor. For a weak-field link law fixed separated balls need not both retain mass. The abelian case also permits local damping.
