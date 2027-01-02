---
name: Bounding a weighted Hessian by regular gradient fibers
does: Controls the Hessian square of a polynomial using only its Laplacian and degree after gradient weighting.
use_when: A trace misses large traceless second derivatives but two-coordinate Jacobians are available.
kind: bound
field: Nonlinear finite elements
status: proved
checked: Codex checked the matrix identity, regular fiber count and radial integral
source: https://arxiv.org/pdf/2612.36914v1 Lemma 2, steps 2–4, pp. 5–7
found: 2026-12-28
---

## Statement

PROVED. Let \(T\) be a nondegenerate simplex in \(\mathbb R^d,\ d\ge2\), \(D\) its diameter and \(v\) a real polynomial of degree at most \(p\ge1\). Then
\[
 \int_T\frac{|D^2v|_F^2}{(1+|\nabla v|)^3}\le
 d(p-1)D^{d-1}\|\Delta v\|_\infty+
 \pi d(d-1)(p-1)^2 D^{d-2}.
\]
For \(d=1\) keep only the first term.

## Why it works

CHECKED. Subtract twice the sum of the principal two-by-two minors from the squared trace. On each coordinate line the derivative of \(v_i\) integrates against \((1+|v_i|)^{-3}\) in absolute value to at most \(p-1\) by change of variables with multiplicity. Pay for one trace by its supremum. On an \(i,j\) slice the minor is the Jacobian of \((v_i,v_j)\). Ignore the zero-Jacobian set. Each remaining preimage is isolated even after complexification, so Bézout (CITED) gives at most \((p-1)^2\). The weight has integral \(2\pi\int_0^\infty r(1+r)^{-3}dr=\pi\) in the image plane. The transverse projection costs at most \(D^{d-2}\).

## Limits

Removing the zero-Jacobian set is important when the equations share a component. The two-dimensional weight ceases to be integrable at exponent two. I did not check the adaptive convergence machinery.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED. Untested. Try a fixed-dimensional polynomial chart for a few link variables before taking any uniform curvature bound. Reject if the chart degree grows with the cutoff or if removing the gradient weight reintroduces the same loss. No control of the full Haar integral follows.
