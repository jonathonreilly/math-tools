---
name: Cyclotomic factor selection for polynomial pairing
does: Inject two localized number-ring entries into one by sacrificing the root orders nearest to the archimedean data.
use_when: One polynomial must work across bounded field degrees and permits restrictions on the inverted primes.
kind: construction
field: Number theory
status: proved
checked: Codex by hand, height comparison, dyadic loss and final contradiction
source: https://hexagonmath.org/2612.08141v1 §4 theorem on polynomial pairing for bounded degree
found: 2026-12-26
---

## Statement

PROVED. Fix $n\ge1$, odd $b>0$ with more than $n$ divisors, and odd $\ell>1$ with all prime factors $>\max(3,n+1)$. For every subset $J$ of the divisors of $\ell$ containing 1 and of size at most $n+1$, require $\sum_{j\mid\ell,\,j\notin J}\varphi(j)\ge6b$. Take $A=2^a>n,\ A\ge16\log_2(4b\ell)$, $m=Ab$. For $[K:\mathbb Q]\le n$, invert any set $S$ of prime ideals away from 3 with norms $Q$ satisfying $v_2(Q-1)\le a,\ (\ell,Q(Q-1))=1$. On $\mathcal O_{K,S}^2$ the map
$$
 (x,y)\mapsto ((1+3x)^m+(1+3y)^m)^\ell+(1+3y)^m
$$
is injective.

## Why it works

PROVED. For two inputs write $u_i=1+3x_i,v_i=1+3y_i,W_i=u_i^m+v_i^m$. Use product-formula absolute values weighted by local degrees divided by field degree. Over infinity and $S$, multiply the local maxima of each pair to get $H_i$, of all four to get $H$, and of the two $W_i$ to get $M$. A collision with equal outer powers is trivial by the root-of-unity degree bound and reduction modulo 3. Otherwise $3\le2H$.

CHECKED. For each pair keep a factor $\Phi_{2j}(u_i^A,v_i^A)$, $j\mid b$, of order never nearest to the normalized ratio at any infinite place. Root spacing gives at worst $b^{-1}$ per linear factor in the weighted product. Odd inverted primes lose nothing by the order condition. At a dyadic place normalize by the larger entry and let $t$ be the ratio. If the normalized sum vanishes in the residue field, $t^b\equiv1$ there since the $A$-power map is bijective. Squaring increases a positive order $j$ of the difference from 1 to at least $\min(2j,j+v(2))$. Since $A>n\ge v(2)$, the normalized sum $t^{Ab}+1$ then has order exactly $v(2)$. The global loss is at most 2. The complementary factor is an S-integer. Hence $H_i^A\le2bM$. Comparing the locally larger pair and bounding the other sum by twice its scale gives $H^m\le2M(H_1H_2)^m$, so $H^A\le8b^2M^3$.

For the outer difference omit order 1 and every nearest order. Remaining degree $R\ge6b$ gives $(M/\ell)^R\le2H^m$ by the same spacing argument and the second residue condition. Thus $H^{A/2}\le(4b\ell)^3$, contradicting $H\ge3/2$.

## Limits

Requires a spare order simultaneously at all embeddings. The exponents can be very large. No injection on all of $\mathbb Q^2$ follows. I did not verify the density computation.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No use seen. Products over all arithmetic places pay for cancellations here.
- Polynomial injection from the rational plane into the rationals (2026-12-26) · ARGUED. The first obstacle is the finite-place estimate when the support restrictions are removed.
