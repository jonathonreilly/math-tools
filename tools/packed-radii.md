---
name: Packed radii certificates with balanced credits
does: Integer cell budgets and explicit analytic bounds isolate distinct zeros of an operator.
use_when: Numerical certificates are large and local errors redistribute across cells.
kind: computation-to-proof
field: Validated numerics and PDE
status: conditional
checked: Clearing denominators, conservation and analytic interface by Codex (hand check)
source: https://hexagonmath.org/2612.05800v1 §2, equations (3)–(6), pp. 3–4
found: 2026-12-22
---

## Statement

PROVED conditional theorem. Use positive integers $S,a,b,N$, nonnegative integers $Y,Z_0,Z_1,Z_2$, $r=a/b$. A certificate holds $N$ records $(y_i,z_{0i},z_{1i},c_i^+,c_i^-)$ of nonnegative integers. Require $\sum y_i\le Y$, $\sum c_i^+=\sum c_i^-$, $z_{0i}+z_{1i}+c_i^+\le Z_0+Z_1+c_i^-$ and
$$(Z_0+Z_1)b+Z_2a<Sb,\qquad Yb^2+(Z_0+Z_1)ab+Z_2a^2<Sab.$$
On a complete normed additive group let $F,A$ be self-maps with $A^{-1}(\{0\})=\{0\}$. On the closed radius-$r$ ball at $v$ separately establish $\|A(F(v))\|\le Y/S$ and Lipschitz constant at most $q=(Z_0+Z_1+Z_2r)/S$ for $T=I-A\circ F$. There is a unique zero there. Repeat for balls whose center distances exceed summed radii to obtain distinct zeros. Any trace constant on each ball is inherited.

## Why it works

CHECKED. Division gives $q<1$ and $Y/S+qr<r$. Thus $T$ maps the closed ball into itself and contracts. Fixed points equal zeros. The paper packs eight 32-bit little-endian header fields and five per cell, checking the exact length $32+20N$ and reducing integer inequalities in the kernel.

## Limits

Balanced credits only control a sum. For example local values $2,0$ fit budget one by credit transfer, yet their maximum is two. No global Lipschitz estimate follows from this accounting alone. The paper leaves the continuum residual and operator hypotheses open. I did not replay the blobs.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED. Open as a certificate format. A uniform blocking map on a specified normed space must first have an analytic tail bound and a nonabelian contraction margin. Reject any implementation that substitutes the mean cell bound for a supremum.
- Navier–Stokes nonuniqueness (2026-12-22) — conditional. Finite-dimensional profile diagnostics do not prove continuum solutions or nonuniqueness for smooth finite-energy data.
