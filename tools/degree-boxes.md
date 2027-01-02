---
name: Simultaneous box cuts at a zero of nonzero degree
does: Finds one point controlling a sum of weighted densities without a factor for the number of tests.
use_when: Each density has a separate volume budget and coefficients can perturb a degree map without moving a zero through the boundary.
kind: bound
field: Geometric analysis
status: proved
checked: Codex checked the common-side cut with discontinuous mass functions and both uses of the area bound
source: https://arxiv.org/pdf/2612.36922v1 §4.3, Lemma 4.2, (4.8)–(4.12), pp. 27–33
found: 2026-12-28
---

## Statement

PROVED. Let \(\Omega\) be relatively compact open in an oriented Riemannian \(n\)-manifold without boundary, \(n\ge1\). Near its closure let \(F\) be \(C^1\) into \(\mathbb R^n\), \(f_i\ge0\) be \(C^1\), and \(\psi_i\ge0\) continuous, \(1\le i\le m\). Assume \(|F|>\sum f_i\) on the boundary, \(\deg(F,\Omega,0)\ne0\), and \(\int_\Omega\psi_i^n dv\le\omega_n=|B^n|\) separately. At some \(x\in\Omega\),
\[
 n\sum_i f_i(x)\psi_i(x)\le n\|dF_x\|_{\rm op}+\sum_i|\nabla f_i(x)|.
\]

## Why it works

Make all data positive with strict budgets by replacing \((f,\psi)\) with \((f+\delta,(f\psi+\epsilon)/(f+\delta))\), taking \(\delta\) small then \(\epsilon\) smaller. Start each \(K_i=[-1,1]^n\), let \(U=\{x\in\Omega:F(x)\in\mathrm{int}\sum f_i(x)K_i\}\), and preserve \(e_i=|K_i\cap B^n|-\int_U\psi_i^n>0\).

CHECKED. Cut every box in coordinate \(k\) at its own \(t_i\). Demand lower clipped volume equal to \(e_i/2+\int_{U\cap\{F_k<\sum f_jt_j\}}\psi_i^n\). Take coordinatewise suprema over tuples satisfying “at most”. Continuity on the left and monotonicity of every right side imply admissibility even across atoms. Any slack allows that coordinate to increase. Both common sides retain at least half the surplus. Choose the side with smaller total width and cycle coordinates. Boxes shrink to \(z_i\in\overline{B^n}\).

Put \(G=F-\sum f_i z_i\). Degree guarantees its image contains a neighborhood of zero. In any open \(W\subset\Omega\) with this property, the interior of \(\sum(\inf_W f_i)(K_i-z_i)\) lies in \(G(W\cap U)\) for late cuts. Box Brunn–Minkowski and the area formula, dividing out \(\mathrm{vol}(W\cap U)^{1/n}\), give \(\sum\inf_W f_i\inf_W\psi_i\le\sup_{W\cap U}|\det dG|^{1/n}\). First use \(W=\Omega\) to get a regular limiting zero, then shrink \(W\) around it. AM–GM on singular values bounds \(n|\det dG|^{1/n}\) by the nuclear norm, at most \(n\|dF\|+\sum|\nabla f_i|\).

## Limits

The same side must be chosen for all boxes. The volume budget uses the ball clipped by the box, while the image estimate uses the whole box. I did not independently reprove degree theory or the area formula.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED. No direct use. A point of small summed error need not be typical for the Gibbs measure. Testing boundary data with a vanishing degree already defeats this mechanism.
