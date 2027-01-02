---
name: Rank-priced layers for inverse convex powers
does: Obtain joint log-concavity of a weighted volume by changing each layer variable according to the rank of its linear map.
use_when: Inverse powers of even convex functions destroy ordinary log-concavity and the factors overlap.
kind: bound
field: Weighted convex integration
status: conditional
checked: CHECKED by hand the layer Jacobian, curvature maximum and optimal power. No check of the cited volume theorem.
source: https://hexagonmath.org/2612.09463v1 Thm 6 and Prop 7, pp. 7–9
found: 2026-12-29
---

## Statement

PROVED using the CITED slab concavity input of [basis-rescaling](basis-rescaling.md). For spanning nonzero normals in \(\mathbb R^n\), let \(D(e^w)\) be their symmetric slabs of half-widths \(e^{w_j}\) intersected together. Let \(W\) be finite even convex on \(\mathbb R^n\), \(A_i:\mathbb R^n\to\mathbb R^{d_i}\) surjective, \(d_i\ge1\), and \(V_i\) finite positive even convex on the target. For finitely many factors with \(\beta_i\ge(d_i+\sqrt{d_i^2+4d_i})/2\),
\[
 (w,b)\longmapsto\int_{D(e^w)}e^{-W(x)}\prod_i V_i(e^{b_i}A_ix)^{-\beta_i}\,dx
\]
is log-concave. Apply the slab concavity hypothesis to every finite augmented normal family.

## Why it works

CHECKED. Write \(V^{-\beta}=\int_V^\infty\beta s^{-\beta-1}ds\), set \(s=t^{-\rho}\), and approximate \(V\) from below by maxima of reflected affine supports including \(V(0)\). A layer has density proportional to \(t^{\rho\beta-1}\), and each nonconstant support gives width \(e^{-b}(t^{-\rho}-c)\). With \(a=s/(s-c)\), the second log derivative times \(t^2\) is \(\rho(1+\rho)a-\rho^2a^2\le(1+\rho)^2/4\). Each basis uses at most \(d\) such widths. Thus \(\rho\beta-1\ge d(1+\rho)^2/4\) suffices and \(\rho=\sqrt{1+4/d}\) minimizes the required exponent. Use ordinary exponential layers for \(W\), then Prékopa in the levels and bounded-domain convergence.

## Limits

Optimality within this power substitution does not establish failure of the inequality below the threshold. The broader scalar optimality proof was not rechecked. A truncating slab can matter for integrability.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED, no direct use. Even if a single chart of Haar density fits an inverse power, a product of links in the plaquette action need not yield convex linear layers.
