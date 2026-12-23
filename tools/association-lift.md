---
name: Lipschitz cylinder lift by paired association
does: Extend a common coordinate covariance rate to nonlinear cylinder functions.
use_when: A generating system is positively associated across two separated sets.
kind: local-to-global
field: Probability
status: proved
checked: Scan author checked a negatively correlated pair of increasing holonomy events
source: 2612.31833 [Liu, Shao, Shi, Xu and Zhang, (A.165)–(A.167), pp. 199–202](https://arxiv.org/pdf/2612.31833#page=199) [2026-12-22 L335–344](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-22-astra63.md#L335-L344)
found: 2026-12-22
---

## Statement

Let finite square-integrable coordinate lists $X,Y$ have nonnegative covariance for increasing functions of the respective lists. For bounded coordinatewise Lipschitz $F,G$ with constants $a_i,b_j$, $|\operatorname{Cov}(F(X),G(Y))|\le\sum_{ij} a_i b_j\operatorname{Cov}(X_i,Y_j)$. Thus a common decay rate survives on every fixed such cylinder.

## Why it works

Set $L_X=\sum a_iX_i,L_Y=\sum b_jY_j$. Apply association to $L_X\pm F,L_Y\pm sG$ with matched signs and $s=\pm1$. Adding cancels mixed terms. Reflection positivity and density can then pass a common spectral exclusion to the full space.

## Limits

Constants may depend on the cylinder. A rate tending to zero across the family does not give a gap. The source application uses positive homogeneous field.

## Tried on

- Yang–Mills mass gap (2026-12-22): Failed for blanket association. For Haar half trace $x$ the events $x\ge-a$ and $2x^2-1>2a^2-1$ have negative covariance for $0<a<1$, since conditioning on the second gives the first probability one half. Separated comparisons remain open.
