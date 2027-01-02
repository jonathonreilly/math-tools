---
name: Smooth ranked potentials by tail perspectives
does: Extend a maximum-based potential across all ties while keeping a sharp diagonal curvature bound.
use_when: A verification inequality is sharp on the current leader and a crease on rank changes spoils Itô’s formula.
kind: bound
field: Stochastic control
status: proved
checked: CHECKED by hand the tie derivative recursion, telescoping slack and equality cases. Weak attainment not replayed.
source: https://hexagonmath.org/2612.09461v1 §§2–4, Lemmas 2–3 and Prop 4, pp. 2–4
found: 2026-12-29
---

## Statement

PROVED. For \(N\ge2\) sort positive coordinates \(y_1\ge\dots\ge y_N\), write \(S_i=\sum_{k\ge i}y_k,\ u_i=1/(N-i+1)\). For \(i<N\) define \(\phi_i(u_i)=\phi_i'(u_i)=0\) and
\[
 \phi_i''(x)=\frac{C_i(x)}{x^2(1-x)^2},\qquad
 C_i(x)=\frac{(1-x)(1+(i-1)x)^2}{1+(i-2)x},\quad 0<x<1.
\]
The symmetric \(F=\sum_{i<N} S_i\phi_i(y_i/S_i)\) is \(C^2\) on the positive orthant. For every label \(j\), \(0\le y_j^2F_{jj}\le S_1\), with equality above for leaders and, when \(N=2\), both labels. For \(N\ge3\) the upper bound is strict off the leaders.

## Why it works

CHECKED. At a tie the normal derivative cancels exactly when \(\phi_{i+1}(x)+(1-x)\phi'_{i+1}(x)=\phi_i'(x/(1+x))\). Differentiate and substitute \(C_{i+1}=(1-x)(1+x)^2 C_i(x/(1+x))\), then match at the equal split. Tangential differentiation matches second derivatives across the reflection. At the last tie use \(\phi'_{N-1}(1/2)=0\).

For \(c=y_j\) and the first \(h<j\) tied at \(A\), write \(B=S_{h+1}\). Each earlier perspective contributes \(c^2 S_i C_i/S_{i+1}^2\) to the curvature. Telescoping \(1/(S_iS_{i+1})\) gives derivative of the slack with respect to \(A\) equal to \(h[1-c^2/(B+(h-1)A)^2]\). Lower the prefix until it joins the next level, repeating until the target leads. Slack then vanishes since \(C_1=1\).

## Limits

The extra perspectives are nonnegative on the simplex but vanish together only at equal nonleaders. A general prior can leave terminal slack even if only leaders are observed. No boundary regularity at zero is asserted.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED, no direct use. Ordered transfer eigenvalues can cross, but the bound only controls coordinate curvature. Off-diagonal perturbations and multiplicity tails remain.
