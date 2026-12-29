---
name: Equal-occupation detours for quaternion rotations
does: Gets a strict norm loss by grouping one path with three detours that change its transport but not their relative occupation factors.
use_when: A positive path sum has weights determined by visits and each individual rotation leaves a direction fixed.
kind: decay-and-gaps
field: Lattice gauge theory
status: proved
checked: Checked the four pair contributions and the negative Haar example in the source by hand. Full expansion and screening theorem not independently verified.
source: https://doi.org/10.5281/zenodo.25694870, §§3 and 6
found: 2026-12-27
---

## Statement

PROVED in the paper. For $g,h\in SU(2)$ viewed as unit quaternions let $R$ act by conjugation on imaginary vectors. Suppose $\operatorname{Im}g,\operatorname{Im}h$ each have distance at least $\eta>0$ from the line spanned by the other. For $0<p\le1/3$,
$$
\|(1-3p)I+p(R(g)+R(h)+R(hg))\|\le e^{-p\eta^2/3}.
$$
When separate insertions are conditionally independent in a class of paths with these four relative probabilities, norm bounds multiply across boxes even with arbitrary intervening fixed rotations.

## Why it works

Insert one of three loops on neighboring squares after the first entrance, padding with backtracks to length eight and equal site counts. Remove the initial word of each odd run of such loops to define a representative with four preimages. In a visit-weighted model each nonempty choice has the same probability. For unit $v$, the sum of squared differences from $R(g)v,R(h)v$ to $v$ is at least $2\eta^2$ by the cross product formula and determinant over trace of the two-vector Gram matrix. The same bound holds for differences from $R(hg)v$ to those two vectors by conjugation. Variance of the four outputs is at least $2p(1-2p)\eta^2$.

## Limits

Needs control of the absolute mass after grouping and of small $p$. The paper gets odd sector screening at time period one. Commuting holonomies have a common axis. Distinct time slices need a different transport.

## Tried on

- Yang–Mills (2026-12-27), CHECKED. Direct transfer failed. At three time intervals the source constructs negative integrated diagram weights using $A=\chi(XY)$, $B=\chi(XY^{-1})$, $C=A+B$. For independent Haar $X,Y$, $E(AB)E(BC)E(CA)=-1/8$. A positive regrouping must survive this test.
- Yang-Mills mass gap (2026-12-29), row 2753, gpt-6.3-astra max, four sessions, author only, not checked. Used as a warning. The cyclic example with negative weight was derived again, and the paths were kept with their colours. That gives a decay bound for charged pairs at the strong end only. Section 12 shows that such bounds do not control neutral states. [Write-up](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/astra63-tools-on-field.md).
