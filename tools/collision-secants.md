---
name: Ambient collision coordinates and generic norming samples
does: Obtain square-root inverse stability and a finite norming set for unordered pairs that may coincide.
use_when: The usual Jacobian loses antisymmetric directions when two two-parameter components merge.
kind: rigidity
field: Nonlinear inverse problems
status: proved
checked: Outer-product identity, ambient rank test and incidence dimensions by Codex
source: https://github.com/wwLoverZP/math-drafts-ai-assisted/blob/29f9e10e53fa6648b5ef15b8de694bb1c08bccd2/01_MS01/MS01.pdf pp. 3–10, R3, §§4.3–4.6 and R4
found: 2026-12-26
---

## Statement

PROVED for the following kernel. Put $I(x)=\int_0^x u^{-2/5}\exp[(2/5)u\log(u/(1-u))]\,du$, $Y=I(1)$, $X=I^{-1}$. Let $K=[a_-,a_+]\times[e_-,1]$ with $0<a_-<a_+$ and $0<e_-<1$. Let $J=[t_0,t_1]$ satisfy $0<t_0<t_1<Y/a_+$. For an unordered pair $\theta$ from $K$, repetitions allowed, set $S_\theta(t)=\prod_{(a,e)\in\theta}(1-eX(at))$. With $d$ the smaller maximal Euclidean mismatch over the two matchings,
$$d(\theta,\theta')\le C(K,J)\|S_\theta-S_{\theta'}\|_{\infty,J}^{1/2}.$$
On an open dense full-measure set of distinct nine-tuples in $\operatorname{int}(J)^9$ the entire difference norm is at most a grid-dependent constant times the largest sampled difference.

## Why it works

Write the pair as $c\pm(h,k)$ and lift the offset to $(u,v,w)=(h^2,hk,k^2)$. With $c=(a,e)$ and $x_\pm=X((a\pm h)t)$ the product equals
$$1-e(x_++x_-)+(e^2-w)x_+x_- -v(x_+-x_-)/h.$$
The even functions of $h$ extend in $u$ off the cone. Four derivative directions span $x,x^2,W,xW$ with $x=X(at)$ and $W=I/I'$. The fifth is separated at $x=1$ by order $-1/5$ for $e<1$ and $4/5$ for $e=1$, while $W$ has order $2/5$. CHECKED. Choosing signs with $\xi\cdot\xi'\ge0$ gives $\|\xi-\xi'\|^4\le2\|\xi\xi^t-\xi'\xi'^t\|_F^2$ by expansion. Rank gives a local linear inverse in lifted coordinates. Compactness and injectivity give the global estimate.

Limit normalized secants are secants or normalized derivatives in the regular and lifted charts. Their parameter dimensions are at most $8,4+3,2+4$. A nonzero analytic time function has finite-order zeros. On each multiplicity stratum differentiate one less time at each zero and solve locally for all sample times. Countably many images of dimension below nine are null. Compactness of the normalized closure then gives a positive norming constant.

## Limits

Nine is a generic sufficient size. Distinctness alone gives no conditioning constant. Symmetric splitting has order-two signal and prevents a better exponent on the full class. I did not check every off-diagonal endpoint case or the smaller-grid computer certificates.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Untested for separating two near-coincident fitted spectral components. First add a third component and check rank of the lifted model. Wilson transfer traces have no two-component restriction, so finite fits do not certify a gap.
