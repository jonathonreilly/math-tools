---
name: Shared multipliers at a bilinear hinge
does: Upgrade separate block minima to joint Clarke stationarity for sign-coupled losses.
use_when: A nonsmooth two-block fit penalizes disagreements between corresponding coefficient signs.
kind: algebraic
field: Optimization and actuarial statistics
status: proved
checked: Codex checked every zero pattern and a counterexample to global optimality.
source: https://arxiv.org/abs/2612.40164 §3 pp. 10–14 and Appendix A pp. 28–29, (A.4)–(A.6)
found: 2026-12-26
---

## Statement

PROVED step of Theorem 3.1. Let $f,g$ be finite convex $C^1$ functions on $\mathbb R^p$, $u\in\mathbb R^p$, $\lambda\ge0$. For
\[
 F(x,y)=f(x)+g(y)+\lambda\sum_j(-u_jx_jy_j)_+,
\]
any point minimizing separately in each block is Clarke stationary. The same holds for accumulation points of a sequence where both gaps to the one-block infima at the same iterate tend to zero. For a scalar proximal update with quadratic $(x-w)^2/2$ and penalty $\eta(-uxy)_+$, $\eta\ge0$, leave $w$ unchanged if $wuy\ge0$ and otherwise shrink its magnitude by $\eta|uy|$ down to zero.

## Why it works

CHECKED. Pass to limits against each fixed block competitor. The joint objective is a finite maximum of smooth functions obtained by switching each penalty on or off. The active-gradient convex hull uses one multiplier in $[0,1]$ per tie and forced multipliers elsewhere. On a tie at least one of $u_jy_j,u_jx_j$ vanishes. Keep the multiplier from the equation with nonzero coefficient. Both block equations now use the same vector.

## Limits

This argument requires that the multiplier choices at different ties can be combined. CHECKED. Take $u=1,\lambda=3$, $f(x)=(x-2)^2/2$, $g(y)=(y+1)^2/2$. At $(0,-1)$ the two one-sided slopes in $x$ are $-2,1$, and $y$ minimizes $g$. This block optimum costs 2 while $(2,0)$ costs $1/2$. I did not check the cross-validation study.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use. Alternating minimization would need a variational formulation for the pressure with a certified global bound.
