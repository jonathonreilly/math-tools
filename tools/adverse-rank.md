---
name: Plant rare spikes and restore the exact distribution
does: Constructs a bad rearrangement by superposing small tails and filling the unused distribution by rank.
use_when: A basis samples disjoint high-density bands from every point of a fixed observation cube.
kind: counterexample
field: Differentiation of integrals
status: proved
checked: Codex checked the band comparison, the independence of the hits, the rank argument including atoms and an endpoint example. The planar geometric approximation was not independently verified.
source: https://doi.org/10.5281/zenodo.25639955 §§9–10, especially Proposition 10.2, pp. 28–29.
found: 2026-12-28
---

## Statement

**PROVED step, stated with its geometric input.** Let $Q=(0,1)^d$, $d=1$ or $2$, $1<p<\infty$, $q=p/(p-1)$ and $t_a=2^{-\lceil aq\rceil}$. A family of measurable sets of finite positive volume is closed under translations and positive dilations. Suppose some dyadic cube $O\subset Q$ of side $1/8$ has this property. For every $x\in O$ and integer $m\ge1$ there is a member $R\subset Q$ containing $x$ with disjoint portions $R_a$, $0\le a<m$, such that
$$
|R_a|/|R|\ge c\,2^a(t_a-t_{a+1}),\qquad z_1\le t_a\quad(z\in R_a)
$$
for a uniform $c>0$. If $h\ge0$ is nonincreasing and integrable on $(0,1)$ but $\int_0^1 h(t)t^{-1/q}\,dt=\infty$, there is an equimeasurable $f$ on $Q$ whose averages over shrinking family members containing the observation point have infinite limsup almost everywhere on $Q$.

## Why it works

**CHECKED.** Extend $h$ by zero past one. At level $i\ge1$ use relative coordinates $x$ in each dyadic cube of side $2^{-3i}$ and put $v_i=h(2^i x_1)$. With $v=\sup_i v_i$ the distribution tail is dominated by that of $h$ because $\sum_i2^{-i}=1$. Grid boundaries are null. Hits in $O$ test disjoint triples of binary digits in each coordinate, so almost every point hits infinitely often.

At each hit dilate the assumed sets into the current cube. Their averages of $v$ dominate
$$
c\sum_{a<m}h(2^i t_a)2^a(t_a-t_{a+1}).
$$
For fixed $i$ this diverges with $m$. Indeed, on $[t_{a+1},t_a]$ the weighted integral of $h(2^it)t^{-1/q}$ is at most $p h(2^it_{a+1})t_a^{1/p}$, bounded by a constant times the **next** summand since $2\le t_a/t_{a+1}\le2^{\lceil q\rceil}$ and $2^a t_a^{1/q}\asymp1$. Its integral on $(0,1)$ is infinite after substitution. Choose an average exceeding $i$ at each hit.

Define
$$
U(z)=|\{w:v(w)>v(z)\}|+|\{w:v(w)=v(z),\ w_1<z_1\}|.
$$
Each positive-mass level set is split continuously by the first coordinate since hyperplanes are null. At a target rank $t$, take the decreasing quantile $y=v^*(t)$, count all mass above $y$ and exactly the needed part of the tie at $y$. This gives uniform $U$ and, by comparing all rational thresholds, $v=v^*(U)$ almost everywhere. Hence $f=h(U)\ge v$ almost everywhere and has the exact desired law.

## Limits

**CHECKED.** The construction only proves a lower obstruction. Upper estimates on the maximal operator require separate arguments. For a concrete input use $h(t)=t^{-1/p}/\log(e/t)$ near zero, continued constantly from a sufficiently small endpoint. Substituting $u=\log(e/t)$ gives a finite $p$-moment but infinite weighted integral.

## Tried on

- **ARGUED · Yang–Mills (2026-12-28), negative test only.** This separates tail information from joint geometry. To challenge a proof relying only on one-block histograms, try a measure-preserving rank rearrangement and check whether it preserves the Wilson conditional laws. Failure there makes it irrelevant to the actual measure.
- **ARGUED · Differentiation bases.** For variants of the halo question with extra geometric restrictions, the first concrete test is the disjoint-band condition inside one admissible member.
