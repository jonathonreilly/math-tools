---
name: Tail cancellation between adjacent spectral cutoffs
does: Order successive threshold contacts by subtracting two moments with identical rescaled ultraviolet tails.
use_when: Separate derivative estimates for adjacent cutoffs lose an unbounded high-frequency factor.
kind: multiscale
field: Dissipative active scalars
status: proved
checked: CHECKED the weight ratios, compact difference and accumulated quotient loss by hand.
source: https://hexagonmath.org/2612.08256v1 Successive contacts at smaller cutoffs, two moments and order of contacts
found: 2026-12-26
---

## Statement

PROVED mechanism. Let $N=2^J$, $M_i=N2^{-i}$, $r=|k|$ for nonzero $k\in\mathbb Z^2$, $P>0$, and
$$h_i=P^{-2}\sum_k w_{M_i}(r)|a_k|^2,\qquad w_M(r)=\min(r,M)^5/\max(r,M).$$
Suppose the sums can be differentiated in a reverse time $z$ and
$$h_i'=2P^{-2}\sum_k(r/N)^\beta w_{M_i}(r)|a_k|^2+F_i,\quad
|F_i|\le A_i h_i,\quad A_i\ge A_{i+1}\ge0,\quad 0<\beta<1.$$
Then $D_i=h_{i+1}-h_i/32\ge0$ contains only $r<M_i$, and
$$D_i'\le2^{1-i\beta}D_i+A_i(h_{i+1}+h_i/32).$$
If $h_i\le B_i$, $B_{i+1}\ge B_i/2>0$, and $D_i\le\epsilon_i B_i$ with $\epsilon_i<15/32$, the next level is strictly below its barrier. At contact $h_i=B_i$, for nonnegative $y_{i+1}\ge y_i/32$ the quotient $y_{i+1}/h_{i+1}$ retains at least $e^{-32\epsilon_i}y_i/h_i$.

## Why it works

CHECKED. The next-to-current weight ratio is 2 below $M_i/2$, $(M_i/r)^6/32$ in the middle, and $1/32$ from $M_i$ up. Subtract before bounding the positive reverse-time dissipation. At contact divide by $B_i/32+D_i$ and use $1+x\le e^x$. Successive switches lose at most the factor $\exp(32\sum\epsilon_i)$, besides any time evolution. The paper freezes the running maximum of each difference once the larger cutoff is dropped. Geometrically smoothing the observed shell sizes keeps adjacent barriers comparable.

## Limits

A bound on the sum of normalized maxima and a mechanism forcing the next contact are still necessary. The paper gets these from triad flux and smoothing inequalities, which I did not fully verify. Its finite-endpoint result is conditional on loss of smoothness. A comparable but nonidentical high tail leaves an uncontrolled term.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED worth testing on moments of **one** normalized transfer spectrum. At energy $E$ try $w_M(E)$ on adjacent scales. First test finiteness of the $1/E$ tail with multiplicity. Even a heat spectrum with polynomial counting exponent at least one can fail it. Heat-weight the common measure first, then require a summable error for changing volume. Unproved. The cancellation alone also works for U(1).
- Supercritical SQG regularity (2026-12-26) — PROVED use in the source to force a weighted floor at a hypothetical terminal time. It does not put mass in every separate shell.
