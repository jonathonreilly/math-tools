---
name: Recovering repeated scales from logarithmic layers
does: Recover positive projected nodes and then their distinct weights with multiplicity by two successive Hankel tests.
use_when: Only a one-variable germ is visible and several factors share a dilation.
kind: algebraic
field: Inverse kinetics
status: proved
checked: Degree filtration, positive Hankel stopping and index budget by Codex
source: https://github.com/wwLoverZP/math-drafts-ai-assisted/blob/29f9e10e53fa6648b5ef15b8de694bb1c08bccd2/02_MS02/MS02.pdf pp. 6–9, Theorems 4 and 6, equations (7)–(15)
found: 2026-12-26
---

## Statement

PROVED. Fix $0<\delta<1$, $r=1-\delta$, $I(x)=\int_0^x u^{-\delta}\exp(\delta u\log(u/(1-u)))du$ and $X=I^{-1}$. For a nonempty finite list $a_i>0$, $0<e_i\le1$, set $c_i=(ra_i)^{1/r}$, $L=-\log w$, $B(t)=X(t^r/r)$. In
$$-\sum_i\log(1-e_i B(c_iw))\sim\sum_{m\ge1} w^m Q_m(L),\qquad \deg Q_m\le m-1,$$
the full polynomials through $N=\max(2d+1,d+2s)$ determine the list among all finite positive lists. Here $d$ counts distinct $c$ and $s$ is the largest number of distinct capacities at one $c$. Neither is needed in advance.

## Why it works

Write $B(t)=tG(t,-t\log t)$ by analytic implicit inversion of
$$G^r A(tG,vG-tG\log G)=1,\quad A(x,y)=r\int_0^1u^{r-1}e^{\delta(-uy+xu\log u-xu\log(1-xu))}du.$$
The derivative in $G$ at $(t,v,G)=(0,0,1)$ is $r$. For $F(v)=G(0,v)$ one has $F(v)=U(\delta v)$, where $U(0)=1$ and $U'=U^2\sum_{j\ge0}(vU)^j/\prod_{i=1}^{j+1}(r+i)$ in its own argument. Thus every coefficient is positive.

Put $S_b(c)=\sum_{i:c_i=c} e_i^b$. Subtract all known layers $\sum_{\ell<b,c} S_\ell(c)B(cw)^\ell/\ell$ in full. CHECKED. The residual coefficient of $w^m L^{m-b}$ for $m\ge b$ equals
$$\frac{[v^{m-b}]F(v)^b}{b}\sum_c c^m S_b(c).$$
Higher powers cannot reach that log degree. At $b=1$ divide out the multiplier. For moments $u_j=\sum w_i x_i^j$ the first singular $(u_{1+i+j})_{0\le i,j\le D}$ locates $D$ distinct nodes by its kernel polynomial, since its quadratic form is $\sum w_i x_i P(x_i)^2$. At each later $b$ use $m=b,\ldots,b+d-1$ to invert a scaled Vandermonde. Apply the same stopping rule to $S_b(c)$, ending by $b=2s+1$. Recover $a=c^r/r$.

## Limits

Strictly positive nodes and weights are essential. The highest log coefficients alone merge capacities. The test needs exact expansion coefficients, not an arbitrary grid or noisy nearly singular matrices. I did not check the uniform remainder estimates in all parameter ranges.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Open as a falsification test on positive transfer powers. A finite Hankel rank premise predicts exact singularity. A single additional distinct positive eigenvalue restores full rank at the proposed stopping order. No bounded-rank premise is supplied by the Wilson model.
