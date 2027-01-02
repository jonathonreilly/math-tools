---
name: A quartic correction for projected minimizing movements
does: Recover a square-root time modulus in transport distance from two asymmetric movement penalties.
use_when: Projecting onto the old interface loses the normal transport cost.
kind: comparison
field: Geometric measure theory
status: proved
checked: Assistant checked the projected test split and telescoping constant
source: https://arxiv.org/pdf/2612.37001 Def. 2.14 p. 14, Lemma 2.18 p. 17, (3.35)–(3.36) p. 26
found: 2026-12-29
---

## Statement

PROVED (smooth-interface version). In \(\mathbb R^3\) take bounded equal-volume domains \(E,F\) with \(E\) smooth and perimeters at most \(K\). Let \(\pi\) select a nearest point on \(\partial E\) almost everywhere. Set
\[
 A=\int_{F\triangle E}\operatorname{dist}(x,\partial E)\,dx,\qquad
 B=\sup_{\|\nabla_{\partial E} f\|_2\le1}\int(f\circ\pi)(1_F-1_E)\,dx
\]
over \(H^1(\partial E)\). Then the unnormalized Lipschitz dual transport distance \(W_1\) of the two volume measures satisfies \(W_1\le A+\sqrt K B\). In a sequence of such steps with step size \(h>0\), suppose
\[
 P(F)+A^2/h+B^2/(2h)\le P(E).
\]
The distance over \(m\) consecutive steps is at most \(\sqrt{(1+2K)mh(P_{\rm start}-P_{\rm end})}\).

## Why it works

CHECKED. For a 1-Lipschitz test subtract its pullback by \(\pi\). The remainder costs \(A\), and the restriction to the old surface has tangential gradient norm at most \(\sqrt K\). Cauchy–Schwarz with weights \(1,1/2\) gives the stated constant after the triangle inequality and telescoping. For the displacement proxy \(\sqrt{2A}\), the penalty \(A^2/h\) is quartic in displacement.

## Limits

ARGUED. A component imbalance can make \(B\) infinite. Neither penalty needs a triangle inequality. The estimate presumes suitable steps. I did not verify the full minimizer regularity and consistency with the fourth-order PDE.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED, untested for a projected blocking scheme. Test the cost of discarded directions on one block and sum with the number of blocks. A nonvanishing cost per cell exhausts a fixed torus budget. No perimeter-like telescoping quantity is known here.
