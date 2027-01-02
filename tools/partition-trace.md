---
name: An integral root-partition trace without factorials
does: Detect nonzero quotient classes by pairing with complementary degrees over arbitrary characteristic.
use_when: A symmetric sum over root assignments should survive when the characteristic divides a permutation count.
kind: algebraic
field: Commutative algebra
status: proved
checked: CHECKED the alternating divisibility and isolation of one assignment for disjoint intervals. Binary perfection and split injectivity are paper results.
source: https://hexagonmath.org/2612.09676v1 §§4–5, trace, binary pairing and detection propositions
found: 2026-12-29
---

## Statement

PROVED. Use independent polynomials $f_i$ of positive degrees $m_i$ with generic coefficients over a nonzero unital commutative ring. Put $d=\sum m_i$, $s\ge1$ integral, $D_i=s+d-1-m_i$. In block degree $D$ evaluate $H(E)$ at $f_i=\prod_{r\in E_i}(T-z_r)$ for labeled partitions of $[d]$ into sizes $m_i$. Then
$$\mathcal T(H)=\sum_E\frac{H(E)}{\prod_{i<j}\prod_{r\in E_i,t\in E_j}(z_t-z_r)}$$
is an integral symmetric polynomial of individual degrees at most $s-1$, annihilating the degree-$D$ part of $\sum_{\varnothing\ne W}c(\prod_{i\in W} f_i)^{s+d-\sum_{i\in W}m_i}$, where $c$ denotes coefficient ideal. In degree $a$ with $0\le a_i\le D_i$ and disjoint intervals $[a_i,a_i+m_i]$, $H\mapsto(K\mapsto\mathcal T(HK))$ on that whole degree is split injective for $K$ of degree $D-a$. For overlapping intervals the paper proves the same on the span of [interval histories](content-intervals.md) ending inside $[0,s+d-1]$.

## Why it works

CHECKED. Multiply by the full Vandermonde over the integers. The numerator alternates and is divisible by each pair difference. Its individual degree is at most $D_i+m_i-1$ for a variable in block $i$. Divide before reducing characteristic. Grouping partitions by the union of roots of $W$ removes the selected product coefficients and leaves degree $d_W-1-m_i$ on $W$, too low for its Vandermonde.

For disjoint intervals order blocks from the left. For a target assignment $E^*$ use independent parameters $t_r$ and include in $K$ all $f_i(t_r)$ for $r\in E_j^*$ with $j>i$. Fill out its multidegree with leading coefficients, possible since $D_i-a_i\ge\sum_{j>i}m_j$. Substituting $z=t$ kills every other partition at the first wrong block. Monic specialization is injective on a fixed homogeneous degree by independence of elementary symmetric functions. The paper descends fieldwise detection by integral splitting and handles overlapping blocks using the smallest merger start and the perfect binary pairing.

## Limits

Do not evaluate the displayed fractions at colliding roots. Use the integral polynomial. The top degree and complementary multiplier are essential.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED. No clear application to Wilson integration. Haar characters are constrained and the charge sector is not a free root assignment.
