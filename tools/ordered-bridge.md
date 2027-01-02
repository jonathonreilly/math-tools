---
name: Detecting ordered polynomial kernels on a pinned bridge
does: Turn one nonzero coefficient of a time-ordered path expansion into a uniform positive-probability signal.
use_when: Conditioning fixes both endpoints and cancellations between different orderings are a concern.
kind: concentration
field: Stochastic PDE
status: proved
checked: CHECKED the ordered bump recovery and compactness argument.
source: https://arxiv.org/pdf/2612.36305v1#page=29 PDF pp. 29–32, §4, bridge lemma, polynomial detection and coefficient bound
found: 2026-12-28
---

## Statement

**PROVED.** Fix positive integers $d,h,M$ and $K<\infty$, $K\ge0$. Let $B^\kappa(t)=W(t)-tW(1)+t\kappa$ for standard $d$-dimensional Brownian motion and $|\kappa|\le K$. For $y:[0,1]\to\mathbb R^d$ continuous take
$$P(y)=A_0+\sum_{j=1}^M\sum_{i\in[d]^j}\int_{1>t_1>\cdots>t_j>0} A_i(t)\prod_{\ell=1}^j y_{i_\ell}(t_\ell)\,dt.$$
The kernels are $\mathbb R^h$-valued polynomials of degree at most $M-j$. Let $L$ be the maximum norm of $A_0$ and all kernel derivatives at zero through that degree, including order zero. Some $c=c(d,h,M,K)>0$ gives $\Pr(\|P(B^\kappa)\|\ge cL)\ge c$.

## Why it works

**CHECKED.** Full support of Wiener measure (CITED) passes to the bridge by continuous pinning. Almost sure vanishing would give vanishing on all pinned paths. Choose a longest nonzero word and an interior ordered tuple where its kernel is nonzero. Add unit-integral continuous bumps with separate parameters in those coordinate directions to the straight path, on disjoint ordered time intervals. Differentiate once in every parameter. The simplex permits just one permutation even for repeated coordinates. Shrink intervals to recover the kernel value. This contradiction gives a strictly positive minimum of $E[\min(1,\|P(B^\kappa)\|)]$ on $L=1,|\kappa|\le K$ by compactness. Half the minimum works for $c$.

## Limits

These are ordinary time integrals, not stochastic iterated integrals. The constant may deteriorate with degree and dimension. No check of the full viscous remainder or stationary argument.

## Tried on

- Yang–Mills (2026-12-28). ARGUED · Worth testing on a fixed physical block. Look for an ordered mixed derivative of a transported plaquette that isolates a Lie bracket and survives the chosen gauge-invariant observation. It vanishes for U(1). Kill the approach if tracing kills that coefficient, the number of tested modes grows with the cutoff, or the remainder is as large as the signal. CHECKED in [a quaternion model](word-chart.md) that a single trace loses the infinitesimal bracket, while the trace of the commutator has a fourth-order signal. Detecting a coefficient with positive probability alone gives no density bound.
