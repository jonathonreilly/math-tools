---
name: Balancing white-noise truncation against Ritz projection
does: Gives an almost half-order maximum-norm error for a stochastic heat convolution on nonuniform meshes.
use_when: Projecting a cylindrical forcing costs a divergent norm before parabolic smoothing.
kind: multiscale
field: Numerical stochastic PDE
status: proved
checked: CHECKED by Codex the cancellation and exponent budget, taking the uniform convolution and projection estimates as inputs.
source: https://arxiv.org/pdf/2612.40973v1 §4.1 and Lemmas 4.5–4.11, especially (4.34)–(4.38), pp. 15–18
found: 2026-12-26
---

## Statement

**PROVED.** Let $A=-\partial_x^2$ with zero Dirichlet boundary on $(0,1)$, $W$ cylindrical Brownian motion on $L^2(0,1)$ (independent standard Brownian coefficients in the orthonormal sine basis). On continuous piecewise linears vanishing at the ends use a partition of maximum length $0<h\le1$ and minimum length at least $h/\kappa$, the $L^2$ projection $P_h$, and $(A_hv,w)=(v',w')$. Couple both integrals with the same noise. For finite $T>0$, $2\le p<\infty$ and $\epsilon>0$,
$$
\left\|\sup_{0\le t\le T}\left\|
\int_0^t(e^{-(t-s)A}-e^{-(t-s)A_h}P_h)\,dW_s
\right\|_\infty\right\|_{L^p(\Omega)}
\le C_{T,p,\epsilon,\kappa}h^{1/2-\epsilon}.
$$

## Why it works

**CHECKED.** Reduce to $\epsilon<1/2$. Write $G,G_h$ for the two convolutions, superscript $N$ for keeping the first $\lfloor h^{-1}\rfloor$ modes. Work in $X^{s,q}$ with norm $\|A^{s/2}\cdot\|_q$ (completion for negative $s$), and its discrete counterpart. Take $q>8/\epsilon$, $\rho=2/q$, so $X^{\rho,q}$ embeds into the sup norm. Low noise costs $O(h^{-1/2})$ in the Gaussian square function. The tail at order $\beta=-1+\rho+\epsilon/2$ costs $O((\sum_{j>N}j^{2\beta})^{1/2})=O(h^{1/2-\rho-\epsilon/2})$. Stochastic smoothing gains strictly less than one derivative, enough on both tails. Projection of $G^N$ from order $1-\epsilon/2$ to $\rho$ pays the same net power.

For $e=G_h^N-P_hG^N$ the stochastic increments cancel exactly. With the energy projection $R_h$, $A_hR_h=P_h A$, hence $e'+A_he=-A_h(P_h-R_h)G^N$, $e(0)=0$. Use deterministic smoothing from order $\rho+\epsilon/4-2$ to $\rho$ in time $L^b$, $b>\max(p,8/\epsilon)$. Projection consistency costs $h^{1-\rho-\epsilon/4}$ times the order-one space norm in $L^b$ time, of size $O(h^{-1/2})$ by stochastic maximal regularity. Both net powers exceed $1/2-\epsilon$.

## Limits

**CITED** inputs include maximal regularity. I did not reprove the paper's discrete calculus or its nonlinear and time discretization estimates. Uniformity in $\kappa,T$ or at $\epsilon=0$ is unavailable. The split only analyzes the error, it does not truncate the scheme.

## Tried on

- ARGUED · Yang–Mills (2026-12-26) — Failed for direct four-dimensional white noise. Even the free heat convolution has point variance with ultraviolet sum comparable on a torus to $\sum_{k\ne0}|k|^{-2}$, divergent in four dimensions. A renormalized negative-norm estimate would have a different target.
