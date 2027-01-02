---
name: Confinement forces a Hessian integral
does: Converts a position bound and a Lipschitz bound on a circle to a fixed signed Hessian mass inside.
use_when: The normal map has no prescribed trace but the image of a rim is small.
kind: multiscale
field: Nonlinear elasticity
status: proved
checked: Codex checked the winding and derived the normalization by a radial primitive
source: https://arxiv.org/pdf/2612.37296 §3 Lemma 3.1 and (3.2)–(3.3), pp. 3–4
found: 2026-12-29
---

## Statement

PROVED. For \(v:\overline B_\rho\subset\mathbb R^2\to\mathbb R^3\) smooth up to the boundary (\(C^3\) suffices), fix \(a\in\mathbb R^3\). Suppose on the circle that \(|v-a|\le r'\), \(\|Dv\|_{\rm op}\le1+\epsilon\), with \(\epsilon\ge0\), \(0<\mu\le\rho-(1+\epsilon)r'\). Set \(\psi=(|v-a|^2-|x|^2)/2\). For smooth radial nonnegative \(\zeta\) supported compactly in \(B_\mu\),
\[
\int_{B_\rho}\zeta(\nabla\psi)\det D^2\psi=\int_{\mathbb R^2}\zeta .
\]
The boundary winding alone needs only \(C^2\) near the circle.

## Why it works

PROVED. The gradient is \(-x+Dv^T(v-a)\). Switching off its second term keeps the loop outside the open test disk. The antipodal circle in two dimensions has degree +1.

CHECKED. For \(\zeta(p)=z(|p|)\) take \(b(p)=(-p_2,p_1)|p|^{-2}\int_0^{|p|}s z(s)\,ds\), extended at zero. Its curl is \(\zeta\). Outside the disk the coefficient of the angular form is \(\int\zeta/(2\pi)\). Pull back by the gradient and apply Stokes. This checks sign and factor even for folds.

## Limits

ARGUED. At equality \((1+\epsilon)r'=\rho\) the planar identity kills the conclusion. A signed mass at every smoothing scale does not by itself sum. Section 4 also needs a summable mollification defect and variance with exponent 3/2. I did not replay the reported Lean proof of the sheet bound.

## Tried on

- ARGUED · Yang–Mills (2026-12-29), no direct use. Flat periodic data allow constant gauge-invariant boundary traces. A protected degree on every block is missing.
- ARGUED · Tight confinement of elastic disks (2026-12-29), open in the paper for the matching scale below radius one half. Test whether multiple disjoint forced lobes can be located from the trace alone.
