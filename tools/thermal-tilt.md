---
name: Removing Gaussian thermal spread at nonlinear entropy cost
does: Average a variational pressure over Gaussian drift without inflating its deterministic upper bound.
use_when: A random linear reward comes paired with a compensating quadratic and the optimizer sees the randomness.
kind: comparison
field: Kinetic theory
status: proved
checked: Codex checked the Gaussian exponent and the exact optimizing slope.
source: https://hexagonmath.org/2612.06693v1 §5 two-dimensional heating and minimax identity
found: 2026-12-26
---

## Statement

PROVED in the threshold proof. On a probability space let $A$ be bounded real, $b>0$, $u\in\mathbb R$, $Z\sim N(0,1/b)$. Define
$$P(f)=\sup_{p\ge0,\int p=1}\{\int pf-D(p)-D(p)^2/2\},\qquad D(p)=\int p\log p.$$
Then $\mathbb E P(b[(u+Z)A-A^2/2])\le P(buA)$.

## Why it works

CHECKED. For bounded $f$, $P(f)=\inf_{\lambda\ge1}\{\lambda\log\int e^{f/\lambda}+(\lambda-1)^2/2\}$. The tangent bound on the entropy penalty becomes exact at $p_\lambda\propto e^{f/\lambda}$ with $\lambda=1+D(p_\lambda)$. The derivative of $D(p_\lambda)$ is $-\operatorname{Var}_{p_\lambda}(f)/\lambda^3$, giving a unique solution. Fix this slope for the deterministic input before averaging. Jensen through the logarithm and Gaussian integration leave the extra exponent $bA^2(\lambda^{-2}-\lambda^{-1})/2\le0$.

## Limits

The optimizer can depend on the Gaussian, the bounding slope cannot. With no compensating quadratic, $u=0$ and nonconstant $A$ allow a strictly positive average by tilting away from the constant density. The plasma conservation laws are separate inputs.

## Tried on

- Yang–Mills (2026-12-26) — CHECKED for conditional integration. For any bounded random reward $Y(x)$ on the auxiliary probability space and deterministic bounded $f$, put $\Lambda(x)=\log\mathbb E e^{Y(x)}$, with expectation over the randomness at fixed $x$. Then $\mathbb E P(f+Y-\Lambda)\le P(f)$ by the same tangent since $\mathbb E e^{Y/\lambda}\le e^{\Lambda/\lambda}$. Apply conditionally given the exterior of Wilson links no two of which meet one plaquette. Take $Y(x)=\sum_i v_i(x)\cdot(U_i-\mathbb E[U_i\mid{\rm ext}])$ with exterior-measurable bounded coefficients. In the notation of [rotated-staples](rotated-staples.md), the sum $\sum_i H'(r_i)|v_i(x)|^2/(2r_i)$ dominates $\Lambda$ and may replace it. The pointwise moment estimate has **no strict improvement** even on a noncommuting rotation. Take $h=r\,\mathbf i$ and rotate to $h'=r\,\mathbf j$ by conjugation with $(1+\mathbf k)/\sqrt2$. Then $v=h'-h$ gives exact equality. ARGUED, open for a pressure comparison. Test whether a proposed saving survives this equality case and the sum over the whole boundary. The tangent bound also works for abelian laws.
