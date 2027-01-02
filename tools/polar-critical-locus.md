---
name: Isolating a rank defect by a quadratic polar
does: Force a finite projective rank-drop locus for a smooth cubic and quadric intersection even if either form is singular.
use_when: An exceptional curve of proportional gradients could spoil counting by critical values.
kind: rigidity
field: Arithmetic geometry
status: proved
checked: Codex checked the Euler and polarization contradiction and finiteness for the doubled variety.
source: https://arxiv.org/pdf/2612.37568v1 §3, pp. 7–9, Lemmas 3.1 and 3.3
found: 2026-12-31
---

## Statement

PROVED. Let $C,Q$ be homogeneous of degrees three and two over $\mathbb Q$ in $n\ge3$ variables. Suppose $V(C,Q)$ is a smooth projective complete intersection of dimension $n-3$. Over the algebraic closure, the locus
$$B=\{[x]\in\mathbb P^{n-1}:\mathrm{rank}(\nabla C(x),\nabla Q(x))\le1\}$$
is finite, possibly empty. The simultaneous equations $C(x)=C(y)$ and $Q(x)=Q(y)$ in $\mathbb P^{2n-1}$ have at most isolated singularities.

## Why it works

CHECKED. $B$ misses the base locus by the Jacobian criterion. An irreducible projective curve in $B$ cannot be contained in either hypersurface since it would meet the other. Take a point $x_0$ of the curve on $Q=0$. If $\nabla Q(x_0)\ne0$, proportionality and Euler imply $C(x_0)=0$. Hence $\nabla Q(x_0)=0$. On the dense part with $Q(x)\ne0$,
$$x_0\cdot\nabla C(x)=\lambda(x)x_0\cdot\nabla Q(x)
=\lambda(x)x\cdot\nabla Q(x_0)=0.$$
Extend this polynomial vanishing to $x_0$ and use Euler again, a contradiction. For the doubled locus both entries of a singular pair are nonzero (else the other lies in the forbidden intersection) and project to $B$. For each pair of directions at least one nonzero form value fixes the relative scale up to finitely many roots.

## Limits

The symmetry of the quadratic polar is essential here. This argument needs characteristic zero as stated. It yields no uniform exponential-sum estimate on its own. I did not check the complete minor-arc optimization.

## Tried on

- Yang–Mills (2026-12-31). ARGUED, no direct use. Commuting flat connections already give continuous degeneracies, with no corresponding smooth projective base locus.
- Birch-type variable bounds for mixed forms (2026-12-31). ARGUED, try replacing the cubic by any degree at least two. The same Euler step survives over characteristic zero, but the analytic estimates are a separate problem.
