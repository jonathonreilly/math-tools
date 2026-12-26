---
name: Triangle exclusion by shared images and affine gradients
does: Build a loopless triangle-free relation from linear incidence conditions in characteristic two.
use_when: Pair certificates may choose different witnesses at a common vertex.
kind: construction
field: Extremal graph theory
status: proved
checked: Codex checked the six evaluations without identifying any two local witnesses.
source: https://github.com/openai/math/blob/25d68c071b/preprints/A-counterexample-to-Hadwigers-conjecture-September-23-2026/paper.pdf §2, triangle-free relation | https://github.com/openai/math/blob/25d68c071b/preprints/A-counterexample-to-the-Colin-de-Verdiere-chromatic-conjecture-September-23-2026/paper.pdf §4, 02-geometry.tex
found: 2026-12-26
---

## Statement

PROVED. Over $\mathbb F_2$, take finite-dimensional spaces $X,V$, a linear functional $a$ on $X$ and symmetric bilinear $T$ on $X$. Each label $i$ has an injection $U_i:X\to V$ linear and a functional $u_i$ on $V$. Relate $i,j$ if some $x_{ij},x_{ji}\in X$ satisfy
$$U_ix_{ij}=U_jx_{ji},\quad a(x_{ij})+a(x_{ji})=1,\quad
u_jU_i=a+T(x_{ij},\cdot),\quad u_iU_j=a+T(x_{ji},\cdot).$$
The relation is symmetric, irreflexive and triangle-free. On any list of $m$ labels, joining distinct positions when unrelated gives independence number at most two and fractional chromatic number at least $m/2$.

## Why it works

CHECKED. Injectivity eliminates a loop. On a triangle evaluate $u_j U_i$ on $x_{ik}$ for all six orderings. For each $j$ its two arguments in $V$ agree by the opposite edge. At each $i$ the two $T$ terms cancel after swapping the arguments. The remaining incidence bits sum to three ones. For the fractional bound, sum the covering inequalities over vertices.

## Limits

The functional equations have to hold on the other witnesses. Checking each only on its own shared vector misses the cancellation. Triangle exclusion alone gives no density guarantee for sets of four simultaneous cross relations.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No pressure application seen. This is a Boolean obstruction to joint support, compatible with abelian data.
- Off-diagonal Ramsey numbers (2026-12-26) · ARGUED, untested. Try to bound independent sets in the relation itself. First look for a large family on which the possible shared images force equal parity.
