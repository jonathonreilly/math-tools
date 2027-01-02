---
name: Recovering the equality set of four translates
does: Extract the largest subset doubling exactly under prescribed shifts from a single multiplicity table.
use_when: Both rows and shifts forbid midpoints, including endpoints made equal by torsion.
kind: rigidity
field: Additive combinatorics
status: proved
checked: CHECKED the column deletion identities, grid parity argument and coset deletion bound. The full charge routing for distinct differences was not audited.
source: https://hexagonmath.org/2612.09683v1 §§2–6, especially Parallelograms and parity and Recovery in one round
found: 2026-12-29
---

## Statement

PROVED. Let $S,T$ be finite subsets of an abelian group, each satisfying $x+z=2y\Rightarrow x=y=z$ within that set. Put $n=|S|$, $\Delta=|S+T|-2n$. For $|T|\ge3$, $\Delta\ge0$ and each row $x+T$ can be assigned two representatives disjoint from all others. For $|T|\ge5$, $n\le7\Delta$.

For $|T|=4$, the greatest $R\subseteq S$ satisfying $|R+T|=2|R|$ is empty unless $T=t+\{0,a,b,a+b\}$ with $a,b\ne0$, $3a=3b=0$, $a\ne\pm b$. Outside that case $n\le5m_1\le20\Delta$ where $m_1$ counts sums represented once. In that case remove every row containing a uniquely represented sum simultaneously. The survivors are $R$, a union of crosses $z+\{\pm a,\pm b\}$ in separate cosets of $\langle a,b\rangle$. At most $\min(m_1,4\Delta)$ rows are lost.

## Why it works

For three shifts peel rows with at most one shared sum. In the residual graph a triple sum would require neighbors of all three rows, but any two candidate neighbors have a forbidden midpoint. A row with three shared sums forces a directed triangle of shift differences and then incompatible opposite doubles. The core therefore has two shared sums per row, each shared twice. Apply Hall to doubled rows in each subset.

CHECKED. Each single column deletion from four costs at most $\Delta$, counting each unique sum once. Counting entries also gives $m_1=2\Delta+m_3+2m_4$. For five shifts deleting pairs gives $4m_1+m_2\le10\Delta$, while $n+3\Delta\le2m_1+m_2$.

At equality each sum with four shifts is double. In the parallelogram case this makes every grid square even. Rectangle summation splits occupancy as the XOR of two binary sequences. Opposite repeated bits on the two axes produce four occupied corners, and reflecting through a corner forces a forbidden progression. The common repeated bit leaves one exceptional position per axis. Three consecutive repeated bits are impossible, forcing order three. Each occupied coset has at most four rows by the three-shift bound, so discarding a positive-excess coset costs at most four. For distinct differences the paper routes directed cycles through forks to unique sums with load at most five.

## Limits

Allowing nontrivial equal endpoints breaks the claim in exponent two. The one-pass rule requires first testing the shift shape.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED. Direct application to the SU(2) center fails since doubling identifies its two elements.
- Cap set problem (2026-12-29) · In elementary abelian 3-groups near equality forces cross fibers over a cap in the quotient. A possible induction requires finding four shifts of such small expansion. Open.
