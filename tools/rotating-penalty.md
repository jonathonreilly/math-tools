---
name: Polynomial realization of a periodic penalty
does: Auxiliary rotating coordinates put an exact integer-lattice penalty into a derivative of a polynomial control system.
use_when: Polynomial dynamics must distinguish integer zeros from arbitrarily accurate large approximate zeros.
kind: construction
field: Control theory and computability
status: proved
checked: Rotation cancellation and quantitative rounding by Codex (hand check)
source: https://hexagonmath.org/2612.05806v1 §2, Lemma 2.1 and equations (2.4)–(2.8), pp. 7–8
found: 2026-12-22
---

## Statement

PROVED. Given finitely many integral polynomials $P_j$ of degree at most two in $d$ variables, set $Q_j=x_0^2P_j(x_{1:d}/x_0)$ expanded polynomially. Let $L\ge1$ bound each sum of absolute coefficients, $K=100L$, $D=d+1$, $M=K^2(1+\|x\|^2)$. Put $e=(1,0), E=(e,\ldots,e)$, $J$ rotation by $\pi/2$, $U_i=(\cos x_i,\sin x_i)$, $W(t)=(t-6)(7-t)$. Use
$$\dot x=u,\quad\dot z_i=u_iJz_i+Me+v_i,\quad
\dot h=W(x_0)-\sum Q_j^2-DM-\langle v,E\rangle-4\|x\|^2\|v\|^2.$$
For bounded measurable controls on a finite interval, $V=h+\langle z,U\rangle$ satisfies $\dot V\le-1/4$ almost everywhere if no common integer zero exists. At $x=2\pi(1,k)$ for a solution $k$, holding $u=v=0$ gives $\dot V=W(2\pi)>0$.

## Why it works

CHECKED. Rotation cancels exactly. The derivative is $W-\sum Q_j^2-M\|U-E\|^2/2$ plus an error at most $r-4r^2\le1/16$, $r=\|x\|\|v\|$. A violation forces $5<x_0<8$, $|Q_j|<3/4$ and $\|U-E\|<2/(KR)$ with $R=\sqrt{1+\|x\|^2}$. Nearest-period rounding moves each coordinate by at most $4/(KR)$, changing each quadratic by at most $12L/K<1/4$. Rounded values are multiples of $4\pi^2$ and must vanish.

## Limits

The auxiliary function may be nonpolynomial. The $R^2$ multiplier is needed for growing gradients. I did not check the full quadratic single-input compiler of the appendix.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED. No direct use seen. The construction uses a forced height variable and unbounded control choices.
- Hilbert's tenth problem (2026-12-22) — PROVED transfer in §2. The damped version in §3 encodes unboundedness by replacing the target derivative with $\dot V+V$.
