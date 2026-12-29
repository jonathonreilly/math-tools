---
name: Clipping a conservative Gaussian flux by solving its divergence equation
does: Replaces a quadratic nearest-neighbor flux by a bounded one while keeping exact Gaussian invariance.
use_when: Pointwise truncation would break the telescoping stationary current.
kind: construction
field: Stochastic lattice equations
status: proved
checked: CHECKED by Codex — differentiated the integral including equal arguments and checked the order condition.
source: https://hexagonmath.org/2612.09626v1 §10, bounded flux and comparison
found: 2026-12-28
---

## Statement

PROVED. For $R>0$ define $A(0)=0$, $A'(z)=1/3-\min(z^2,R^2)$. Put $s=(u+v)/2$, $d=(u-v)/2$ and
$$B(u,v)=-\int_{|d|}^\infty e^{d^2-r^2}[A(s+r)-A(s-r)]\,dr.$$
Then $|B|\le1+R^2$, both first partials have modulus at most $R$, and
$$(\partial_u-\partial_v)B-(u-v)B=A(u)-A(v).$$
On a periodic grid of at least three sites the vector $b_j=B(x_j,x_{j+1})-B(x_{j-1},x_j)$ is tangent to $\sum x_j=0$ with zero divergence relative to its standard Gaussian law.

## Why it works

CHECKED. The partial difference is $\partial_d$. Differentiating the lower endpoint gives the required odd difference, also zero at $d=0$. Set $t=r^2-d^2$ and average $-A'(s+y\sqrt{d^2+t})$ over uniform $y\in[-1,1]$ and exponential $t$ of mean one. Each argument derivative is nonnegative with average $1/2$, so Lipschitz constant $2R$ for $A'$ gives the stated bound. Sum the identity around the grid. Ambient divergence equals hyperplane divergence since the components sum to zero identically.

## Limits

With slopes $(H_{j+1}-H_j)/\sqrt h$ and height flux scaled by $1/h$, off-diagonal losses are at most $Rh^{-3/2}$. Neighbor diffusion $\nu h^{-2}$ covers them only under $R\sqrt h\le\nu$ for this argument. The uncut flux is $(u^2+uv+v^2)/3$. I did not audit the stochastic limit.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. No direct use. A weighted divergence equation on a compact group needs compatibility with Haar measure and plaquette interactions, and there is no supplied height order.
