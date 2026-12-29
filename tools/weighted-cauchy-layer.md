---
name: A Cauchy inverse with separate bulk and collar gains
does: Solves a disc d-bar equation with a square-root gain on the linear term and a full inverse-frequency gain on a cubic collar.
use_when: High-frequency boundary data have growing amplitude and a shrinking nonlinear support.
kind: multiscale
field: Minimal hypersurfaces
status: proved
checked: CHECKED here, diagonal normalization, weight identities and both radial integrals
source: https://arxiv.org/pdf/2612.41446v1 §3, Lemma 10, pp. 9–12, used in Proposition 14
found: 2026-12-26
---

## Statement

PROVED. On the closed unit disc take \(\lambda\ge1,\ N\) a positive integer, \(A_z=1+N(1-|z|^2)\), \(W(z)=e^{-\lambda(1-|z|^2)}A_z^{-2}\). For continuous \(\mathbf C^2\)-valued \(f\) with \(|f|\le M_1W+M_2W^3,\ M_i\ge0\), set
\[
 Tf(z)=\frac1\pi\int_{\mathbb D}
 \frac{e^{2\lambda\bar\zeta(z-\zeta)}}{z-\zeta}
 \left(\frac{A_\zeta}{1+N(1-z\bar\zeta)}\right)^4 f(\zeta)\,dA(\zeta).
\]
Then \(Tf\) is continuous up to the boundary, \(\partial_{\bar z}Tf=f\) distributionally inside, and
\(\sup|Tf|/W\le 2M_1/\sqrt\lambda+8M_2/N\).

## Why it works

CHECKED. The added multiplier is holomorphic in \(z\) and one on the diagonal, so the Cauchy fundamental solution survives. The local singularity integrates to \(O(\epsilon)\) on an \(\epsilon\)-disc for fixed parameters. Write \(D=1+N(1-z\bar\zeta),\ r=|z-\zeta|\). Then \(|D|^2=A_z A_\zeta+N(N+1)r^2\). With one input weight and the inverse output weight the multiplier is bounded by \(e^{-\lambda r^2}\). Two extra weights bound it by \(\min(1,4/(N^2 r^2))\) since \(A_z\le2|D|\). The radial integrals with Cauchy denominator are \(\sqrt{\pi/\lambda}\) and \(2(2/N+2/N)\).

## Limits

The kernel depends on both parameters. There is no prescribed boundary value. For perturbation amplitude \(\sqrt{\delta N}\) the cubic correction relative to the amplitude is at most \(8\delta\), while a linear coefficient can be handled separately by increasing \(\lambda\). I did not verify the immersion limit.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use. The gain uses holomorphicity of the correction and a codimension-one radial collar. An arbitrary gauge-field large-deviation region has neither property.
