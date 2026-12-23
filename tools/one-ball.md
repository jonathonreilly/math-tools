---
name: One ball variable along a derivative walk
does: Iterate a color-update derivative using a conditional mean square at every step after the first.
use_when: A derivative sends one tilted spherical variable into the interior.
kind: decay-and-gaps
field: Probability
status: conditional
checked: Scan author checked the mean-square threshold
source: [Jinbo Zhang, §§3–4 and Appendix A](https://github.com/powerofjinbo/su2-wilson-inequalities/blob/d367744c4048d58e2340927e223a508d4dc94a5d/submission/full_space_su2.tex#L452-L525) [table](https://github.com/powerofjinbo/su2-wilson-inequalities/blob/d367744c4048d58e2340927e223a508d4dc94a5d/submission/full_space_su2.tex#L96-L120) [2026-12-20 L212–223](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-20-astra63.md#L212-L223)
found: 2026-12-20
---

## Statement

For degree at most six and strengths $|a_{ij}|\le a$, suppose $g_j(Tf)\le(6/16)\sum_{i\sim j} a_{ij}^2 Q_i^2\Pi_i g_i(f)$ with $g_i=|\nabla_i f|^2$, $Q_i=4q_4(|h_i|)\le1$, $q_d$ tilted unit-sphere mean along field divided by field length. $\Pi_i$ redraws from product tilts replacing exactly spin $i$ by a tilted ball. If every subsequent $Q^2$ has average at most $U$ under each required preceding product, $m$ steps cost at most $(9a^2/4)^m U^{m-1}$ in maximum squared derivative.

## Why it works

A tilted $d$-ball is a projection of the sphere in dimension $d+2$ with two zero field coordinates. Use $q_d(r)=1/(d+r^2q_{d+2}(r))$. Expand walks then integrate backwards, paying the pointwise ceiling only first.

## Limits

Requires a differentiable extension to the balls and the one-step flux inequality. No inter-step independence is available.

## Tried on

- Yang–Mills mass gap (2026-12-20): Open. Need $U<4/(9a^2)$. At $a=1$ test zero and opposing input fields for averages above $4/9$. Fixed-spacing contraction alone gives no trace estimate.
