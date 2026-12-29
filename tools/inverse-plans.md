---
name: Prescribing a stationary transport law by two Laplace transforms
does: Constructs the input and target jointly so local stability reduces to a Hessian sign for a ratio.
use_when: Two entropic plans must have equal conditional means and ordered covariances at selected sites.
kind: counterexample
field: Optimal transport
status: proved
checked: CHECKED by Codex — checked the marginal equations, Gibbs ratios and the Hessian criterion.
source: https://hexagonmath.org/2612.09622v1 §5, construction of the two optimal plans
found: 2026-12-28
---

## Statement

PROVED. Take $\epsilon>0$, a nonzero positive measure $\sigma=\sum_i\sigma_i\delta_{x_i}$ on finitely many distinct sites with positive masses, and nonzero positive $\beta$ satisfying $\int e^{\lambda |y|^2}d\beta<\infty$ for some $\lambda>0$. Define $G(x)=\int e^{x\cdot y/\epsilon}d\sigma(y)$ and $F$ similarly for $\beta$. Set
$$s_i=\sigma_i G(x_i)/\sum_j\sigma_jG(x_j),\quad s=\sum_i s_i\delta_{x_i},\quad
dp(y)=\sum_i s_i e^{x_i\cdot y/\epsilon}d\beta(y)/F(x_i).$$
For the coupling maximizing mean inner product minus $\epsilon$ times entropy relative to independent marginals, the conditional mean for $(s,p)$ minus that for $(s,s)$ extends to $V=\epsilon\nabla\log(F/G)$. If $F/G$ has nondegenerate local maxima at all sites, $s$ is stationary and the frozen-law derivative $DV$ is strictly negative definite there.

## Why it works

CHECKED. Couple $\sigma$ to itself with factor $e^{x\cdot y/\epsilon}$ divided by the common normalization. The cross rows have laws $e^{x_i\cdot y/\epsilon}d\beta/F(x_i)$. Both density ratios relative to products have log equal to the scaled inner product plus one potential per variable, which proves optimality by subtracting relative entropies. Differentiation gives the two means. The heights of the maxima may differ.

## Limits

The construction chooses its own target. Frozen derivatives alone do not control displacement of all sites. I did not verify the full cubature or attraction argument for smooth initial laws.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. No direct use. Designing the reference marginal would change the fixed Wilson model.
