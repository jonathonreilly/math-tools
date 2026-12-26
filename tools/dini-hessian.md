---
name: Hessian control by a modulus-weighted Fourier tail
does: Pays for a growing multiplier by increments of its squared dyadic envelope.
use_when: An endpoint L¹ Laplacian estimate must absorb two differentiated velocities.
kind: bound
field: Fluid equations and harmonic analysis
status: proved
checked: Codex — checked mollification, summation by parts and uniform high-frequency decay
source: https://hexagonmath.org/2612.08314v1 §4, second derivative estimate
found: 2026-12-26
---

## Statement

PROVED. For real Schwartz \(f\) on \(\mathbb R^2\), put
\[
 \Omega_j=\sup_{|h|\le2^{-j}}\|f(\cdot+h)-f\|_\infty,\quad L_j=\log(e+j),\quad
 V_m=J\nabla(-\Delta)^{-1}m(\sqrt{-\Delta}),
\]
where \(J\) rotates by a right angle. For \(0<p\le1\) take \(m(r)=\log^p(1+\log(1+r^2))\), and \(m=1\) for \(p=0\). Then
\[
 \|\nabla f\|_2^2+\|D^2V_m f\|_2^2
 \le C_p\|\Delta f\|_1(\|f\|_\infty+\sum_{j\ge0}\Omega_j).
\]
The squared high-frequency contribution above \(c2^J\) is at most
\(C_p\|\Delta f\|_1[L_J^{2p}\Omega_J+\sum_{j>J}(L_j^{2p}-L_{j-1}^{2p})\Omega_j]\)
for a fixed sufficiently large \(c\), using \(J\) here as a scale index.

## Why it works

CHECKED. Subtract convolution with a smooth nonnegative unit-mass mollifier supported at radius \(2^{-j}\). The remainder has sup norm at most \(\Omega_j\) and Laplacian \(L^1\) norm at most \(2\|\Delta f\|_1\). Integration by parts bounds its gradient energy by their product. Above \(c2^j\) its Fourier multiplier has modulus at least half. This controls the whole unweighted tail. Summing shell differences against \(L_j^{2p}\) charges only increments. These tend to zero, and \((J+1)\Omega_J\le\sum_j\Omega_j\) gives uniform tail decay on bounded sets of the stated norms.

## Limits

This controls the Hessian term in the transport equation. Controlling the velocity gradient in sup norm uses the stronger weighted Dini sum. I did not replay the accompanying Lean project.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, untested. Look for an integrated shell tail of a gauge-invariant block response before paying a running logarithm. Reject if the Laplacian budget or the modulus sum diverges as the mesh shrinks.
- Three-dimensional Euler regularity (2026-12-26) — ARGUED. The same Fourier device can test a proposed velocity estimate. No bound here propagates the required modulus through vortex stretching.
