---
name: Harmonic selection of projective anchors
does: Find coordinates in which quartic coefficient tests distinguish projective configurations with two marked points.
use_when: Direct symmetrization cancels and many coefficients of an orbit polynomial may vanish.
kind: algebraic
field: Invariant theory
status: proved
checked: CHECKED by Codex by checking the harmonic sum, the gap count and the scaling recursion.
source: https://arxiv.org/pdf/2612.40990v1 — §2, Lemmas 2.3 and 2.5–2.7, Theorem 2.4
found: 2026-12-26
---

## Statement

PROVED. For $r\ge3$ distinct complex projective lines in $\mathbb C^2$ choose nonzero representatives. For ordered anchors $a,b$ let
$$ Q_{ab}=\prod_{v\ne a,b}([a,v]X+[b,v]Y)=\sum_{j=0}^{r-2}q_j X^{r-2-j}Y^j,\qquad [u,v]=\det(u,v). $$
There is a pair with inclusion-maximal support $U=\{j:q_j\ne0\}$ among these pairs, containing $0,1$, in which every $j\ge2$ in $U$ is a sum of four smaller members, allowing zeros and repetition. Every inequivalent pair in the same list can be excluded by a test nonzero at this pair, of degree at most four and equal index weight in each monomial. Equivalence means $q'_j=cw^j q_j$ for nonzero $c,w$.

## Why it works

Fix $a$, include all $v\ne a$ in the product and vary the second anchor. Coefficient $j$ is homogeneous of degree $j$ in that anchor and nonzero at $a$. At $b$ it equals $[a,b]q_j$, so at most $j$ choices miss it. Average the missing weight $\sum_{j\ge1,\ j\notin U}^{r-2}1/j$ to get at most $(r-2)/(r-1)$. Enlarge support while possible.

CHECKED. If a prefix of length $t$ has $c$ hits, $t\ge3c+1$ would cost at least $\sum_{i=c+1}^{3c+1}1/i\ge1$. The sum begins at 1 and its increment is nonnegative by convexity of reciprocals. Thus every prefix has density at least $1/3$. In each gap translate this prefix estimate by its preceding hit, using 0 for the initial gap. Then $U+U$ covers at least $c+(t-c)/3\ge5t/9$ positions. Reflect about $j/2$ in $[1,j-1]$ to find the decomposition. For equal support compare $q_jq_0^3/\prod_{i=1}^4 q_{u_i}$ for one decomposition per $j$. Equality forces geometric rescaling by induction from 0 and 1. Otherwise clear denominators against the competing value. A missing reference index gives a linear test.

## Limits

The maximality comparison concerns this finite list. Quartic degree is in coefficients, costing up to $8(r-2)$ vector degrees per excluded pair. Characteristic zero matters in the specialization. The separate computer classification of octavics was not replayed.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED, no direct use. Invariant separation of a finite set of projective directions gives no estimate on the sum of Wilson representation weights. First test would be a uniform bound on the direction count as the cutoff is removed.
