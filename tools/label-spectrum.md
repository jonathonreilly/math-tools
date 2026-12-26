---
name: Spectral capacity of finitely many conditional labels
does: Bound the mean within-label switching success by the sum of the largest eigenvalues of a single unconditioned operator.
use_when: An exchange argument first conditions two inputs on a shared label to make their output laws nearly coincide.
kind: bound
field: Probability and transfer operators
status: claimed
checked: Codex by hand, variational bound, symmetry refinement and finite example
source: https://hexagonmath.org/2612.08151v1 §2 for switch motivation only. Derived here from the library entries label-purity and replica-switch, both Statements.
found: 2026-12-26
---

## Statement

CHECKED by hand here. This is a deduction for use with the paper, with no claim of priority. Let $x\sim r$, let $p_x$ be jointly measurable probability densities on a common space with separable $L^2$, and put $f_x=\sqrt{p_x}$. Let $A$ be any label with $k$ positive masses $w_i$, allowing randomization independent of outputs given $x$. On $L^2$ set
$$
 F_x=|f_x\rangle\langle f_x|,\quad \rho_i=E[F_x\mid A=i],\quad G=\sum_i w_i\rho_i .
$$
Write $\lambda_j$ for the decreasing eigenvalues of the positive trace-one $G$, padded with zeroes. Draw the label once, then two independent inputs conditional on it. The mean squared affinity satisfies
$$
 1-\eta_A=E|\langle f_x,f_{x'}\rangle|^2
 =\sum_i w_i\operatorname{Tr}\rho_i^2
 \ \le\ \sum_{j=1}^k\lambda_j\ \le\ \min(1,\sqrt{k\operatorname{Tr}G^2}).
$$
It bounds from above the average success mass of any exact invariant exchange of two independent outputs conditional on the two inputs.

If a finite or compact group acts unitarily on the complex output space, every $\rho_i$ commutes with it, and $P_d$ projects on a sum of isotypic components of irreducible dimension at least $d$, then also
$$
 \eta_A\ \ge\ (1-1/d)\operatorname{Tr}(P_d G).
$$
This obstruction survives arbitrarily many invariant labels.

## Why it works

CHECKED. The conditional expectation of $\operatorname{Tr}(F_xF_{x'})$ is $\operatorname{Tr}\rho_i^2$. A successful exchange supplies a common submeasure of the product and its swap. Its mass is at most the integral of the geometric mean, the squared affinity. For each $i$, take a unit top eigenvector of $\rho_i$. The projection $Q$ onto the span of these vectors has rank at most $k$. Then
$$
 \operatorname{Tr}\rho_i^2\le\|\rho_i\|\le\operatorname{Tr}(Q\rho_i).
$$
Sum and expand $\operatorname{Tr}(QG)$ in the eigenbasis of $G$. Coefficients lie in $[0,1]$ and sum to at most $k$, giving the top $k$ bound. Cauchy–Schwarz gives the last inequality. It is sharp for $k$ equally likely mutually orthogonal deterministic outputs labelled by their value.

For the second bound, a nonzero eigenvalue on the indicated part repeats at least $d$ times by invariance of its eigenspace. It is at most $1/d$ since each conditional trace is one. On the remaining part bound eigenvalues by one. Sum the squared eigenvalues first within each label, then average.

## Limits

Large spectral mass on a few modes is only necessary. It does not make a label with the required property available. A randomized label must preserve the conditional channel. Invariance of the average $G$ alone does not imply invariance of every $\rho_i$. A group that acts trivially on the physical state space gives no dimension gain.

## Tried on

- Yang–Mills (2026-12-26) · CHECKED reduction. For a symmetric nonnegative Hilbert–Schmidt half-period kernel $M$ use the joint density $M(x,y)^2/\operatorname{Tr}(M^2)$. Take $r$ its first marginal and $p_x$ its normalized row of squared entries. Then $G=M^2/\operatorname{Tr}(M^2)$ by cancellation of row norms. The constant-label squared affinity is the purity $\operatorname{Tr}G^2$. In the [single class channel](class-purity.md), every fixed label budget fails at $D=o(\beta)$. For the real box, a rigorous lower bound on spectral mass outside the first $k$ modes exceeding the permitted conditional loss immediately rules out all $k$-label recovery schemes of this form. No such bound is supplied. Local gauge transformations can act trivially after projection. Spatial symmetries require a separate sector computation.
- Quantum state compression (2026-12-26) · ARGUED. A benchmark for clustering pure states into a finite classical register. Orthogonal states show that the dependence on the number of labels cannot simply be dropped.
