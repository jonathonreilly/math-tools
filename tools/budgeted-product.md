---
name: Product sandwiches with a shared observation budget
does: Control relative error of a joint rare event from graded polynomial bounds on its blocks.
use_when: The cost limit covers a sum of levels and a separate high level per block would exceed it.
kind: bound
field: Sieve theory and marginal problems
status: proved
checked: Codex checked the stopping expansion, the cost and the constant by hand
source: https://hexagonmath.org/2612.05870v1 §6, A product lemma with only a total budget, first display after the hypotheses
found: 2026-12-22
---

## Statement

PROVED. Let $\pi=\bigotimes_{i=1}^m\pi_i$ be a reference on disjoint finite binary blocks, $m\ge1$. Coordinate prices are positive. Polynomial cost is the largest sum of prices in a monomial support. Let $\mu$ agree with $\pi$ on all marginals costing at most $\sum D_i+Kd$, $D_i\ge0,d>0,K\in\mathbb N_0$. For block indicators $I_i$ of means $a_i>0$ suppose
\[
 P^-_{ij}\le I_i\le P^+_{ij},\quad
 \mathrm{cost}(P^\pm_{ij})\le D_i+jd,\quad
 E_{\pi_i}W_{ij}/a_i\le 2 C e^{g_i-\lambda j}
\]
for integers $0\le j\le K$, with $W=P^+-P^-$, $C\ge1,\lambda>0,g_i\ge0$ and $E_{\pi_i}W_{i0}/a_i\le2C$. Then
\[
 \left|\frac{E_\mu\prod I_i}{\prod a_i}-1\right|
 \le 2m {K+m\choose m}(4C+2)^m
          e^{\sum g_i+\lambda m-\lambda K}.
\]

## Why it works

CHECKED. With $k$ units left, expand the next indicator into $P^+_0$, differences $P^+_j-P^+_{j-1}$ up to $k$, and a remainder bounded in modulus by $W_k$. Recurse with $k-j$ on the differences and $k$ on the initial term. At the first remainder stop. Bound all earlier differences by $W_j+W_{j-1}$ and later indicators by $P^+_0$. This positive product spends exactly the allowed extra level, so even under $\mu$ its mean factors. Completed terms cancel between laws. A positive increment costs at most $4C e^{g_i+\lambda-\lambda j}$ in relative mean, a zero level at most $1+2C$. Stars and bars bounds the number of prefixes per stop by the displayed binomial. Two laws give the factor two.

## Limits

The loss grows exponentially in the block count. Approximate matching needs coefficient control on the completed branches as well. I did not check the asymptotic sieve applications.

## Tried on

- Yang–Mills (2026-12-22). ARGUED · Untested. Try on character probes of separated slabs conditional on a shared boundary. Reject if conditional Fourier coefficients at even the cheapest cross-block supports differ from their product, or if the number of blocks grows with the cutoff. Exact matching would be a substantial extra input.
