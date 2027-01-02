---
name: Removing a pinned direction in an inverse Hessian estimate
does: Bound a logarithmic gradient in its own Hessian metric and deduce a positive concavity exponent.
use_when: Differentiation at the maximum of a corrected score forces one matrix eigenvalue.
kind: bound
field: Elliptic PDE
status: proved
checked: Codex rederived the matrix identity, remaining variance inequality and collar constants.
source: https://arxiv.org/pdf/2612.36118v1 pp. 3–6, Lemmas 2.1–2.2, Proposition 2.3 and Theorem 1.1
found: 2026-12-28
---

## Statement

PROVED · On a bounded open convex domain of diameter $D$ in $\mathbb R^n$, let $u$ be the positive first Dirichlet eigenfunction of $-\Delta$, eigenvalue $\lambda$, maximum one. Then $u^p$ is concave for
$$0<p\le[(3+4/\pi^2)\lambda D^2]^{-1}.$$
On a smooth uniformly convex domain put $\phi=-\log u$, $g=\nabla\phi$, $H=\nabla^2\phi$, $Q=g^TH^{-1}g$. The interior estimate is $Q\le2\phi+3(\lambda D^2/\pi^2-1)$.

## Why it works

CITED · $H\ge\pi^2 I/D^2$ by Andrews–Clutterbuck. CHECKED · Put $v=H^{-1}g$, $s=|g|^2$, $A=H-D_vH$, $L=\Delta-2g\cdot\nabla$. Differentiate $\Delta\phi=\lambda+s$ to get $Lg=0$, $LH=2H^2$. Differentiating $Hv=g$ gives $LQ=2\operatorname{tr}(AH^{-1}A)-2s\ge-6\lambda$ since $\operatorname{tr}A=\lambda-s$ and $\operatorname{tr}H=\lambda+s$.

At an interior maximum of $Q-2\phi$ with $g\ne0$, stationarity gives $(D_vH)v=0$. Thus $H^{-1/2}AH^{-1/2}$ has eigenvalue one along $H^{1/2}v$, carrying $H$-weight $d=s/Q$. The eigenvalues weighted by diagonal entries of $H$ have moments of orders zero, one and two equal to $\lambda+s,\lambda-s,\le\lambda$ respectively. Subtract $d$ from each before applying Cauchy–Schwarz. This gives $(\lambda-d-s)^2\le(\lambda-d+s)(\lambda-d)$, hence $s\le3(\lambda-d)$. Use $d\ge\pi^2/D^2$. At $g=0$ the score vanishes.

The boundary limit $Q\to1$ follows by taking the normal Schur complement. On $\phi>(n+1)/2$, $L(Q-3\lambda|x-x_*|^2)\ge0$ since $g\cdot(x-x_*)\ge\phi$ at displacement from the maximizer of $u$. On the inner edge $Q\le4\lambda D^2/\pi^2$ using $\lambda D^2\ge n\pi^2$. Apply the maximum principle, then $H-pgg^T\ge0$ iff $pQ\le1$.

## Limits

The paper passes to arbitrary convex domains by smooth approximation. I did not independently verify spectral convergence there. The exponent costs $\lambda D^2$ and already deteriorates with dimension.

## Tried on

- ARGUED · Yang–Mills (2026-12-28) — Failed as a global Wilson ground-state comparison. A smooth function with uniformly positive Hessian on a closed configuration manifold would have positive integrated Laplacian. A patch argument would need independent boundary and dimension control.
