---
name: Entropy telescoping with changing truncations
does: Pay a square-root number of scales for changes in conditional averages even when new mass enters at each scale.
use_when: A signed displacement field has monotone pieces before cancellation and changes together with the partition.
kind: multiscale
field: Geometric approximation algorithms
status: proved
checked: Codex checked the decreasing potential, zero cells and scalar constant.
source: https://hexagonmath.org/2612.08216v1 §6.2, entropy estimate
found: 2026-12-26
---

## Statement

PROVED (scalar step). On a finite positive measure space of total mass $M$ take nested partitions with averaging operators $Q_0,\ldots,Q_L$, each coarser than the preceding one. Let $0\le g_0\le\cdots\le g_L\le K$, $\int g_L\le W$ and $0<W\le KM$. Then
$$\sum_{i<L}\|(Q_i-Q_{i+1})g_i\|_1^2\le4W^2\log(eKM/W).$$
The sum of the unsquared norms is at most $2W\sqrt{L\log(eKM/W)}$. Comparing $Q_i g_i$ with $Q_{i+1}g_{i+1}$ instead adds at most $W$ to the latter bound.

## Why it works

CHECKED. Set $\phi(x)=x\log(x/K)-x$, $\phi(0)=0$, and $a_i=\int\phi(Q_i g_i)$. Decrease on $[0,K]$ allows replacing the next input by the old one for a lower bound on $a_i-a_{i+1}$. For $U=Q_i g_i$, $V=Q_{i+1}g_i$ subtract the tangent at each parent mean. The linear integral vanishes and zero parents contribute nothing. Since $\phi''(x)=1/x$ the remainder dominates $(U-V)^2/[2(U+V)]$, giving $\|U-V\|_1^2/(4W)$ after integration. Telescope and apply Jensen at the last scale. Use monotonicity of $w\log(eKM/w)$ up to $KM$. PROVED. The application splits each arc into positive and negative coordinate displacements before summing, so each scalar truncation grows.

## Limits

ARGUED. Taking positive parts after cancellation may break monotonicity. Sum separate estimates for separate pieces. I did not verify the boundary-list counting or all running times.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED — open only as a loss estimate. For nonnegative increments to an effective boundary density, test the total variation budget before cancellation. The unsquared bound still grows as $\sqrt L$ even for bounded $KM/W$. A viable use needs squared increments in the defect and bounded $W^2\log(eKM/W)$ in physical units. The lemma alone passes unchanged to abelian models.
