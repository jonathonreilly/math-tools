---
name: Power gain from one favorable ratio per window
does: Turn an indirect sum over competing scales into a uniform power separation of two rates.
use_when: The scale that improves the ratio can depend on the starting radius.
kind: multiscale
field: Planar random-cluster models
status: proved
checked: CHECKED the dyadic maximum and all losses at adaptive joins (assistant)
source: https://hexagonmath.org/pdf/2612.07482v1 Lemma 8.7, steps 1–3, p. 71
found: 2026-12-26
---

## Statement

PROVED in the source for a mixing rate and two-arm probability. CHECKED sufficient form. Let $m,\pi>0$ on $r_0\le r\le R$, both one on the diagonal. Assume for $r\le u\le R$ that $m(r,R)\le C m(r,u)m(u,R)$ and $\pi(r,R)\ge C^{-1}\pi(r,u)\pi(u,R)$ with $C\ge1$. Let $Q=m/\pi$ be bounded by $B_M$ on $R/r\le M$ for each fixed $M$. Suppose for every large $M=2^j$ and all $r\ge r_*(M)$ a nonnegative $A$ satisfies
$$A(r,Mr)\ge c M^{-a},\qquad m(r,Mr)\le C' M^{-b},\qquad
A(r,Mr)\le C'(j+2)m(r,Mr)\max_{0\le i\le j}Q(r,2^ir)^{-1},$$
where $b>a$ and $c,C'>0$ are fixed. Then for one such $M$ and $R\ge r\ge r_*(M)$,
$$Q(r,R)\le 2B_M(r/R)^{\log_M 2}.$$

## Why it works

CHECKED. Choose $M$ with $c M^{b-a}/((C')^2(j+2))>2C^2$. The maximum forces a step of ratio in $[2,M]$ with $Q<(2C^2)^{-1}$. While $Mr\le R$, take such a step. The composition costs at most $C^2$ per join. The number of steps is greater than $\log_M(R/r)-1$ except for an immaterial endpoint equality. Bound the last segment by $B_M$. In the source $a=1-K+\epsilon,\ b=K$ with $K>1/2$.

## Limits

The lower estimate on the sum is decisive. If the exponents agree, $Q=1$ is possible. A threshold depending on $M$ is allowed since $M$ is fixed before iteration. I did not audit the input estimates on the electric field.

## Tried on

- Yang–Mills mass gap (2026-12-26) · ARGUED · Open. Try this on nested spatial influence estimates only after proving a composition bound for the same boundary spaces and a strict exponent difference. If a weak abelian model meets the same assumptions, the conclusion cannot alone imply a mass gap. Power decay in radius also needs an additional argument for physical-time exponential decay.
