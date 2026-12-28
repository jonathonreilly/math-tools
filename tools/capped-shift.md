---
name: Convex truncation of a Gaussian contour shift
does: Keeps an imaginary shift inside an analytic strip while retaining a signed payment for the remaining Fourier phase.
use_when: A large surface phase couples to a constrained Gaussian and a full completion of the square crosses singularities.
kind: bound
field: Constructive quantum field theory
status: proved
checked: Codex checked the finite-dimensional argument below and read the test flow in E10.4. No check of the spatial localization bound or Lean.
source: https://github.com/marikgoldstein/qed3-mass-gap/tree/9157b41/polyakov, Goldstein and Guevara, Lemmas 10.2–10.4, pp. 80–81, estimates §E10.4, pp. 98–99.
found: 2026-12-28
---

## Statement

For a real symmetric positive semidefinite matrix $G$, real vector $S$ and $\kappa>0$, minimize over real $\nu$
\[
 \tfrac12(S-\nu)^T G(S-\nu)+\kappa\sum_l
 (|\nu_l|+\sqrt{1+\nu_l^2}-1).
\]
There is a unique minimizer continuous in $S$. With $\theta=G(S-\nu)$ one has $|\theta_l|\le2\kappa$, $\nu_l\theta_l\ge\kappa|\nu_l|$, and $\nu_l=0$ if $|\theta_l|<\kappa$. Write $q(g)=g^TG^+g$ for the quadratic form of the pseudoinverse. For $g$ in the range of $G$ with $\|g\|_\infty\le\kappa/8$,
\[
 \tfrac12 q(\theta)+(\kappa/8)\|\nu\|_1
                 \ge S\cdot g-\tfrac12 q(g).
\]

## Why it works

Strict convexity and coercivity give existence, uniqueness and continuity by compactness of minimizers on bounded parameter sets. At nonzero coordinates $\theta_l=\kappa(\operatorname{sgn}\nu_l+\nu_l/\sqrt{1+\nu_l^2})$. At zero use the two one-sided derivatives. Polarize $q$ to write $S\cdot g=q(\theta,g)+\nu\cdot g$ and apply Young's inequality. The residual phase at the shifted contour has modulus $e^{-\nu\cdot\theta}$.

## Limits

An actual contour move still needs analyticity and integrable tails. A useful lower bound needs an admissible test flow. The paper distributes flux uniformly on block faces and interpolates linearly between opposite faces, giving (E10.5). This controls gradients even when the potential is absent.

## Tried on

- Four-dimensional dual photon (2026-12-28). Open as a gradient estimate in a proposed reduction. A flat shift has zero pairing with contractible lines, so this test alone cannot give the potential in astra63-polyakov.md (31).

The file astra63-polyakov.md is at https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/astra63-polyakov.md
