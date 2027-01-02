---
name: Gradient trapping by a stationary entropy slope
does: Keep both acoustic gradients bounded and nonnegative behind an oblique trace for every adiabatic exponent above one.
use_when: The intermediate entropy profile can be chosen and the sound characteristics both cross the launch curve in the same direction.
kind: bound
field: Hyperbolic conservation laws
status: proved
checked: CHECKED by hand the differentiated equations and inward signs on the four sides.
source: https://arxiv.org/pdf/2612.36716v1 §2.1 and §4 Step 2 p. 11 equations (4.9)–(4.12)
found: 2026-12-29
---

## Statement

PROVED local estimate. In Lagrangian coordinates take a smooth positive-pressure solution with $S=S(x)$, $S_x\le0$, $\gamma>1$, $\alpha=(\gamma-1)/(2\gamma)$, $\beta=1/(2\gamma)$,
$$c=\sqrt\gamma P^{1-\alpha}e^{-\beta S},\quad v_t=-P_x,\quad P_t=-c^2v_x.$$
Launch from $t=\Gamma(x)$, with $-\Gamma'>1/c$ throughout the region used. On the trace require the total derivatives $\bar v'\ge|\bar P'|/c$. Put $\zeta_\pm=\pm1/c$ and $g_\pm=-v_t-\zeta_\pm P_t$. If their initial maximum is $M<\infty$, both lie in $[0,M]$ in a smooth forward domain of dependence (all backward characteristics reach the trace, with no uncontrolled inflow). Thus $P_x\ge c|v_x|$.

## Why it works

CHECKED. On the trace $(\zeta_\pm-\Gamma')g_\pm=\bar v'+\zeta_\pm\bar P'$. Differentiate the system, using $\log|\zeta|=\beta S-(1-\alpha)\log P-\frac12\log\gamma$. This gives
$$(\partial_x+\zeta_\pm\partial_t)g_\pm
=\left(\frac{1-\alpha}{2P}g_\pm-\frac{\beta}{2}S_x\right)(g_\mp-g_\pm).$$
In time $t-\Gamma(x)$ divide by $\zeta_\pm-\Gamma'>0$. At a lower face the right side points inward and at an upper face it points inward or vanishes. Apply comparison on compact characteristic regions. The device is to prescribe an intermediate entropy slope that makes this system cooperative on the required range.

## Limits

CHECKED. With $S_x>0$ the source can push a zero gradient negative. A characteristic launch makes division singular. The paper uses shock trains and reversed splitting to arrange the trace. I have not checked the full front-tracking or limiting argument.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED no direct use. A pair of scalar transport equations with a controlled stationary slope is missing. Signed channel mixing would invalidate the inward test.
