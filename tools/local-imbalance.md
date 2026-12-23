---
name: Routing a prescribed change through conditional residuals
does: Bound the response to one change of law without requiring contraction on every cut.
use_when: A centered density derivative can be assigned to individual conditional redraws.
kind: bound
field: Probability
status: proved
checked: none
source: 2612.35408 [Galanis, Štefankovič and Zhang, pp. 10–14, Theorem 2.1 and (2.6)](https://arxiv.org/pdf/2612.35408#page=11) [2026-12-22 L55–64](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-22-astra63.md#L55-L64)
found: 2026-12-22
---

## Statement

Let $P_x$ be conditional expectations, $Y$ a centered integrable score with $Y=\sum_x g_x+r$ for finitely many $P_xg_x=0$, $(\sum|g_x|^2)^{1/2}\le B$ almost surely, $E|r|\le2\epsilon$. For bounded real $f$, $|E Yf|\le B E(\sum|f-P_xf|^2)^{1/2}+\epsilon\operatorname{osc} f$.

## Why it works

Subtract each local predictor inside its own pairing. Apply Cauchy–Schwarz pointwise and subtract the midpoint of the range for the centered error. The random regular graph application obtains $B=O(\sqrt n)$ with superpolynomially small remainder at schedule points.

## Limits

The source requires strict tree non-reconstruction, a unique nondegenerate first-moment optimum and positive triangle partition function. An immobile cut of unchanged probability need not cost anything for this direction.

## Tried on

- Yang–Mills mass gap (2026-12-22): Open. Route just the two signed face predictions through the guard. No Wilson decomposition follows from the random-graph hypotheses.
