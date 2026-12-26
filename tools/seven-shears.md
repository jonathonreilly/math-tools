---
name: Seven shear pulses for reciprocal rectangles
does: Realize a finite piecewise affine map by a smooth solenoidal flow with identically zero convective term.
use_when: Planar images must be exact on collars and intermediate trajectories must avoid a detector.
kind: construction
field: Incompressible dynamics
status: proved
checked: Codex multiplied the shears and checked the excursion and force identities.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Finite-Instructions-and-Solenoidal-Shear-Flows-September-27-2026/manuscript.pdf §3, excursion lemma and realization theorem | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Geometric-Programs-for-Solenoidal-Forcing-September-27-2026/manuscript.pdf §§2–3.1, transverse pulses and exact shear paths
found: 2026-12-26
---

## Statement

**PROVED** Work in rectangular coordinate charts of a three-torus of rational side. In the planar chart take finitely many closed rational axis rectangles \(P_i,Q_i\) of positive size, positively separated within each family. Suppose \(Q_i=q_i+\operatorname{diag}(\lambda_i,1/\lambda_i)(P_i-p_i)\) with centers \(p_i,q_i\), positive rational scales, and all half-widths at most rational \(h>0\). The centers lie in a closed rational rectangle \(K\) with \(K+[-2h,2h]^2\) strictly inside the chart. At any interior rational height \(z_0\) the prescribed maps, fixing height, are the time-one map on neighborhoods of the source plates of an effective smooth, mean-zero, incompressible periodic velocity \(V\), zero near integer times, with \(V\cdot\nabla V=0\).

## Why it works

Lift each plate to a distinct private height by a vertical shear. A source mask \(\partial_x((x-p_{ix})\chi_i)\) has zero integral and equals one near its rectangle. Use disjoint collars. At private height \(z_i\) gate the next five stages by the analogous \(\partial_z((z-z_i)\gamma_i)\). With \(X(a)\) adding \(a y\) to \(x\), \(Y(a)\) adding \(a x\) to \(y\) in centered coordinates, perform in order
\[
 Y(-\lambda),\quad X(\lambda^{-1}-1),\quad Y(1),\quad X(\lambda-1).
\]
Translate by \(q_i-p_i\), then lower using target masks. Give each stage a disjoint smooth unit-integral nonnegative pulse.

**CHECKED** Offsets \((r,s)\) pass through \(y=s-\lambda r,\ x=\lambda r+s/\lambda-s,\ y=s/\lambda,\ x=\lambda r\) successively. Since \(s,s/\lambda\) have the same sign, each intermediate offset is bounded by \(2h\), including partial pulses. Cut off only the transverse inputs with plateaus containing this excursion. Compactness and strict margins give collars. Each active field is constant along its own velocity lines. For viscosity \(\nu>0\) the residual \(\partial_t V-\nu\Delta V\) is already solenoidal and pressure can be zero.

## Limits

No separation across families is necessary. Private height widths and derivative bounds can degenerate with branch count. This gives prescribed forced motion. I did not check effective evaluation for every derivative.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26), no use seen. Vanishing self-advection removes the very interaction an analogous gauge construction would need. In fluid computation the immediate test for an unforced extension is whether the linear residual can vanish for a nontrivial pulse from rest. Heat uniqueness rules that out.
