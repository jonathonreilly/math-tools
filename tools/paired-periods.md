---
name: Recovering a cycle from two conjugate periods
does: Recover integral cycle coordinates by combining two coarse period enclosures even when the scalar period group is dense.
use_when: A torsion divisor supplies simultaneous periods and a symmetry diagonalizes the action on differentials.
kind: algebraic
field: Riemann surfaces
status: proved
checked: CHECKED (Codex) by the factorization, interpolation cancellation and signed integer recovery. No independent numerical integration.
source: https://github.com/ElBumdeminGo/math-bounty-notes/blob/bc3575799f5e2c7727b3f61f5de28c8b79820971/period.pdf pp. 1–2, §§1–4
found: 2026-12-28
---

## Statement

PROVED. On the smooth compact curve $y^2=4x^5+1$ let $\gamma$ run from infinity to $(1,\sqrt5)$ down the positive real axis on the positive sheet. Write $\rho=4^{-1/5}$, $\zeta=e^{2\pi i/5}$. Orient $e_k$ from $(0,1)$ to $(0,-1)$ via the radial segment to $-\rho\zeta^k$ and its return, $0\le k<5$. There is exactly one integral homology class with both integrals of $5\gamma$ for $\omega_j=x^{j-1}dx/y$, $j=1,2$. Its coefficients in these edges are $(-2,2,-1,-1,2)$.

The reusable inference is to enclose the same integer vector under all needed embeddings, then solve the finite lattice problem in their product.

## Why it works

PROVED. The lifted star has one disk face, with zero cellular boundary, so the edge coefficients sum to zero with no further relations. Put $B_j=\rho^j\int_0^1t^{j-1}(1-t^5)^{-1/2}dt$. The edge integrals are $2(-1)^j B_j\zeta^{jk}$.

CHECKED. For $q=2x^2-2x+1$, $y^2-5q^2=4(x-1)^5$. Lift a regular-interior path from infinity to zero under $w=y-\sqrt5q$. All five lifts together have boundary $\partial(5\gamma)$. For $F_w=4(X-1)^5-2\sqrt5wq-w^2$, differentiation gives $dx/y=2dw/F'_w(x)$. Summing over sheets kills both differentials by the leading interpolation coefficient. Subtract this chain from $5\gamma$.

Set $J_j=-\int_\gamma\omega_j$, $\alpha=5J_1/(2B_1)$ and $\beta=-5J_2/(2B_2)$. The only rational dependence of fifth roots is the constant vector. Reality and zero sum thus force coefficients $(-2u-2v,u,v,v,u)$. Then $\alpha+\beta=-5(u+v)$ and $\alpha-\beta=\sqrt5(u-v)$. Comparing the denominator on $[1,\infty)$ with $2x^{5/2}$ and $\sqrt5 x^{5/2}$, and using $B_1>1/2$, $1/4<B_2<1$ gives $0<\alpha<5/3$ and $\sqrt5<-\beta<10$. Thus $u+v=1$, and $5<\sqrt5(u-v)<25/3$ forces $u-v=3$.

## Limits

CHECKED. Exact uniqueness of the first coordinate does not give numerical separation. Its period group is $2B_1(1-\zeta)\mathbb Z[\zeta]$, since the coefficient polynomial vanishes at one. The missing ideal factor has index five. Independent approximations without a common integral cycle cannot be paired.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED no direct use. The two box logarithms have no known common integral period coordinates.
