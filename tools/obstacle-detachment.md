---
name: Detachment by two one-sided density bounds
does: Force a minimizing perimeter away from a nonsmooth obstacle by a constant high conformal factor on a thin neighborhood.
use_when: The exterior estimate holds only outside a bad set and there are no derivative bounds for the minimizing metric.
kind: local-to-global
field: Geometric measure theory
status: proved
checked: Codex derived an explicit cost from the two density inequalities and checked scale dependence.
source: OpenAI math [260.09 §6, two densities and detachment](https://github.com/openai/math/blob/25d68c071b/preprints/The-spacetime-Penrose-inequality-and-enclosing-area-September-27-2026/paper.pdf)
found: 2026-12-28
---

## Statement

**PROVED** The following local form extracts the argument. Let $(M,g)$ be complete of dimension $n\ge2$, $C$ compact, $O=\{\operatorname{dist}_g(\cdot,C)\le s\}$, $s>0$. Around each $p\in\partial O$ assume the following uniform bounds. Midpoint balls of radius $s/4$ along length-$s$ minimizing segments from $C$ have volume at least $b s^n$. For $B_r=B_r^g(p)$, $0<r\le s$, use constants $I,J>0$ with
\[
 |E|^{(n-1)/n}\le I P_g(E)\quad(E\subset B_r),\qquad
 \min(|F\cap B_s|,|B_s\setminus F|)^{(n-1)/n}\le J P_g(F;B_s)
\]
for finite-perimeter sets, first using full perimeter, with volumes in $g$. Let a smooth metric $\tilde g=e^{2A}\gamma$ on each such $B_s$ have constant $A$ there and $D^{-1}\le dA_\gamma/dA_g\le D$ on every hyperplane. Let $F$ minimize full $\tilde g$-perimeter among bounded sets containing $O$ a.e. Define
\[
 c=\min\{b,[nI(1+D^2)]^{-n}\}.
\]
**CHECKED** If any admissible competitor costs strictly less than
$e^{(n-1)A}D^{-1}J^{-1}c^{(n-1)/n}s^{n-1}$, the support of the perimeter of $F$ misses $O$.

## Why it works

**CHECKED** At contact $p$, the midpoint ball lies inside both $B_s$ and $O$, supplying filled volume. With $V(r)=|B_r\setminus F|>0$, use $F\cup B_r$ as competitor. The plateau cancels, giving $P_g(F;B_r)\le D^2 V'(r)$ a.e. by coarea and the perimeter trace formula. The full perimeter of $B_r\setminus F$ includes another $V'(r)$. Absolute isoperimetry now gives $(V^{1/n})'\ge1/[nI(1+D^2)]$. Integrate, use relative isoperimetry for the two phases, then restore the area multiplier. Interior points of $O$ cannot support perimeter.

## Limits

**PROVED** In 260.09, $A=e^{N\epsilon/4}$ dominates polynomial bounds on $\log D,\log(1/s)$ and the log of competitor cost at fixed $\epsilon>0$. This is a conditional test on an existing minimizer. A rapidly varying multiplier inside the comparison ball would spend the gain. **CITED** BV truncation and coarea. I did not audit global minimizer existence or regularity.

## Tried on

- **ARGUED** Yang–Mills (2026-12-28) — No direct use. Minimizing a defect cost misses the entropy of all nonminimal defects. The first required replacement would be a bound on the total weight of configurations meeting the obstacle.
- **ARGUED** Penrose comparisons with singular horizons (2026-12-28) — Worked in the paper without assuming a regular contact point. The cheapest check elsewhere is to compare the collar radius loss with the log of the available penalty.
