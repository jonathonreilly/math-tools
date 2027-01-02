---
name: A convex integrality test by positive projections
does: Force integer parameters and many distinct supporting planes using six rational projections in one extra dimension.
use_when: In homogeneous coordinates a translation must be implemented using positive additions around a closed circuit.
kind: construction
field: Convex and projective geometry
status: proved
checked: Factorization, coefficient signs and facet test by Codex (hand check)
source: https://hexagonmath.org/2612.09527v1 §§2, 5, integer test and positive factorization
found: 2026-12-29
---

## Statement

PROVED. Put $v(t)=(t,t^2,1)^T$ and $A_s(x,y,w)=(x+sw,y+2sx+s^2w,w)$. If a convex cone $S\subseteq\{y\ge x\}$ contains $v(t)$ for $t\ge0$, and $v(u)\in S$ implies $v(u-1)\in S$ whenever $u\ge1$, then $t$ is an integer. If the step also sends relative neighborhoods in $S$ at $v(1),\ldots,v(t)$ into $S$, then for $t\ge2$ there are at least $t$ distinct facets.

## Why it works

CHECKED. The fractional part must satisfy $u^2\ge u$. Apply $A_{-j}$ locally at $v(j)$ to $v(j)+\epsilon X$ for $X\in S$ and $0\le j<t$. This gives $y-(2j+1)x+j(j+1)w\ge0$ on the whole cone. Equality on rays $j,j+1$ and three independent rays in the cone prove the facet count.

PROVED implementation. For $s=\pm1$ take rows $h_i$ of $M$ and columns $u_i$ of $W$,
$$M=\begin{pmatrix}3s&1&3\\5s&2&4\\2s&1&2\end{pmatrix},\qquad W=\begin{pmatrix}5s&-s&-3s\\-3&5&-3\\4&-4&4\end{pmatrix}.$$
Starting on $z=0$, project along $e_z$ to $z=f_iY$, then along $(u_i,-1)$ back to $z=0$, for $f_i=h_1,(4s,3,-1)/5,(0,1,1)/4$ in order. CHECKED. If $B_i=I+\sum_{j\le i}u_jh_j$, then $f_iB_{i-1}=h_i$. Both steps add coefficient $h_i v(t)>0$ by discriminants $-3,-7,-4$. Transversality follows from $1+f_iu_i=25,4,5/4$ respectively. The return is $I+WM=5A_s$, equivalent on rays.

## Limits

Exact cone membership and repeated local transport matter. A tolerance at every step may admit nonintegers. This checks the geometric circuit only. I did not audit the pencil, realization or full undecidability reduction.

## Tried on

- Yang–Mills (2026-12-29), ARGUED. No use seen. Reflection positivity does not provide the prescribed successive cone maps.
