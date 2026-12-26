---
name: Seven directions and quadratic restoration on a conic
does: Classify undetected cubic and quartic terms and absorb them using one existing affine coordinate.
use_when: Directional tests are broad but a quadratic relation among the test directions prevents full inversion.
kind: algebraic
field: Kakeya theory and algebraic geometry
status: proved
checked: Codex checked exact kernels by conic parametrization and the substitution error.
source: [Manuscript](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Every-four-dimensional-Kakeya-set-has-full-Hausdorff-dimension-September-24-2026/paper.pdf) §6, seven-direction tensor tests and degree restoration [TeX lines 1357–1478](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Every-four-dimensional-Kakeya-set-has-full-Hausdorff-dimension-September-24-2026/build/sections/06-isotropic.tex#L1357-L1478)
found: 2026-12-22
---

## Statement

PROVED. Let $p_i=(1,v_i)\in\mathbb R^3$, $1\le i\le7$, every triple independent. The homogeneous quadratic forms vanishing on the points have dimension at most one and any nonzero such $q$ is nonsingular. For a symmetric cubic tensor, $T(p_i,p_i,\cdot)=0$ for every $i$ forces $T=0$. If $q$ exists, the kernels of $T\mapsto(T(p_i,p_i,p_i,\cdot,\ldots,\cdot))_i$ among symmetric tensors of orders $3,4,5$, written as homogeneous forms, are $q$ times all linear forms, the multiples of $q^2$, and zero, respectively.

## Why it works

CHECKED. Five of the points determine a conic. After moving three to coordinate axes, only three mixed monomials remain and the other two points impose independent conditions by their coordinate ratios. Two lines cannot cover five. For the two-copy cubic test the gradient components vanish on the points, so are all multiples of $q$ if it exists. Euler gives $F=qL$. Its gradient vanishes there only if $L$ vanishes there, forcing $L=0$.

Over $\mathbb C$, parameterize the conic by $(s^2,st,t^2)$ after a linear change. Seven zeros force the restricted cubic, of degree six, to vanish. Thus it is divisible by $q$. For a quartic every first derivative is such a cubic. Euler and differentiation imply $q^2\mid F$ since some nonzero derivative of $q$ is coprime to $q$. For a quintic all first derivatives are multiples of $q^2$, so $F=q^2 L$ and differentiation forces $q\mid L$.

PROVED use. If the residual polynomial through degree four is $R_2+qL+\lambda q^2$ and an **affine** $H(u,w)$ already satisfies $|H-q|\le\epsilon$ on witnesses, use $R_2+HL+\lambda H^2$. It is quadratic in the enlarged coordinates. The error is at most $\epsilon(|L|+|\lambda|(|H|+|q|))$. For $H=(w-L'(u))/S$ the new terms contribute $(L+2\lambda H)/S$ and $2\lambda/S^2$ to the first and second hidden derivatives.

## Limits

The three-copy kernel formulas require an actual conic. Approximate broadness alone is insufficient. I did not check all quantitative conditioning bounds or the source's perturbation to a real conic. A new uncontrolled coordinate cannot be introduced for free.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED no direct use. A constraint on individual SU(2) matrices does not supply such an affine proxy for a many-link effective interaction.
- Polynomial partitioning for restriction — ARGUED, untested. Check for a measured coordinate already predicting the conic before discarding exceptional directions.
