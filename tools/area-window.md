---
name: Transferring an area bound across a thin bad region
does: Convert an enclosing-area deficit into a lower bound on weighted bad volume over a fixed interval of areas.
use_when: A comparison metric can contract arbitrarily on a small set that might contain the whole minimizing surface.
kind: comparison
field: Geometric flows
status: proved
checked: Codex verified the metric powers, the curvature integral, and the interval and volume constants. Weak flow existence is imported.
source: OpenAI math [260.07 §4, curvature control and Uniform area transfer](https://github.com/openai/math/blob/25d68c071b/preprints/The-Penrose-inequality-for-maximal-asymptotically-hyperbolic-initial-data-October-5-2026/paper.pdf) and [260.07 §§9–10, two enclosures](https://github.com/openai/math/blob/25d68c071b/preprints/The-Penrose-inequality-for-maximal-asymptotically-hyperbolic-initial-data-October-5-2026/paper.pdf)
found: 2026-12-28
---

## Statement

**PROVED** Quantitative core in dimension three. On a swept region assume
\[
 \bar g\ge g,\quad dV_{\bar g}=W\,dV_g,\quad
 (1-\eta)x\bar g\le h\le(1+\eta)x\bar g,\qquad x>0,\quad 0<\rho\le1.
\]
A locally Lipschitz level function $u$ has levels $N_t$ of $h$-area $A_0e^t$, $A_0>0$, up to area $A_*>0$. For almost all these levels assume
$\int_{N_t}\rho\,dA_g\ge(1-q)A_*$ and
$\int_{N_t}|\nabla_hu|^2dA_h\le C_H$, $C_H>0$.
Take $0<\epsilon<1$ and $0\le q,\eta,\delta\le\epsilon/32$. If $A_0<(1-\epsilon)A_*$ then
\[
 \int_{\{x<1-\delta\}}\rho^{3/2}W\,dV_g
 \ge \log\frac{1-\epsilon/2}{1-\epsilon}
 \frac{(\epsilon A_*/8)^{3/2}}{(1+\eta)^{3/2}\sqrt{C_H}}.
\]

## Why it works

**CHECKED** During the passage from area $(1-\epsilon)A_*$ to $(1-\epsilon/2)A_*$, the good part contributes at most $(1-\epsilon/2)A_*/((1-\eta)(1-\delta))$ to the reference integral. Thus the bad part contributes at least $\epsilon A_*/4$, hence at least $\epsilon A_*/8$ in $h$-area weighted by $F=\rho/x$. With $H=|\nabla_hu|$, Hölder forces $\int_{\rm bad} F^{3/2}/H\,dA_h\ge(\epsilon A_*/8)^{3/2}/\sqrt{C_H}$. Integrate by coarea on $H>0$. The volume factor $x^{3/2}$ cancels exactly.

**PROVED** For weak inverse mean curvature flow, a component bound $b$, scalar curvature $\ge-C_0$ and adjusted initial curvature integral $\le1$ give $J'+J/2\le C_0A_0e^t+8\pi b$ for $J=\int H^2$. Integration yields $C_H=1+2C_0A_*/3+16\pi b$, independent of the starting area.

## Limits

**CITED** Weak flow and growth formula. No volume is credited on plateaus. I did not check construction of the two enclosures. The paper applies the flow to the smaller one and the mass theorem to a larger one avoiding scalar error.

## Tried on

- **ARGUED** Yang–Mills (2026-12-28) — Try a family of block thresholds only if a defect persists on an interval of fixed length in physical units. Shrinking interval or diverging second moment kills the argument. No such family established.
