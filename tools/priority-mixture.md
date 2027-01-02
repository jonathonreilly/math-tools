---
name: An endogenous inverse-rate mixture
does: Construct a priority process with an inverse-time waiting window but vanishing delayed mass.
use_when: A fitted mixture of lifetimes is being interpreted as fixed heterogeneity.
kind: counterexample
field: Queueing theory
status: proved
checked: CHECKED stationarity by summing the finite balance equation and evaluated the limiting integral.
source: https://arxiv.org/pdf/2612.37166v1 p. 2, Eqs. (2)–(5)
found: 2026-12-28
---

## Statement

PROVED for the ideal two-atom queue. Rank $M\ge2$ traps from deepest to shallowest. Given one survivor, load a uniformly chosen empty trap. With probability $0<p<1$ remove the shallower occupant, otherwise a uniformly random occupant. Set $q=(1-p)/2$, $b_j=Mq+(j-1)p$, $\lambda_j=q+p(j-1)/(M-1)$. At stationarity the survivor law and a new arrival's lifetime (loading cycle included) are
$$r_j=\frac{Mq(1-q)}{b_j b_{j+1}},\qquad
\Pr(\tau=k)=\sum_{j=1}^M r_j\lambda_j^2(1-\lambda_j)^{k-2}\quad(k\ge2).$$
As $M\to\infty$ at fixed $p$ this becomes $\frac{1-p^2}{4p}\frac{(1-q)^{k-1}-q^{k-1}}{k-1}$. The remaining mass is at one.

## Why it works

CHECKED. Telescope the difference $1/b_j-1/b_{j+1}$ to normalize. Balance at $j$ reads $(M-1)r_j\lambda_j=q\sum_{i<j}r_i+(1-q)\sum_{i>j}r_i$, satisfied by the same telescoping. Thus arrivals surviving their first cycle at $j$ have mass $r_j\lambda_j$. They face a constant removal probability thereafter. The limit integrates $(1-\lambda)^{k-2}$ from $q$ to $1-q$ with prefactor $q(1-q)/p$. Equivalently the weights on geometric laws vary as $1/\lambda$.

## Limits

The inverse-time window $1\ll k\ll1/q$ does not imply a broad distribution of order-one weight. The delayed fraction $q(1-q)\log((1-q)/q)/p$ tends to zero. I did not check the optical estimates or simulations.

## Tried on

- Yang–Mills mass gap (2026-12-28) — ARGUED. No direct use seen. A finite apparent decay window alone would not fix the spectral threshold.
