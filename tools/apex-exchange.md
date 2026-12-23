---
name: Reciprocal reweighting of common-apex moments
does: Bounds a fractional moment of extension counts even for highly irregular hosts.
use_when: Three overlapping pair constraints share a witness and sampling an edge biases the selected base.
kind: counting
field: Extremal hypergraphs
status: proved
checked: CHECKED the exchange, normalization and collision budget by hand.
source: https://hexagonmath.org/2612.05742v1 §§1–2, fractional moment theorem and exchange
found: 2026-12-22
---

## Statement

PROVED. In a simple 5-uniform hypergraph on $n\ge1$ vertices put $M=120|E|$, $p=M/n^5$. Take a base consisting of three vertices $x,y,z$ with a different private pair appended to each of $xy,xz,yz$, forming three four-sets. For maps $f$ of the nine vertices let $d(f)$ count vertices completing all three images to edges. Let $d_0=d$, and $d_1=d$ on injections and zero otherwise. For $j=0,1$ and $\beta\ge3/2$,
$$\sum_f d_j(f)^\beta\ge n^9[n(p-84j/n)_+^3]^\beta.$$

## Why it works

PROVED. Use ordered edges. Write $L(x,y,P)$ for the completion count of the four entries, $D(a,x,y)$ for the number of completing ordered pairs $P$, $B(x,y)=\sum_P L(x,y,P)$. Put $u=(L/B)^{1/3}$ (zero for zero denominator), $U$ the product on the three base pairs, $W=\sum U d_j$. Then $\sum U^3\le n^3$.

CHECKED. Let $X=M-84jn^4>0$ or the conclusion is trivial. For an edge $(a,x,y,z,w)$ take rows $(xy,zw),(xz,yw),(yz,xw)$ with budgets $k=j,3j,5j$. In each let $C$ minimize the total $u$ over completions of the triple starting with $a$ avoiding a set of at most $k$ vertices. Sequential choice gives weighted extension sum $S(a,x,y,z)\ge\prod C$. Charge
$$A=(B/n+2X/n^3)/(3D),\qquad J=Du/C$$
with $J=0$ for a displayed completion meeting that minimizing set. Across edges these sum to at most $(M+2X)/3$ and $M$ per row by summing over completions. There are at most $2kn^4$ misses per row.

On a clean edge the seven factors $n^7S/(X^2L(a,x,y,z))$ and the three $A,J$ pairs have product at least $L(x,y,z,w)/L(a,x,y,z)$ by AM–GM on $B/n,X/n^3,X/n^3$. Swap $a,w$ to invert it. The fourteen factors sum to at least fourteen unless either order misses. Hence $7M\le n^7W/X^2+4M+2X+252jn^4$, giving $W\ge X^3/n^7$. Hölder gives $W^3\le n^3(\sum d_j^{3/2})^2$. Use power means.

## Limits

ARGUED. Requires the same four-set count in all rows and an involution preserving the sample. No claim below the endpoint. I did not check the base exponent or replay formal files.

## Tried on

- Yang–Mills (2026-12-22). ARGUED, untested. For a swap of replicated cuts, check whether the measure is preserved and the bias inverts before applying AM–GM. An extra seam weight growing with area kills this comparison. It gives a lower bound, so the quantity to target would be purity.
- Sidorenko's conjecture (2026-12-22). ARGUED, open. Look for configurations where all biased degrees collapse to one ratio on an edge orbit.
