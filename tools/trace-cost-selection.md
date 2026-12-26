---
name: Prescribed trace selection with a positive cost
does: Choose a common proportional projection in a finite-dimensional commutant with controlled cost for every trace.
use_when: An exact support selection theorem is available but the desired split must also avoid earlier overlaps.
kind: construction
field: Operator algebras
status: proved
checked: CHECKED by Codex by verifying the slack in the recursion and the two support endpoints.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Tracial-projection-methods-and-uniform-property-Gamma-September-23-2026/paper.pdf — §13, selection proposition, cost lemma and corollary (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Tracial-projection-methods-and-uniform-property-Gamma-September-23-2026/build/sections/13_nonunital_selection.tex#L152-L218)
found: 2026-12-26
---

## Statement

PROVED given the following selection property. Let $D$ be a unital $C^*$-algebra, $\Lambda$ a family of tracial states. Suppose for positive contractions $h,z,a$ with $hz=z$ and $\tau(a)\le\tau(z)$ for every $\tau\in\Lambda$, there is a projection $r$ with $hr=r$ and $\tau(r)=\tau(a)$ simultaneously. For finite-dimensional unital $E\subset D$, $Y\in D_+$, $0<t<1$ and $\epsilon>0$, a projection $p\in D\cap E'$ then satisfies
$$
 \tau(pd)=t\tau(d)\quad(d\in E),\qquad
 \tau(pY)\le t(\tau(Y)+\epsilon)\quad(\tau\in\Lambda).
$$

## Why it works

First work in a projection corner with unit $q$, rescaling $Y$ and the tolerance so $0\le Y\le q$. For a large integer $m$ let $F_0=0$, $F_m=G_m=1$. For $1\le j<m$ take $F_j$ one up to $(j-1/2)/m$ then linearly down to zero at $j/m$ and zero later. Take $G_j$ similarly with endpoints $j/m,(j+1/3)/m$. Evaluate at $Y$. Then $G_j F_j=F_j$ and $F_{j+1}G_j=G_j$.

If $R$ is the sum of previous choices, $F_jR=G_jR=R$. Apply selection to $h=G_j-R$, $z=F_j-R$, $a=t(F_j-F_{j-1})$. CHECKED the available slack is $(1-t)\tau(F_j)$ since $\tau(R)=t\tau(F_{j-1})$. The new projection is orthogonal to $R$ and fixed by $G_j$. Its cost per unit trace is at most $(j+1/3)/m$ while the tranche $F_j-F_{j-1}$ lies above $(j-3/2)/m$. Summing costs loses at most $11t\tau(q)/(6m)$.

In each matrix summand of size $l$ use $q=e_{11}$ and cost $l^{-1}\sum_j e_{1j}Y e_{j1}$. Copy the selected projection down the diagonal. Cyclicity gives exactly $l$ times the corner cost, and $\sum l\tau(q)=1$ over the summands.

## Limits

The selection property is substantial. Finite matrices generally fail it by rank quantization. The manuscript proves it earlier in §13 for a particular tracial ultrapower. I checked the reduction assuming it. Multiple positive costs can be grouped with weights, giving a bound only on their weighted sum.

## Tried on

- Yang–Mills (2026-12-26). ARGUED combine overlap and energy as one positive cost when choosing many approximate low-energy subspaces. The continuous prescribed-trace requirement fails already in fixed finite representation truncations. No direct application seen.
