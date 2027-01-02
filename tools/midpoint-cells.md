---
name: Coupling density bounds by cells of small exchange cost
does: Bound the squared density integral of a coupling by counting cells in pair space with a one-sided exchange bound.
use_when: Row and column factors are unknown but cancel from every four-point ratio.
kind: bound
field: Entropic optimal transport
status: proved
checked: CHECKED by Codex by integrating over a partner pair, deriving the quadratic identity and checking a transfer-kernel application.
source: https://arxiv.org/pdf/2612.36049v1 Appendix B, Lemma B.1, pp. 22–23
found: 2026-12-26
---

## Statement

PROVED. Let $\pi=\rho(P\otimes Q)$ be a coupling of probability laws $P,Q$. Suppose on a measurable set $E$ of pairs,
$$\rho(x,y)\rho(z,t)\le e^\delta\rho(x,t)\rho(z,y)$$
for almost every pair of pairs in $E^2$ relative to $(P\otimes Q)^2$. Then $\pi(E)\rho(x,y)\le e^\delta$ almost everywhere on $E$ and $\int_E\rho^2\,d(P\otimes Q)\le e^\delta$. A countable cover gives the sum of the respective costs.

PROVED. For the optimal plan minimizing $\int\|x-y\|^p\,d\pi+\epsilon\,\mathrm{KL}(\pi\|P\otimes Q)$ on $[0,1]^d$, $p>0$, $0<\epsilon\le1$, this yields $\int\rho^2\,d(P\otimes Q)\le C_{d,p}\epsilon^{-d/\min(p,2)}$ for arbitrary marginals.

## Why it works

CHECKED. Integrate over the second pair in $E$ and enlarge only the crossed integral to the whole product. Its factors integrate to one. Integrate the result against $\pi$ on $E$. CITED. The optimal density has row and column scalings times the Gibbs factor. Thus only crossed cost minus direct cost matters. For $p\le1$ bound this by $2\|x-z\|^p$. Otherwise put $w=(x-y+z-t)/2$, $u=(x+y-z-t)/2$. Convexity bounds it by
$$H(w+u)+H(w-u)-2H(w),\qquad H(v)=\|v\|^p.$$
The gradient is Hölder of order $\min(p-1,1)$ on bounded sets. For $p=2$ the displayed bound is exactly $2\|u\|^2$. Cover the **midpoints** (first coordinates for $p\le1$) at mesh proportional to $\epsilon^{1/\min(p,2)}$ to use $\delta=1$.

## Limits

ARGUED. No gain from small cell probability alone. A fine partition in dimension proportional to the boundary volume is prohibitive. I did not check the statistical estimator built on the bound.

## Tried on

- **Yang–Mills (2026-12-26)** — CHECKED finite test, open estimate. For symmetric nonnegative $M$ with $\mathrm{Tr}(M^2)=1$, use the coupling with pointwise density $M(x,y)^2$ relative to the original product measure, marginal density $r$. After changing to the product of its marginals, let $L=\int \rho^2\,d(r\otimes r)$. Then $\langle\sqrt r,M\sqrt r\rangle=\int\rho^{-1/2}d\pi\ge L^{-1/2}$ by Jensen, so $\mathrm{Tr}(M^4)\ge L^{-2}$. Try $M$ proportional to the half-period transfer. Reject the unmodified multi-cell count immediately if its total price exceeds $e^{1/3000}$. The useful question is whether one can average the exchange estimate before charging for cells.
- **Averaged variant (2026-12-26)** — CHECKED. [Weighted exchange](weighted-exchange.md) does this with an independent four-slice moment and a data-dependent choice of weight. Its converse only uses the full normalized kernel to exhibit a witness.
