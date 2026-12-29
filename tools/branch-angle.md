---
name: An angular potential stable under adaptive splitting
does: Bounds expected paid steps when split operations preserve two masses and paid operations have bounded angular displacement.
use_when: Free branching can improve some paths and the required cost is an expectation to termination.
kind: bound
field: Quantum query complexity
status: proved
checked: CHECKED by Codex by hand for the profile, the split inequality and the stopping limit. No benchmark or Lean project replay.
source: https://doi.org/10.5281/zenodo.25643926 §§3.2–3.4 pp. 8–11
found: 2026-12-28
---

## Statement

**PROVED** in the paper's direct sum model. **CHECKED** abstract form. Start with unit mass and $u=1$ where $u\in[0,1]$ is the fraction projected onto a fixed subspace. A free split preserves $\sum s_i=s$ and $\sum s_i u_i=su$. A paid step preserves mass and changes $\alpha=\arccos\sqrt u$ by at most $v>0$. Assume termination almost surely in a discrete execution tree and $u\le q$ on all positive-mass terminal branches. Then the expected paid count is at least
$$\frac{c-f(q)}v,\qquad c=\pi/4+1/2,\qquad
f(u)=\begin{cases}u&u\le1/2,\\c-\arccos\sqrt u&u\ge1/2.\end{cases}$$

## Why it works

**CHECKED.** The value and derivative match at $1/2$. On the upper branch $f''=(2u-1)/(4[u(1-u)]^{3/2})$. Thus $\sum s_i f(u_i)\ge sf(u)$. The angular slopes are $-1$ and $-\sin(2\alpha)$, so a step spends at most $sv$. Truncate the tree, charge unterminated mass at most $c$ per unit and take the monotone limit of costs. For projected mass on a label-constant subspace, a label-independent complete measurement preserves both sums. Support on a fraction $q$ of labels gives $u\le q$ by Cauchy.

## Limits

**PROVED.** In the uniform known-$k$ marked-set model with $m$ parallel slots, $1\le mk\le N$, an involution on a label-constant vector has real overlap at least $1-2mk/N$ by the union bound. Spherical triangle inequality and inversion give $v=2\arcsin\sqrt{mk/N}$ and a correct terminal address gives $q=k/N$. Other cost models and bounded error require fresh terminal estimates.

## Tried on

- Yang–Mills (2026-12-28). **ARGUED, untested.** A lower bound on the expense of a blocking proposal only. Test the first conditional split for conservation of projected mass. Orthogonality of total mass alone is insufficient.
