---
name: Directional score tensorization
does: Get an L1 Poincaré bound dimension-free on independent powers from integrated directional scores.
use_when: Gradient norms grow when one sums all coordinate variances.
kind: bound
field: Functional analysis
status: proved
checked: none
source: 2612.30314 [Jinshi Fu and Li Gao, Theorems 2.1, 2.2, 2.5 and Proposition 2.4](https://arxiv.org/pdf/2612.30314#page=3) [2026-12-21 L270–281](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-21-astra63.md#L270-L281)
found: 2026-12-21
---

## Statement

Let a symmetric ergodic Markov semigroup with invariant probability have positive differentiable kernels $k_t$, gradient $D$ with generator $-D^*D$, differentiation under the integral and the Dirichlet pairing identity on smooth tests. Set $\xi_t=D_xk_t/k_t$ and $C=\int_0^\infty\operatorname{ess\,sup}_x\|\int\xi_t\otimes\xi_t\,k_t(x,y)d\mu(y)\|_{\rm op}^{1/2}dt<\infty$. On every finite independent power, $\|f-Ef\|_1\le C E|Df|$ with the product gradient for tests in the form domain.

## Why it works

Integrate the derivative of the pairing with a smoothed bounded dual test. Move one derivative to each side. Cauchy–Schwarz in each direction controls the smoothed gradient. Product scores are centered in each factor, making their covariance block diagonal.

## Limits

A shared score produces cross terms. For varying conditional factors integrate the pointwise largest block bound. Removing conditioning also differentiates the exterior law.

## Tried on

- Yang–Mills mass gap (2026-12-21): Open locally inside a parallel redraw. The full integral costs at least $\pi/(2\sqrt\gamma)$ for generator gap $\gamma$ in the source setting. Small-time bounds alone do not suffice.
