---
name: Quadratic certificate for multistage minimizing movements
does: Turn comparison with the previous stage into a finite matrix test for unconditional energy decay.
use_when: All stages minimize against different affine predictors in one fixed metric and energy.
kind: decay-and-gaps
field: Variational time discretization
status: proved
checked: CHECKED by Codex by direct telescoping and exact minors for the three-stage example
source: https://arxiv.org/pdf/2612.40934 §§5.1–5.4, Theorem 5.1 and Example 1
found: 2026-12-26
---

## Statement

PROVED in the fixed dissipation metric, CHECKED Hilbert formulation. In a real Hilbert space take $u_0$ of finite energy $E$. For $i=1,\ldots,r$ set $z_i=\sum_{0\le j<i}\beta_{ij}u_j$ with real row sum one, $\alpha_i,\tau>0$. Suppose each $u_i$ minimizes $E(u)+\|u-z_i\|^2/(2\alpha_i\tau)$ on a set containing $u_{i-1}$. Set $x_i=u_i-u_0$, $x_0=0$, $b_i=\sum_{1\le j<i}\beta_{ij}x_j$. Define the scalar quadratic form
$$q(x)=\sum_{i=1}^r\frac{(x_i-b_i)^2-(x_{i-1}-b_i)^2}{2\alpha_i}.$$
If $q(x)\ge\lambda\sum_i x_i^2$ for scalars with $\lambda>0$, then $E(u_r)\le E(u_0)-(\lambda/\tau)\sum_i\|x_i\|^2$.

## Why it works

CHECKED. Evaluate each minimum at the preceding iterate. The two squared norms give exactly one row difference, and energies telescope. Apply the scalar test in an orthonormal basis of the span of the increments. For $\alpha_i=2/9$, $\beta_{21}=3/2$, $\beta_{31}=-1/24$, $\beta_{32}=17/12$ with zeroth entries completing each row, the matrix of $4q/9$ has diagonal $(3,17/6,1)$ and upper entries $(-37/24,1/24,-17/12)$ in row order. Leading minors are $3,3527/576,161/576$.

PROVED application. With constant mobility and periodic or no-flux boundaries minimize the squared flux with prescribed divergence by the gradient Poisson solution. Use the resulting inverse-Laplacian norm for mean-zero conserved increments.

## Limits

ARGUED. Row sums alone imply neither order nor stability. Changing the energy or mobility between stages breaks the displayed telescope. I did not verify the higher-order numerical tableaux.

## Tried on

- Yang–Mills (2026-12-26) ARGUED · No direct use. Dissipation in a chosen time integrator controls neither transfer-matrix multiplicities nor physical Euclidean time.
