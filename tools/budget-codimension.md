---
name: Selecting original equations by factorial component weights
does: Retain a controlled fraction of codimension with a prescribed number of bounded-degree equations.
use_when: Generic linear combinations are forbidden and cutting one component may create many others.
kind: algebraic
field: Algebraic geometry
status: proved
checked: Codex checked interpolation, the factorial potential and the end inequality by hand
source: https://arxiv.org/pdf/2612.35562v1 §5, pp. 11–12, Theorem 5.1 and Lemma 5.2
found: 2026-12-26
---

## Statement

PROVED. Given $m\ge1$ homogeneous forms of positive degrees at most integer $D\ge2$ in $n\ge1$ variables over any field (zero forms allowed), let $h(I)$ be the codimension of their common zeros for indices $I$ over the algebraic closure. If $g=h([m])>0$, every integer budget $B\ge1$ admits at most $B$ original indices with $h(I)>gB/[D(g+B)]$.

## Why it works

CHECKED. If sets $R_j$ cover each index at least $N$ times, put $L=\lceil N/D\rceil$. Evaluate vector polynomial paths of degree $<L$ at distinct parameters. Requiring the $j$th value to satisfy $R_j$ leaves dimension at least $Ln-\sum h(R_j)$ by the dimension theorem, since maximal components of homogeneous loci meet the evaluation subspace at zero. Every composed form has degree $\le D(L-1)<N$, so vanishes identically. First $L$ evaluations give dimension at most $L(n-g)$. Thus $\sum h(R_j)\ge Lg$. Repeating sets proves the rational weighted version.

Track components of codimension $e\le K=\lfloor gB/[D(g+B)]\rfloor$ with mass $\deg(V)w_e$, $w_e=g^{K-e}/(K-e)!$. If $K=0$ take one nonzero form. Apply the weighted inequality to the sets of equations vanishing on each tracked component. Some equation leaves intact mass at most $\sum_V a_V De/g$ where $a_V$ is its mass. For each proper cut Bézout bounds the sum of child degrees by $D\deg V$, with codimension up by one. Even charging this for every parent gives total multiplier at most $De/g+D w_{e+1}/w_e=DK/g=\rho$ (put $w_{K+1}=0$). After $B$ cuts mass is at most $\rho^{B-K}(D\mathrm e)^K<1$ since $B/K\ge D/(1-\rho)$ and $\log(1/\rho)\ge2(1-\rho)/(1+\rho)$. Every survivor costs at least one.

## Limits

CITED dimension and degree inequalities. Inhomogeneous components can miss the evaluation subspace. Even for $xy,xz,yz$ every pair cuts by only one, while all three cut by two. Exact preservation would be a stronger claim.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Untested for pruning algebraic flatness tests. First check homogeneity and real small-ball control after complexification. Even $x^2$ and $x$ have the same zero set but different sublevel costs, killing a codimension-only pressure argument.
