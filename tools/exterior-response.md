---
name: One-sided comparison of corrected variational responses
does: Transfer a whole-space contraction bound across a boundary without extending the coarse space.
use_when: Both answers are suprema with the same source and the denominator subtracts the coarse response.
kind: comparison
field: Transport equations
status: proved
checked: CHECKED by Codex by square completion on a ray and recombination of the three errors
source: https://arxiv.org/pdf/2612.40690 Lemmas 3.1–3.2, 3.7 and Theorems 2.5, 3.9
found: 2026-12-26
---

## Statement

PROVED in even transport, CHECKED in this variational form. Let $R:V_\infty\to V$ be linear onto with positive quadratic energies $b(v)=\min_{Rw=v}b_\infty(w)$. For subspaces $U,U_\infty$ require only $RU_\infty\subset U$. Take a bounded real linear probe $f$ and its pullback $fR$. Write $X=\sup_V(2f-b)$, $Y=\sup_U(2f-b)$ with analogous bulk values. Assume finite suprema and budgets $Z\ge Z_\infty$, $Z>Y$. For $0\le\theta\le1$,
$$X_\infty\le\theta Z_\infty+(1-\theta)Y_\infty\quad\Longrightarrow\quad
0\le (X-Y)/(Z-Y)\le\theta.$$

## Why it works

CHECKED. $X=X_\infty$ by minimization. $Y\ge Y_\infty$ by restriction. The finite slack is bulk slack plus $(1-\theta)(Y-Y_\infty)+\theta(Z-Z_\infty)$.

PROVED application. On a bounded convex region in dimensions 1–3 take even functions on position and uniform $S^2$ with square-integrable function, streaming derivative and flux-weighted boundary trace. Use energy $\int(|s\cdot\nabla v|^2/\sigma+\sigma|v|^2)$ plus boundary $\int |s\cdot\nu||v|^2$, constant $\sigma>0$. The whole-space energy omits the boundary. Each escaping ray costs $|v(0)|^2+\int_0^\infty |v'+\sigma v|^2/\sigma$, attained by exponential decay. The flux Jacobian gives exactly the boundary term. Restricting even spherical harmonics through degree $N$ preserves the degree.

## Limits

ARGUED. A reentering ray couples two ends. Periodic boundaries have no free exterior. I did not verify the numerical extremum of the Fourier symbol.

## Tried on

- Yang–Mills (2026-12-26) ARGUED · Worth testing on the quadratic response of a Wilson block after retaining its boundary fields. Compare the exact Schur complement with the proposed coarse form on a single transverse Fourier mode. Reject if an adverse boundary remainder grows like the number of boundary sites. Even success needs nonabelian input and control of the determinant and nonlinear terms. Open.
- Yang-Mills mass gap (2026-12-29), row 2756, gpt-6.3-astra max, four sessions, author only, not checked. Worked out on the Wilson field, one trial. Restricted the observed form to a larger band and computed its energy. Outcome: FAILED directly, §13.1. Restriction gives a neighboring Hessian term, with no estimate on the size outside the band. Numbers in brackets are equations of the [write-up](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/astra63-toolkit-chains.md).
