---
name: Separating a stopping rule by reciprocal binomial weights
does: Split a stopped multiplicative sum into independent bilinear coefficients with a polynomial number of outer indices.
use_when: A crossing factor would otherwise impose an ordering or a mutual coprimality constraint on two coefficient lists.
kind: counting
field: Analytic number theory
status: proved
checked: CHECKED by Codex by counting all labeled choices and testing overlap on a repeated factor.
source: https://github.com/openai/math/blob/25d68c071b/preprints/An-unconditional-first-moment-for-cubic-Gauss-sums-September-25-2026/paper.pdf §5, crossing factors and bin multiplicities
found: 2026-12-26
---

## Statement

**PROVED, abstracted.** Work in a free commutative monoid on primes. Let $K$ have finite support and vanish on nonsquarefree products. Consider $\sum_{r,m,u}v(r)q(m)w(u)K(rmu)$ over all triples, where the weights on $r,u$ are arbitrary, and $q$ on squarefree $m$ is the product of its prime weights, zero outside the eligible primes, with $q(1)=1$. No extra cutoff on $m$ is allowed. Assign each eligible prime one of $J$ ordered bins and a common multiplier $s_j>1$ per bin. Start from $R(r)>0$ below $Z$ and stop on first reaching $Z$ by processing the factors of $m$ in bin order. Write $S(d)$ for the product of the surrogate multipliers of $d$. Suppose at most $M$ eligible factors occur on support.

For the stopped part sum over $j,k\ge1,l\ge0$ with $j\le J$, $k+l\le M$. Form
- $\beta_{jk}(b)$ by summing $v(r)q(d)$ over $rd=b$, $d$ only in bins $\le j$ with exactly $k$ factors in bin $j$, and $R(r)S(d)/s_j<Z\le R(r)S(d)$.
- $\alpha_{jl}(a)$ by summing $q(e)w(u)$ over $eu=a$, $e$ only in bins $\ge j$ with exactly $l$ in bin $j$.

The answer is $\sum_{j,k,l}\binom{k+l}{k}^{-1}\sum_{a,b}\alpha_{jl}(a)\beta_{jk}(b)K(ab)$. Any original joint envelope must be in $K$, and individual restrictions on $r,u$ stay with their own sums.

## Why it works

**CHECKED.** For each squarefree product, earlier bins must be on the selected side and later ones on the other. The final bin admits precisely $\binom{k+l}k$ choices. All give the same surrogate crossing and the same product weight. Recombination adds only overlaps killed by $K$. Even a previous threshold failure can be retained if its entire prefix is on the selected side. There are only $O(JM^2)$ outer indices. The other bin occupancies stay inside the coefficients.

## Limits

Equal bin multipliers are essential. If the true factors lie within a ratio $1+\delta$ of the surrogate, the location in true product can drift by $(1+\delta)^M$. With $K(p^2)\ne0$, taking $d=e=p$ can create spurious weight even when $q(p^2)=0$. The individual arithmetic coefficient bounds in the application were not rechecked.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, failed for an unrestricted surface expansion. Two coincident fundamental SU(2) insertions admit a singlet, so overlaps need not vanish.
- Twin prime conjecture (2026-12-26) — ARGUED, untested as a decomposition only. Check whether the shifted prime weight kills overlaps before attempting a Type II estimate. No parity barrier is removed.
