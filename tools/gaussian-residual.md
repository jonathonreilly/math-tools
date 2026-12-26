---
name: Gaussian overlaps for the missing part of a projected generator
does: Evaluate the squared normal component of a diffusion vector field on a Gaussian mixture using only single-Gaussian moments.
use_when: A projection uses direct density L² and a local diagnostic of the discarded evolution is needed.
kind: bound
field: Nonlinear filtering
status: proved
checked: CHECKED the adjoint score and constrained least-squares identity by hand.
source: https://arxiv.org/pdf/2612.40325v1 §§3–4, Proposition 4, (39)–(43), pp. 13–15
found: 2026-12-26
---

## Statement

**PROVED.** Let $p=\sum_i\lambda_i q_i$ be a finite normalized Gaussian mixture on $\mathbb R^d$ with positive weights, distinct components and positive definite covariances $\Sigma_i$. Use independent smooth local coordinates for the full normalized mixture, with linearly independent density derivatives $t_l=\sum_i q_i b_{li}$ (each $b_{li}$ a polynomial of degree at most two). Let $L=f\cdot\nabla+\frac12 a:\nabla^2$ with symmetric nonnegative diffusion $a$, $f\in C^1$, $a\in C^2$ and all these functions and indicated derivatives of polynomial growth. Use Lebesgue $L^2$. Set $v_i=\Sigma_i^{-1}(x-\mu_i)$ and
\[
c_i=-\mathrm{div} f+\tfrac12\mathrm{div}\mathrm{div} a+
(f-\mathrm{div} a)\cdot v_i+\tfrac12 a:(v_iv_i^t-\Sigma_i^{-1}).
\]
For component lists $u,w$ put $[u,w]=\sum_{ij}\beta_{ij}\mathbb E_{ij}(u_i w_j)$, where $\beta_{ij}$ is the $N(\mu_j,\Sigma_i+\Sigma_j)$ density at $\mu_i$. The expectation has precision $S=\Sigma_i^{-1}+\Sigma_j^{-1}$ and mean $S^{-1}(\Sigma_i^{-1}\mu_i+\Sigma_j^{-1}\mu_j)$. With $y_i=\lambda_i c_i$, $G_{lm}=[b_l,b_m]$, $h_l=[b_l,y]$, the squared distance of $L^*p$ to the tangent is
\[
[y,y]-h^tG^{-1}h .
\]

## Why it works

**CHECKED.** Differentiating $q_i$ gives $-v_i q_i$. The two first derivatives of $a$ in the double divergence give exactly $-(\mathrm{div}a)\cdot v_i$. Thus $L^*q_i=q_i c_i$. Completing the square in $q_iq_j$ gives the stated expectation. Minimizing $[y-\sum_l x_lb_l,y-\sum_l x_lb_l]$ gives the subtraction. For a single normal under translation, $c_i$ is a mean score and the residual vanishes.

## Limits

Include only weight variations summing to zero. At component collisions $G$ may be singular. Polynomial coefficients give exact Gaussian moments. For general coefficients the quadrature is approximate. A small instantaneous residual gives no accumulated error bound without stability. I did not check the chart implementation or experiments.

## Tried on

- **ARGUED — Yang–Mills (2026-12-26).** No direct use. Even exact tangent closure of weak Gaussian modes would pass the abelian control. A missing compact-group sector cannot be bounded by this Euclidean residual.
