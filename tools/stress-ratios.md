---
name: Eliminate stress families by local ratios
does: Turns a single flex into strict second-order descent for an entire cone of contact stresses.
use_when: Every possible equilibrium must load some small patch whose stress ratios are fixed.
kind: rigidity
field: Discrete geometry and nonlinear optimization
status: proved
checked: Codex checked the cone reduction and the acceleration argument. The spherical ring inequalities and exhaustive pruning were not certified here.
source: https://doi.org/10.5281/zenodo.25641089 Main §§3–4 and witness supplement, Statements 3–5, pp. 2–4.
found: 2026-12-28
---

## Statement

**CHECKED.** In a smooth local chart minimize the maximum of finitely many real $C^2$ functions. At the proposed point use just the active functions $f_e$. Write $A_e=Df_e$, $q_e(v)=D^2 f_e[v,v]$ and
$$
\Lambda=\{\lambda\ge0:A^T\lambda=0\}.
$$
Take disjoint groups of active rows $G_j$. On each group the restrictions of all stresses lie in one nonnegative ray. Every nonzero stress is nonzero on some group. Discard groups with identically zero restrictions, treating their rows as outside. Choose a reference stress $w$ nonzero on every remaining group. It suffices to find **one** $v\in\ker A$ with
$$
\sum_{e\in G_j}w_e q_e(v)<0\quad\text{for every retained }j,\qquad
q_e(v)\le0\quad\text{off the groups}.
$$
Then the point admits a curve of strict descent. When $\Lambda=\{0\}$ use first-order separation directly.

## Why it works

**CHECKED.** Sum a witness stress for each possible group to obtain $w$. On each retained group $\lambda$ is a nonnegative multiple of $w$, with a positive multiple somewhere for every nonzero $\lambda$. Thus $\lambda\cdot q(v)<0$ for all of them. If $q(v)+{\rm im}\,A$ missed the open negative orthant, separation would give a nonzero nonnegative normal annihilating $A$ and pairing nonnegatively with $q(v)$. Hence $Ab+q(v)<0$ for some acceleration $b$. Along $tv+t^2b/2$ all active functions drop to second order. Inactive ones have slack.

**PROVED in the supplement.** In a spherical contact map with strict sectors, a degree-three star in the tangent plane fixes balanced weights up to scale. Taking determinants against each neighbor gives coefficients proportional to sines of the opposite sectors. Positivity and ratios propagate through connected trivalent vertices. Mark components containing a whole triangular or quadrilateral face. Temporarily remove the marked components and peel stars whose remaining contact directions fit an open semicircle. If this empties the map, a stress avoiding every marked component is impossible. The paper chooses a ring in each loadable component, with antipodal partners, and moves its vertices perpendicular to the exterior contacts. It balances first derivatives on the ring and estimates the weighted second derivative including the exterior edges. This is the geometric work needed to supply the common $v$.

## Limits

**CHECKED.** Separate directions for separate stresses have the wrong quantifiers. For the maximum of $x^2-2y^2$ and $y^2-2x^2$ both axis stresses separately admit descent and here a common diagonal works. Changing both 2s to 1 preserves individual descent but the maximum becomes $|x^2-y^2|$, minimized at zero. Shared edges or cross terms between moving patches must be assigned and estimated explicitly.

## Tried on

- **ARGUED · Yang–Mills (2026-12-28), no direct use seen.** Excluding extrema of a finite maximum does not bound the entropy of lattice fields. A candidate application to optimized inequalities would first need fixed stress ratios after gauge reduction. Two independent stress restrictions on a proposed patch already defeat this test.
- **ARGUED · Tammes problem.** For unresolved sizes, try the support deletion before solving any continuous placement equations.
