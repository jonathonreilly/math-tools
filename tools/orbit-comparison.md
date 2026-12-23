---
name: Compare evaluations after rational descent of orbit sums
does: Match two noninvariant additive evaluations on whole orbits using only equalities over the base.
use_when: An auxiliary cover breaks functoriality of a numerical invariant on individual classes.
kind: comparison
field: Algebraic K-theory
status: conditional
checked: Codex checked the orbit comparison and a failure of pointwise comparison. The supported descent theorem is cited through the survey.
source: https://arxiv.org/html/2610.17090v1 §9.1.5 on family 193, Theorem 3.1 and the two norm comparisons
found: 2026-12-22
---

## Statement

**CITED** input through the survey. Let $A$ be a commutative Noetherian $\mathbb Z_{(p)}$-algebra of finite Krull dimension, $J$ an ideal containing $p$, $H$ a connective associative algebra with central $A$-action. Suppose $T$ is a finite commutative $A$-algebra with a finite group $G$ of $A$-automorphisms, surjective spectrum map and transitive action on each geometric fiber. The reported input is rational descent of $K$-theory with support in $V(J)$ from $H\otimes_A^{\mathbf L}T$ via homotopy fixed points. For the numerical use require that the map on the selected rational groups $i:U\to V$ have image containing $V^G$.

**CHECKED** conclusion. For any rational-linear evaluations $\lambda,\lambda':V\to\mathbb R$ with $\lambda i=\lambda'i$, one has
\[
 \sum_{g\in G}\lambda(gx)=\sum_{g\in G}\lambda'(gx).
\]
Thus if every summand on the right is nonnegative, the sum on the left is as well. If the left evaluation is constant on that orbit the sign transfers pointwise on the left.

## Why it works

The norm class $\sum_g gx$ is fixed, hence equals $i(y)$ for some rational class. Compare both evaluations there. This permits a noncanonical construction of the right evaluation even when the choices cannot be made equivariantly. In the source the two evaluations are ordinary and normalized Euler characteristics, and on base classes both are the same multiple of the base characteristic.

## Limits

The substantial input is descent **with support**. Agreement on classes from the base alone says nothing about fixed classes outside the image. Even with descent take $G$ swapping coordinates of $\mathbb Q^2$, with base the diagonal, $\lambda(x,y)=2x-y$, $\lambda'(x,y)=(x+y)/2$. The right evaluation is positive at both unit vectors, the left is negative at one. No pointwise positivity follows without another argument.

## Tried on

- Yang–Mills (2026-12-22) — **ARGUED, untested.** Compare coarse boundary functionals only after summing a finite orbit of twists. First check whether the desired evaluation is itself constant on that orbit. Different flux-sector energies invalidate the pointwise inference.
- Intersection multiplicity over singular bases (2026-12-22) — **ARGUED, untested.** Check that the supported invariant classes actually descend and that the evaluation is additive on the quotient before averaging.
