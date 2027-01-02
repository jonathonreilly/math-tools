---
name: Radial mean and affine subtraction on a collapsing tetrahedron
does: Prove a sharp constrained Poincaré upper bound uniformly over arbitrarily skew bases.
use_when: A radial limit has a nearly sharp constant and the transverse domain can also degenerate.
kind: bound
field: Geometric analysis
status: proved
checked: CHECKED by Codex · traced the missing radial mean to the covariance and recomputed the two-variable inverse form
source: https://hexagonmath.org/2612.09616v1 · §2, uniform slicing and closing estimates (1)–(2)
found: 2026-12-29
---

## Statement

PROVED. For \(K=\mathrm{conv}(0,p_1,p_2,p_3)\) of positive volume with \(|p_i|=1\), let \(b=\sum p_i/3,\ 0<d=1-|b|^2\le1/60\). If real \(u\in H^1(K)\) has zero integral on each face, then \(\|u\|_2\le C_K\|\nabla u\|_2\) with \(C_K<1/(2\pi)\).

## Why it works

Let \(Y\) be uniform on the base, \(v=\nabla u(tY),\,a=Ev,\,f=Eu(tY)\). Use \(t^2dt\) and expectation for norms. Split the gradient into the longitudinal and transverse parts of \(a\) relative to \(b\), and \(v-a\), with norms \(X,U,Z\). CHECKED. Since \(\int t^2a=0,\ f(1)=0\), the mean of \(tf\) is \(-\int t^2 E[(Y-b)\cdot(v-a)]dt/2\). The covariance of \(Y\) is \(\sum(p_i-b)(p_i-b)^T/12\). Periodic Wirtinger on \(tf\) thus charges at most
\[
 4\pi^2\|f\|^2\le(\sqrt{1-d}X+\sqrt d\, Z/2)^2+\pi^2 dZ^2/12.
\]
PROVED. Subtract \(ta\cdot(Y-b)\) before using convex-domain Poincaré (CITED) on each base. Equal radii give \(|b\cdot(p_i-b)|\le d/2\), so \(2\pi\|u-f\|\le \pi d X/(2\sqrt{1-d})+\pi\sqrt d U+2\sqrt{6d} Z\). CHECKED. With \(x=\sqrt d X\), square the upper bound \(0.21x+0.41U+0.64Z\). Relative to the remaining form \(x^2+U^2+0.98Z^2-xZ\), its squared dual norm is \(709931/730000<1\).

## Limits

The margin shrinks with \(d\). The argument uses both the affine subtraction and the face constraints. [Lean](../work/2026-12-27/b04/Checks.lean) checks the cleared numerical margins only. No check here of the matching asymptotic lower bound or wider shapes.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED · No direct Wilson application. The equal-radius identity saves one power of angular width, but it gives no interacting probability estimate.
