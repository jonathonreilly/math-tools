---
name: Compact reciprocal routing by three scalar potentials
does: Move multiple separated reciprocal rectangles by explicit compact potentials while keeping one coordinate between its endpoint values.
use_when: A detector must be avoided continuously and compact three-dimensional support is essential.
kind: construction
field: Fluid mechanics
status: proved
checked: Codex differentiated the Hamiltonian and checked source, height and target plateaus.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Scalar-Potentials-and-Slow-Clocks-for-Forced-Fluid-Computation-September-27-2026/manuscript.pdf §§3–4, three scalar potentials and logarithmic reparametrization
found: 2026-12-26
---

## Statement

**PROVED** For finite lists of positive-size closed planar rectangles, each list separately disjoint, with positive reciprocal maps
\(\Theta_i(x,y)=(\lambda_i x+\alpha_i,y/\lambda_i+\beta_i)\)
onto their partners, a smooth compactly supported divergence-free field on \((0,1)\times\mathbb R^3\) realizes \((\Theta_i,0)\) from each source at height zero. The first coordinate stays between its endpoints. Rational data allow effective cutoffs.

## Why it works

Take source and target masks \(g_i,\bar g_i\) one near the respective rectangles with disjoint supports within each family. Put \(h_i=3i\), disjoint height masks \(\eta_i\) near \(h_i\), and a compact vertical plateau \(\vartheta=1\) near \([0,3N]\). Use three successive flat progress functions \(r_j\) from zero to one. Apply \(D_y=(-\partial_z,0,\partial_x)\) to each of
\(r'_1 x\vartheta\sum h_i g_i,\ -r'_3 x\vartheta\sum h_i\bar g_i\),
and \(D_z=(\partial_y,-\partial_x,0)\) to
\[
 r'_2\Xi(x,y)\sum_i\eta_i(z)
 [b_i xy+(1-rb_i)\alpha_i y-(1+rb_i)\beta_i x],
 \quad r=r_2,\quad a_i=1+r(\lambda_i-1),\quad b_i=(\lambda_i-1)/a_i .
\]
Sum the three fields. Choose compact \(\Xi=1\) near all middle paths.

**CHECKED** The first and last potentials only translate vertically on the plateaus. Differentiating the middle potential gives the velocity of \((a_i x_0+r\alpha_i,y_0/a_i+r\beta_i)\) in progress time. Its first coordinate interpolates linearly. Its second is bounded by \(\max(1,\lambda_i^{-1})|y_0|+|\beta_i|\), so a single compact plateau suffices.

## Limits

Periodize with zero time collars. After a loader ending at time one the velocity \(V(\log_2t)/(t\log 2)\) preserves the path and gives samples at \(2^m\). Self-advection need not vanish. I did not check every input placement in the paper.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26), no use seen. The support argument is local in Euclidean coordinates and does not estimate a Gibbs-weight change.
