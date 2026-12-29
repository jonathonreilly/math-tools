---
name: Two-color forest transform for bipartite cycles
does: Convert weighted Hamilton cycle inclusion terms into a bivariate forest polynomial and two gamma integrals.
use_when: The cost to complete paths depends on their parities and a symmetric logarithm is more tractable before completion.
kind: counting
field: Enumerative combinatorics
status: proved
checked: CHECKED by Codex. Derived the gamma coefficients by a beta integral, including the singular boundary.
source: https://hexagonmath.org/2612.09668v1 §3 path count and §7 polynomial, two colors and main integral.
found: 2026-12-28
---

## Statement

PROVED. In $K_{n,n}$, $n\ge2$, fix complex edge marks $b_f$. Sum over unlabelled edge subsets $S$ forming linear forests, including the empty set. Write $k=|S|$, $o,e$ for counts of odd and positive even paths and $a=n-(k+o)/2$. Form
\[
L(x,y)=\sum_S 2^e(xy)^{(k-o)/2}(x+y)^o\prod_{f\in S} b_f,\quad
A=n-\frac{x^2\partial_x-y^2\partial_y}{x-y}.
\]
For a uniform Hamilton cycle $C$,
\[
\sum_{S:a>0}\Pr(S\subset C)t^k\prod_{f\in S}b_f
=\tfrac1n\mathbb E[(AL)(t/G_1,t/G_2)]
\]
with independent shape $n$, rate one gamma variables. For $a=0$ the inclusion probability is $2(o-1)!/[n!(n-1)!]$. Add the full cycle terms separately when expanding a product over $C$.

## Why it works

CHECKED. The differential quotient counts degree in $xy$ holding $1/x+1/y$ fixed, hence $A$ multiplies by $a$. In the integral the remaining factors are $(g_1g_2)^{a-1}(g_1+g_2)^o$. Integrate the sum and its split to obtain
$2^e a!(a-1)!(2a+o-1)!/[(2a-1)!n!(n-1)!]$.
Contracting even paths leaves $a$ objects per side. Arrange alternately, choose their orientations and insert odd paths into successive gaps. This gives the same coefficient. For $a=0$ only cyclic order and common orientation remain.

## Limits

CHECKED. Apply $A$ before integrating to remove divergent moments. Symmetry removes the apparent pole at $x=y$. The paper's zero-free disk additionally needs analytic estimates on the logarithm, which I did not audit.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, no direct use. A four-valent branching surface already lacks the two alternating path colorings used here.
