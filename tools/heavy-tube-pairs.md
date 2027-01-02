---
name: Heavy-tube deletion from a reverse fiber estimate
does: Bound bad pair mass at each planar scale by combining a reverse tube bound with a global incidence count.
use_when: The point set on one side is Frostman and the other is nonconcentrated only along retained fibers.
kind: multiscale
field: Geometric measure theory
status: proved
checked: Codex checked the exponent balance, separated-pair multiplicity and the small-set loss. Incidence theorem cited.
source: https://arxiv.org/pdf/2612.35959v1 §2 Thm. 2.1, Eqs. (2.2)–(2.8) and Remark 2.6, pp. 7–10
found: 2026-12-26
---

## Statement

PROVED in the planar argument, with the power version outlined in Remark 2.6. Let $\mu,\nu$ be probabilities on subsets $X,Y$ of the unit square at distance at least $c>0$, with $\nu(B(y,r))\le C r^t,\ 0<t\le2$. For Borel $A\subset X\times Y$ of positive product measure suppose every radius-$r$ line neighborhood $T$ through $y$ has $\mu(T\cap A^y)\le Kr^a,\ 0<a<1$, where $A^y=\{x:(x,y)\in A\}$. Fix $0<\sigma< b=\min(t,(a+t)/2,1)$. At dyadic width $\delta$, take a separated mesh of line parameters (slope and intercept on bounded slope charts, with axes interchanged as needed), one tube per cell, allowing a fixed constant enlargement. Call tubes with $\nu(T)\ge\delta^\sigma$ heavy. Then
$$
(\mu\times\nu)\big(A\cap\bigcup_{T\ {\rm heavy}}T\times T\big)\lesssim\delta^\kappa
$$
for some $\kappa(a,t,\sigma)>0$ and sufficiently small scales depending on $c,C,K,a,t,\sigma$ and the mesh constants. In particular one can retain positive mass and obtain the forward exponent $\sigma$ on all small scales.

## Why it works

CHECKED. Separated pairs meet only $O_c(1)$ common tubes per scale. If bad mass $p\ge\delta^\kappa$, ignore reverse tube masses below $\delta^2$ at total cost $O(\delta)$. Pigeonhole to mass $\sim\lambda$. On a set of $y$'s of mass $\gtrsim p/\log(1/\delta)$ choose $M\gtrsim p/(\lambda\log(1/\delta))$ tubes per pin. The reverse bound gives direction nonconcentration with loss $O(\log(1/\delta)/p)$, also sufficient for extracting a discrete $t$-set of pins.

CITED. The sharp Furstenberg bound in Thm. 2.4 forces at least $\gtrsim M\delta^{-b+\epsilon}$ distinct tubes if those losses stay below $\delta^{-\eta(a,t,\epsilon)}$. But $\sum_T\mu(T)\nu(T)\lesssim1$ and each selected tube costs $\ge\lambda\delta^\sigma$. Take $\epsilon=(b-\sigma)/2$ and $\kappa<\min(\eta,b-\sigma-\epsilon,1)$. This contradicts the lower bound on $p$. Sum the dyadic tail and cover arbitrary widths by comparable mesh tubes.

## Limits

One may enlarge and lower the threshold by fixed constants using the strict exponent margin. No endpoint or specified-pin guarantee. Unlike radial-upgrade, this step uses unequal exponents and globally heavy planar tubes. I did not check the higher-dimensional slicing transfer, in particular the treatment of null slices.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. Untested as an incidence estimate for exceptional holonomy pairs. First exhibit an analogue of bounded common-tube multiplicity. Near-coincident points already violate it without separation. No direct Wilson comparison.
- Pinned distances (2026-12-26). ARGUED. Use for angular pruning if the same pins retain enough radial mass. This alone cannot control distances.
