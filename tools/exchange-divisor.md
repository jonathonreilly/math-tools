---
name: Recovering a Laurent exchange from a volume form
does: Recognize the exchange polynomial of a mutable coordinate and test Laurent regularity by divisibility.
use_when: A factorial algebra has a torus chart and a simple Jacobian zero along each mutable prime.
kind: algebraic
field: Algebraic geometry and representation theory
status: proved
checked: CHECKED by scan author by rederiving the valuation and testing the chart x,xy+1 in a polynomial ring.
source: https://arxiv.org/pdf/2612.40444v1 Lemma 2.2 pp. 8–9
found: 2026-12-26
---

## Statement

PROVED. Let $R$ be a factorial domain over a field $K$ of characteristic zero. Let $z=(x_1,\dots,x_r,f_1,\dots,f_c)$ be algebraically independent pairwise nonassociate prime elements with $R[(\prod z_j)^{-1}]=K[z_j^{\pm1}]$. Suppose each local ring at $(z_j)$ is that of a prime divisor on a smooth $K$-variety and the top form $\bigwedge dz_j$ has order one at each $x_i$ and zero at each $f_a$, measured against a local volume form. For each $x=x_i$ contract $(x)$ after inverting the other coordinates to $B=K[z_j^{\pm1}:z_j\ne x]$. This gives $(F_i)$ with a unique up to scalar irreducible polynomial representative free of coordinate factors. A Laurent expression belongs to $R$ iff it has no negative frozen powers and for each $i$ its coefficient of $x_i^{-j}$ is divisible by $F_i^j$ for all $j>0$ in the other mutable Laurent and frozen polynomial variables.

## Why it works

PROVED. At a center of codimension $d$ on $B[x]$, differentiating $d$ parameters divisible by $x$ costs order at least $d-1$ because only one differential can contribute $dx$. Codimension one gives the same DVR and order zero. Thus a mutable center has codimension two, with parameters $x,F_i$. Writing $F_i=x^m u$ gives $dx\wedge dF_i=x^m dx\wedge du$, forcing $m=1$ and a transcendental residue of $u$ over the center's field in characteristic zero. Consequently $\operatorname{ord}_x\sum b_jx^j=\min_j(j+\operatorname{ord}_{F_i}b_j)$ since distinct lowest terms have distinct powers of that residue. Factoriality excludes other poles.

CHECKED. In $K[x,y]$ use $z=(x,xy+1)$ with second variable frozen. The wedge is $x\,dx\wedge dy$, exchange is $z_2-1$, and $(z_2-1)/x=y$. A bare $1/x$ fails the test.

## Limits

Higher order does not force this valuation. CITED in the paper, the LP starfish theorem identifies this intersection with the full upper Laurent phenomenon algebra. No verification here of all affine seeds, mode shortening or representation-theoretic consequences.

## Tried on

- Yang–Mills (2026-12-26), ARGUED. No pressure application seen. Divisibility in a character chart supplies no bound on its integration measure.
