---
name: Expansion on a heavy induced subgraph from one threshold
does: Extract a definite mass with a weighted Poincaré inequality from one large-set contact condition.
use_when: All disjoint heavy pairs touch, but smaller cuts may have vanishing conductance.
kind: decay-and-gaps
field: Measured expansion and operator algebras
status: proved
checked: Codex checked halving charges, trimming and the spectral normalization. See the separate Lean arithmetic check in coverage.
source: Hexagon 2612.05918v1 [Proposition 11.1, (11.1)–(11.2), pp. 14–15](https://hexagonmath.org/pdf/2612.05918v1#page=14)
found: 2026-12-22
---

## Statement

PROVED. On a finite or countable simple graph of degree at most $D\ge1$ take probability masses $m_x$. For a fixed $0<a<1/2$, assume every two disjoint sets of mass at least $a$ have an edge between them. Put
$$t=(1-2a)/4,\quad L=1+\lceil\log_2(1/t)\rceil,\quad h=t/(2L).$$
There is a finite induced subgraph $U$ of positive atoms with $m(U)\ge t$ on which edge weights $c_{xy}=\min(m_x,m_y)$ satisfy
$$c(S,U\setminus S)\ge h\,m(S)\quad(0<m(S)\le m(U)/2).$$
On $\ell^2(U,m)$ the Laplacian with form $\sum_{\{x,y\}}c_{xy}|f_x-f_y|^2$ has norm at most $2D$ and gap at least $h^2/(2D)$ off constants. In counting measure the normalized kernel vector has squared entries $m_x/m(U)$.

## Why it works

Start on finitely many positive atoms of mass $\ge1-t$. Split any piece of mass at least $t$ that fails the inequality at a violating cut. Charge the smaller side. Each charged vertex sees its parent mass at least halve between charges, hence pays at most $L$ times. Total cut weight is at most $hL=t/2$.

CHECKED. If all pieces finish below $t$, collect pieces up to first mass $\ge a+t$. The total is below $a+2t$ so the other side has at least $1-t-a-2t=a+t$. Remove one lighter endpoint per crossing edge. The union costs at most the cut weight, leaving two forbidden heavy sets. On the surviving good piece apply the cut bound to level sets of the square of each part about a median. Cauchy–Schwarz and $\sum_y c_{xy}\le Dm_x$ give the stated gap.

## Limits

There need be no gap on the whole graph. An isolated atom of mass below $a$ beside a clique passes the contact test. At $a=1/2$ an odd number of equal atoms may pass vacuously. Mere existence of edges does not bound the conductances of a different kernel. I did not check the continuous crossed-product implementation.

## Tried on

- **Yang–Mills (2026-12-22)** ARGUED, priority test, core alone failed. On gauge-invariant block states test contact at fixed mass and compare the physical kernel with the minimum-mass edge weights. A weakly coupled residue can carry a slow mode even if the core expands. See coverage for a connected two-sector countertest and the missing return estimate.
