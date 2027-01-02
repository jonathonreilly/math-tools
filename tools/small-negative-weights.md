---
name: One-sided polynomial smoothing with arbitrarily little negative mass
does: Reproduce polynomial moments smoothly on a grid while keeping the signed average of uniformly positive matrices coercive.
use_when: High-order boundary smoothing creates negative weights and threatens a Gram matrix lower bound.
kind: comparison
field: Nonparametric statistics
status: proved
checked: CHECKED by Codex via Lagrange interpolation and a direct two-sided operator estimate.
source: https://arxiv.org/pdf/2612.36014v1 Appendix D, Lemmas D.1–D.2, pp. 53–57 and (51)–(54)
found: 2026-12-26
---

## Statement

PROVED. Fix an integer $m\ge1$ and $\epsilon>0$. On $\tau_i=(i-1)/(M-1)$, $1\le i\le M$, $M\ge2$, there are $H,C$ depending on $m,\epsilon$ such that for $H/M\le h\le1/3$ there are smooth weights $w_i(t)$ on $[0,1]$ supported where $|\tau_i-t|\le h$, with
$$\sum_i w_i(t)(\tau_i-t)^j=[j=0]\ (0\le j\le m),\qquad\sum_i(-w_i(t))_+\le\epsilon,$$
$$\max_i |w_i^{(j)}|\le C/(Mh^{1+j}),\quad \sum_i |w_i^{(j)}|^2\le C/(Mh^{1+2j})\quad(j=0,1).$$
CHECKED. If $aI\le G_i\le bI$ then $\sum_i w_iG_i\ge (a-\epsilon(b-a))I$ by separating signs.

## Why it works

PROVED. Fix $0<q_1<\cdots<q_m<1$. Add $q_0$ very close to zero. For extrapolation to zero the first Lagrange weight tends to one and every other weight is $O(q_0)$ since its numerator contains $q_0$. Replace the equally weighted atoms by narrow smooth unit bumps scaled by $1/(m+1)$, obtaining $K$. Put $r(u)=(1,u,\dots,u^m)^T$, $u_i=(\tau_i-t)/h$, $R=\sum_i K(u_i)r(u_i)r(u_i)^T$. Set $w_i=e_0^TR^{-1}r(u_i)K(u_i)$. Use forward windows up to $2/3$, reverse signs of $u_i$ for backward windows from $1/3$, and blend with a smooth partition on the overlap.

CHECKED. The matrix formula gives the moments exactly. At the atomic limit the invertible Vandermonde system forces the Lagrange weights. Fix nodes first, shrink bumps next, then use uniform translated Riemann sums for sufficiently large $Mh$. This order keeps the inverse of $R/(Mh)$ bounded and the negative mass small. One derivative costs $h^{-1}$, with only $O(Mh)$ active indices.

## Limits

ARGUED. No constants uniform as $\epsilon\downarrow0$ or $m$ grows. Individual empirical rank-one Grams need not have the population lower bound. I did not check the full minimax rates.

## Tried on

- **Yang–Mills (2026-12-26)** — ARGUED, untested for averaging identities at nearby couplings. A bound only on a signed average at mismatched couplings does not imply the required same-coupling estimate. Reject if the operator spread grows without a uniform compensating lower bound.
