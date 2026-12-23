---
name: Sharp endpoint mass from odd-order Hausdorff moments
does: Compute the largest possible atom at one from normalized moments through an odd degree.
use_when: A few slow modes defeat a uniform contraction bound but may be canceled individually.
kind: bound
field: Moment theory
status: proved
checked: Scan author derived sharpness and checked lazy refresh
source: [C222](https://github.com/nihilist-narwhal/yang-mills/blob/c0d05edffe0ab46c50701396e068e312d6e00c9f/codex/research/222-axes.md) [2026-12-21 L282–302](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-21-astra63.md#L282-L302)
found: 2026-12-21
---

## Statement

Given feasible probability moments $m_0,\ldots,m_{2j+1}$ on $[0,1]$, the maximum mass at one is $U_j=\min_{{\bf1}^\top z=1}z^\top[m_{a+b+1}]_{a,b=0}^jz$. With invertible matrix $H$ this equals $1/({\bf1}^\top H^{-1}{\bf1})$. Singularity needs no inverse.

## Why it works

The polynomial objective integrates $xp(x)^2$ with $p(1)=1$. Kill at most $j$ interior atoms directly. Otherwise normalize the degree-$j$ orthogonal polynomial for $x(1-x)d\nu$ at one. Interpolate at its roots and both endpoints. Division by $x(1-x)p$ gives exactness to degree $2j+1$. Squares $xp^2,(1-x)p^2,x(1-x)(p/(x-t_i))^2$ isolate nonnegative node weights and the endpoint attains the minimum.

## Limits

Sharp over all positive measures with those moments. An extremizer need not come from the specified dynamics. Keep relative errors under control.

## Tried on

- Yang–Mills mass gap (2026-12-21): Open. For [pairing iterates](short-span.md), $m_i=c_i/c_0$ gives $V\le U_j$. At degree one try $t=(c_2-c_3)/(c_1-c_2)$ when defined, charging $(c_3-2tc_2+t^2c_1)/(c_0(1-t)^2)$. Lazy refresh with nonconstant eigenvalue $t$ attains $V$ while the span contains a constant.
