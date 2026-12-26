---
name: Five-cycle deficit with reciprocal ear weights
does: Turn a near-regular pentagon constraint into a coercive weighted surplus bound.
use_when: Rational local costs have two shifted denominators and an adjacent-product identity.
kind: rigidity
field: Convex geometry
status: proved
checked: Codex expanded the reciprocal and checked the Fourier coefficient and positive margins.
source: https://hexagonmath.org/2612.08231v1 §3, weighted reference bound
found: 2026-12-26
---

## Statement

PROVED. Take five cyclic reals $449/2000\le e_i\le23/50$ with $\sum(e_i-e_ie_{i+1})=1$. Put $D_i=1-e_i-e_{i+2}$, $L_i=D_iD_{i+3}/e_i$, $p_i=e_i(e_{i-1}/D_i+e_{i+1}/D_{i+3})$, $r=3/\sqrt5$, $\phi=(1+\sqrt5)/2$, $d=1/\sqrt5$. For $x_i=e_i-(5-\sqrt5)/10$, $X=\sum x_i$, $\Delta=\sum(x_i-x_{i+1})^2$, $M=\max e_i,m=\min e_i$,
$$\sum_i L_i(1-p_i/(r-1))\ge
(\phi^2/M-1/(2m)-\phi)\Delta+(\phi^2/M-2\phi/(5d))X^2.$$
Both coefficients are positive. A zero left side forces $e_i=(5-\sqrt5)/10$ for every $i$.

## Why it works

CHECKED. The weights cancel denominators, giving $\sum L_ip_i=4-2\sum e_i$. Long division gives the left side as $\sum(\phi^2x_i+x_{i+2})(\phi^2x_i+x_{i+3})/e_i-2\phi X$. Split each product into two half squares minus half the squared difference. Before division these sum to $\phi^2(\Delta+X^2)$ and $\Delta/2$ respectively. Bound the positive and negative parts with opposite extrema. The constraint gives $dX=\sum x_ix_{i+1}$. The constant mode contributes $X^2/5$, and on the other modes $\cos\theta/(2-2\cos\theta)\le\sqrt5/10$. Substitution yields the claim.

## Limits

ARGUED. The ear range matters. The global theorem also uses CITED geometric reductions and exact finite certificates. I did not replay them or check the relaxed wall computation.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED — no direct use. The five-cycle constraint is essential to control the linear term.
