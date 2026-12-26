---
name: A common target plane for integral-closure tests
does: Charge extra equations simultaneously to bound integral-closure colength at a generic isolated zero.
use_when: One test direction loses the advantage of having more equations than variables.
kind: algebraic
field: Singularity theory
status: proved
checked: CHECKED by Codex for transversality, the final exponent in the truncated ring and the rank cost
source: https://hexagonmath.org/2612.08366v1 · §3, colength proposition. Compare https://hexagonmath.org/2612.08359v1 §4 for a square-system proof
found: 2026-12-26
---

## Statement

PROVED. Over $\mathbb C$, in the full coefficient space of $n+s$ polynomials vanishing at 0 in n variables ($n\ge1,s\ge0$), take an irreducible family of codimension at most q. Suppose every degree cap is at least $D=\lfloor q/(s+1)\rfloor+1$. Let I be the ideal in the completed local ring R at the geometric generic tuple F. If I is primary for the maximal ideal and the linear rank is $n-u$, then
$$\ell(R/\bar I)\le1+u+\lfloor(q-u(u+s))/(s+1)\rfloor\le D.$$
A single general constant target plane V of dimension $s+1$ works for all tangent variations of degrees 2 through D taking values in V. Each component of each such variation lies in $\bar I$.

## Why it works

CITED. Finitely many Rees valuations test integral closure. At the associated arc x write $m=\operatorname{ord}x$, $d=\operatorname{ord} F(x)$ and $a=d-m$. For $a>0$, modulo $t^a$ the Jacobian kills $t^{1-m}x'$, primitive in characteristic zero. Its image thus meets the last layer in dimension at most n−1. Choose V avoiding these finitely many subspaces simultaneously.

CHECKED. Differentiate coefficients along the tangent G, extending to the arc's coefficient field and fixing t. Then $t^{-m}G(x)$ is in the Jacobian image modulo $t^a$. If its unscaled order h were below d, multiplication by $t^{d-1-h}$ would put its leading vector in the forbidden layer. If $a=0$, $h\ge2m$ suffices. The rank stratum spends $u(u+s)$ conditions on linear terms. Each of the $s+1$ directions then costs at least $T-1-u$ conditions, where $T=\ell(R/(\bar I+\mathfrak m^{D+1}))$. Elimination of smooth rows leaves order at least two, even after integral closure by the order valuation. Thus $T\le D$ and a missing graded layer forces stabilization by Nakayama.

## Limits

The plane must be transverse for every valuation. A fixed nongeneric system need not realize the tangent directions. I did not rebuild the valuative criterion.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct Yang–Mills application. A restricted action family has many fewer coefficients than this ambient space.
