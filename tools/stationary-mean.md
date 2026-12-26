---
name: A stationary momentum integral for a noisy mean
does: Represent a Gaussian perturbation of an expectation by integrating an observable along a coupled invariant flow.
use_when: A transport of measures gives a computable divergence primitive of the centered observable.
kind: comparison
field: Probability and sampling
status: proved
checked: Codex verified the matrix order, completeness assumptions and path identity.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Subpolynomial-query-complexity-for-well-conditioned-log-concave-sampling-September-26-2026/article.pdf §5, centering kernel and noisy mean
found: 2026-12-26
---

## Statement

PROVED in the smoothed model. CHECKED sufficient version. Let $\mu$ have smooth positive density proportional to $e^{-H}$ on $\mathbb R^d$. Let $M:\mathbb R^d\to\mathbb R^d$ be smooth, integrable and at most linearly growing, $u=\int M\,d\mu$. Suppose a smooth bounded matrix $K$ satisfies
$$\sum_j(-\partial_j K_{ij}+K_{ij}\partial_j H)=M_i-u_i.$$
Start independently $Y_0\sim\mu$, $G_0\sim N(0,I)$, and solve $\dot Y=-K(Y)^TG/s$, $\dot G=(M(Y)-u)/s$ for $s>0$. The joint law is stationary and $sG_0+\int_0^1M(Y_t)\,dt$ has law $N(u,s^2I)$.

## Why it works

PROVED. For an interpolation $\mu_r$ carried to $\mu$ by smooth diffeomorphisms $T_r$ to terminal time $b$, suppose $M_0=u$, $M_b=M$, and the derivative along the transport equals the row adjoint divergence of $U_r$ under $\mu_r$. With $T_b=I$ and differentiation, integration by parts and interchange of integrals justified, the primitive is
$$K(y)=\int_0^b (U_r DT_r^T)(T_r^{-1}y)\,dr.$$
Indeed differentiate the integral of $M_r(\phi\circ T_r)$ along the flow. The test is transported unchanged. Move the divergence onto it and apply the chain rule. Verify smoothness and boundedness separately.

CHECKED. The two weighted divergences of the coupled velocities divided by the product density are $\pm G\cdot(M-u)/s$. Linear growth gives completeness in both time directions. Integrating the second equation gives the output exactly as $u+sG_1$.

## Limits

The equation itself uses $u$ and an ideal initial sample. This is a comparison identity. Stationarity says nothing about independence of $G_1$ from $G_0$. I did not verify the recursive approximation error.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use. Setting $M$ to an action derivative would presuppose the mean needed in the pressure calculation. Test any implementation for a noncircular bounded primitive before treating it as an estimator.
