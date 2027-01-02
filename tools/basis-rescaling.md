---
name: Basis test for universal slab rescaling
does: Reduce log-concavity for all width multipliers to products over independent bases.
use_when: Many width constraints repeat directions and a curvature budget should depend on rank.
kind: comparison
field: Convex geometry
status: conditional
checked: CHECKED the conditional reduction by hand via a thin box and the greedy basis formula. Input preprint not checked.
source: https://hexagonmath.org/2612.09463v1 Thm 5, pp. 6–7 and (3)
found: 2026-12-29
---

## Statement

PROVED with a CITED input. Let nonzero \(v_i\), \(1\le i\le m\), span \(\mathbb R^n\), let \(D(r)=\{x:|\langle v_i,x\rangle|\le r_i\}\), and let \(q,r_i\) be positive finite functions on a convex domain. Assume \(H(w)=\log|D(e^w)|\) is concave (the paper uses logarithmic Brunn–Minkowski). Then \(q(z)|D((c_i r_i(z))_i)|\) is log-concave in \(z\) for every positive constant vector \(c\) iff \(q\prod_{i\in I}r_i\) is log-concave for every basis \(I\) of normals.

## Why it works

CHECKED. Any supergradient \(p\) is nonnegative by monotonicity and sums to \(n\) by scaling. Decreasing the log widths on \(J\) by \(t\) leaves a box with \(\operatorname{rank}J\) axes of order \(e^{-t}\) and the others fixed. The supporting affine upper bound therefore gives \(p(J)\le\operatorname{rank}J\). For arbitrary linear scores, sort descending and sum by parts. A greedy basis attains the rank at every prefix, so separation places \(p\) in the convex hull of basis indicators. Substitute the widths in every supporting plane and add \(\log q\). Each is concave by the basis tests, hence so is their infimum. Conversely loosen every nonbasis constraint to infinity and take the pointwise limit.

## Limits

For a single choice of multipliers, necessity need not follow. The reduction does not supply concavity of H. The cited volume theorem has not been independently audited here.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED, untested for S1a. In a gauge-fixed tangent-space model use the rank of plaquette constraints to charge layer curvature. Kill a proposed transfer by checking whether the block action has symmetric linear slab levels and a nonabelian remainder uniform in the cutoff. The linearized test alone passes in U(1) too.
