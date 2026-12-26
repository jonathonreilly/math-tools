---
name: Recovering cyclic binary factors from a projective frame
does: Reconstruct factor directions and relative scales of consecutive binary products from a row space.
use_when: Only the plane spanned by coefficient rows survives and consecutive windows share all but one factor.
kind: algebraic
field: Algebraic geometry
status: proved
checked: Codex checked the annihilator, determinant cancellation, frame map and cycle scaling.
source: https://hexagonmath.org/2612.08214v1 §§2–3, recovery from a projective frame
found: 2026-12-26
---

## Statement

PROVED (recovery step). Let $k\ge3$, $d=k-1$, $n=2k$ or $(k,n)=(3,7),(3,8)$. Suppose a complex $k\times n$ matrix $C$ is an invertible common left transform of the columns of coefficients of $\prod_{h=0}^{d-1}V_{i+h}$ in the degree-$d$ binary monomial basis. Here $V_j=s_j^{-1}X+s_j Z$, $s_j\ne0$, $s_{j+n}=-s_j$, $s_i^2\ne s_j^2$ at cyclic distances $1,\dots,d$. With at least $k+2$ distinct projective factors one can recover them rationally on patches up to binary basis change and one scale for each cycle of adding $d$ modulo $n$.

## Why it works

CHECKED. Take $D_j$ the projective left annihilator of columns $j-d+1,\dots,j$. They all contain $V_j$, hence $D_j$ is evaluation at its root after a common basis change. Independence follows by triangular evaluation on successive roots of a cyclic $k$-block (PROVED in §2). Choose anchors $b,c,e$ to be $0,1,\infty$. For each $j$ take $k-2$ other distinct directions $L$ avoiding the anchors and $j$. Write brackets for ordered determinants of $D$ rows. The recovered $x_j:y_j$ is
$$[L,j,b][L,c,e]:[L,j,e][L,c,b].$$
Vandermonde cancels all row scales and auxiliary brackets. Form $A_j=x_j X+y_j Z$, $A_{j+n}=-A_j$, evaluation rows $N_j$ at $(-y_j,x_j)$. Using $k$ distinct frame rows $D_0,N_0$ and a further distinct $a$, take $u=D_aD_0^{-1},w=N_aN_0^{-1}$ and $T=N_0^{-1}\operatorname{diag}(u_i/w_i)D_0$. Thus $TC_i=c_i\prod_{h<d} A_{i+h}$ with $h$ starting at zero. Solve $b_{i+d}/b_i=c_{i+1}/c_i$ using one initial value per cycle and rescale $A_i$ by $b_i$.

## Limits

ARGUED. The input must belong to the product image. An arbitrary point of its closure need not admit the recovered lifts. Check nonzero window coefficients and consistency when cycles close. I did not audit every exceptional fibre or normalization branch.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED — no direct use. Traced noncommutative holonomies do not present these overlapping binary products.
