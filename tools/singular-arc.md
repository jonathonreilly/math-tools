---
name: Correction along a degenerating implicit chart
does: Turn a continuous approximate arc into exact simultaneous zeros while transporting additional constants.
use_when: One Jacobian minor is available away from the endpoint and residuals beat the loss of invertibility.
kind: local-to-global
field: Transcendence and real analytic geometry
status: proved
checked: CHECKED the radius, contraction constant, continuity and rank argument by hand
source: https://hexagonmath.org/2612.05839v1 §3.1 Lemma 3.2 PDF p. 20 (printed p. 17), use in Prop. 4.4
found: 2026-12-22
---

## Statement

PROVED. Use the max norm and induced multilinear norms. Let $0<\rho\le1/8$, $M\ge1$, $\gamma:[0,\rho]\to\mathbb R^n$ continuous and $G$ a $C^2$ map into $\mathbb R^h$ on an open neighbourhood with $G(\gamma(0))=0$. Choose $\ell$ components $F$ and a coordinate embedding $J:\mathbb R^\ell\to\mathbb R^n$. For $0<t\le\rho$ require
* $A_t=DF(\gamma(t))J$ invertible with $\|A_t^{-1}\|\le t^{-M}$ and $\|F(\gamma(t))\|\le t^{6M}$,
* the closed ball $B_t$ about $\gamma(t)$ of radius $t^{4M}$ in the domain, with $\|D^2 F\|\le t^{-M}$ there,
* $\operatorname{rank}DG\le\ell$ at every zero of **$F$** in its interior.

Then a continuous $\eta$ with the same initial point satisfies $G(\eta)=0$, $\eta(t)-\gamma(t)\in\mathrm{im}\,J$ and $\|\eta(t)-\gamma(t)\|\le2t^{-M}\|F(\gamma(t))\|$. Any $C^1$ scalar $f$ with $\operatorname{rank}D(G,f)\le\ell$ on those same zeros is constant along $\eta$.

## Why it works

On the correction ball iterate $v\mapsto v-A_t^{-1}F(\gamma(t)+Jv)$. Its derivative costs at most $t^{2M}$ and the first displacement at most $t^{5M}$. Uniform convergence gives continuity for positive $t$, and the error tends to zero. The selected block stays invertible. Locally every remaining differential kills the tangent space of the selected zero manifold. Thus the remaining functions are locally constant there, and connectedness transports their values without differentiating the original arc.

## Limits

CHECKED a weakened rank test fails. Take $G(x,y)=(x,y^2)$, $F=x$, $\gamma(t)=(0,t)$. Rank is one at all common zeros but the prescribed correction is zero. CITED coarse mixed Shimura comparison in the paper's later argument. I did not verify the nonstandard precision upgrade, extraction of effective exponents or Schanuel claim.

## Tried on

- Yang–Mills (2026-12-22). ARGUED. Untested for matching a family of effective couplings. Compute the first omitted operator's differential on a tangent vector fixing the matched observables. One nonzero value kills transport. The source applies this to exponential graph lifting and transcendence.
