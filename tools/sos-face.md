---
name: Low-degree multiplier obstruction by a Gram face
does: Rule out polynomial square certificates by restricting to a three-column face and taking the first nonzero scaling coefficient.
use_when: A positive Gram polynomial vanishes on orthogonal frames and is quadratic separately in each vector.
kind: counterexample
field: Matrix inequalities
status: proved
checked: Codex rederived the trilinearity contradiction and the face scaling without using the certificate tables.
source: https://hexagonmath.org/2612.07578v2 §2.3, obstruction proposition and degree corollary
found: 2026-12-28
---

## Statement

PROVED — For real $n\times n$ matrices $F$ let $A=F^TF$, $x\in\mathbb R^n$ with $\sum x_i=0$, and $P_\sigma$ the permutation action. Set
$$B_n=\sum_{\sigma\in S_n}\left(\prod_i A_{i,\sigma(i)}\right)
(\|x\|^2-\langle x,P_\sigma x\rangle).$$
For every $n\ge3$ this polynomial is not a sum of squares over the reals in $F,x$ on that subspace. At $n=5$, if $p(A)$ is polynomial and strictly positive on positive semidefinite matrices with positive diagonal, a square representation for $p(A)B_5$ requires $\deg p\ge3$.

## Why it works

CHECKED — Restrict to $F_3\oplus I$ and $x$ supported on the triple. In a putative norm square $\|T_x(f_1,f_2,f_3)\|^2$ the lowest and highest degrees under separate scalings force multilinearity. Orthogonal triples give zero. For orthonormal $u,v,w$, the values on $(u,v,v)$ and its cycles are $(x_2-x_3)a,(x_3-x_1)b,(x_1-x_2)c$ for fixed unit vectors, by the rank-one quadratic forms. Expand at $(p,q+\|q\|w,q-\|q\|w)$ for orthogonal $p,q,w$. This gives $T(p,q,q)=\|q\|^2T(p,w,w)$. With $p=u+tv,q=v-tu$, the quadratic coefficient gives the cyclic sum above equal to $T(u,u,u)$. Its norm square is $6\|x\|^2$. Thus $x=(2,-1,-1)$ forces $b=-c$, and cyclic choices force three pairwise opposite units.

At degree at most two, some nonzero diagonal monomial survives on two entries, so by continuity $p(\operatorname{diag}(0,0,0,a,b))>0$ for some $a,b>0$ after relabeling. Scale the triple by $t$ and fix the last columns orthogonally with lengths $\sqrt a,\sqrt b$. The leading term at zero is $t^6ab\,p(A_0)B_3$. A lowest nonzero coefficient of a sum of squares must itself be a sum of squares.

## Limits

An obstruction to one proof method is not a negative value. The order-five upper certificate uses a degree-five multiplier and symmetry blocks. I did not verify those large rational tables. The order-six example has a different representation type.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. Open diagnostic for proposed reflection-positive polynomial certificates. Restrict boundary Gram variables to a realizable orthogonal triple, take the first normal coefficient and test multilinear compatibility before increasing the degree. Kill this use if the face violates Wilson constraints or the coefficient already splits into squares. It excludes an ansatz only.
