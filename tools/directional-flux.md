---
name: Directional resolution of angular flux
does: Recover each coordinate contribution to an angular shell flux even for a nondiagonal change of variables.
use_when: Only some current components are observable and the total alternating response is a flux.
kind: comparison
field: Topological band theory
status: proved
checked: Codex checked the endpoint cancellation and the projection by a change of variables. No device or band simulation checked.
source: https://arxiv.org/pdf/2612.37437v1 Eqs. (3)–(6), Supplement S.I and S.III.C, (S93)–(S101), PDF pp. 2–3, 14, 24–25
found: 2026-12-29
---

## Statement

PROVED · Let \(q\in\mathbb R^4\), \(d=d(q)\) a smooth coordinate map with invertible Jacobian \(J\) near a complete shell \(r=|d|=R>0\) carried diffeomorphically to the round sphere. Put \(n=d/r\), \(H=n^*\mathrm{vol}_{S^3}\). Let the gap be \(\Delta=cr\), \(c>0\). Assume the ambient three-form on the shell equals \(G=aH\) with constant \(a\), as alternating tensors on the full tangent space. For a single coordinate \(\mu\) set
\[
K_\mu=\int\delta(\Delta-cR)(\partial_\mu\Delta)dq_\mu\wedge G,
\quad b_\mu=\frac{\partial_\mu r}{r}(J^{-1}d)_\mu.
\]
No index sum. Integrate over the chart with fixed orientation. Then \(K_\mu=a\int_{r=R} b_\mu H\) with shell oriented by increasing \(r\), \(\sum b_\mu=1\). For invertible linear \(d\), every \(K_\mu=\frac14\sum_\nu K_\nu\).

## Why it works

CHECKED · In \(d\)-coordinates \(H\) is contraction of oriented volume by \(d/r^4\). Pullback gives the vector density \((\det J)J^{-1}d/r^4\). Pairing with \(dr\) uses \(dr(J^{-1}d)=r\). Linear \(d\) gives \(b_\mu=\sum_{ij}J_{i\mu}(J^{-1})_{\mu j}n_i n_j\), whose spherical mean is \(1/4\).

PROVED · In the paper the alternating sum kills symmetric contact terms. The two endpoint intermediate bands on resonance produce a multiple of \(V^{mn}\wedge d\Delta\wedge\overline{V^{mn}}\) for an interband velocity one-form \(V^{mn}\). CHECKED · Conjugation reverses its sign, so it contributes nothing to the real channel. Remaining cyclic band products retain spectral weights.

## Limits

Adding \(d\Delta\wedge\Lambda\) preserves total flux but can change each component. Nonlinear maps can yield signed weights. A measured fraction needs a nonzero total. The physical application also assumes constant occupations, distinct input frequencies and no intermediate resonances. No general quantization of the weighted sum follows.

## Tried on

- ARGUED · Yang–Mills (2026-12-29) — No use seen for the pressure. A four-coordinate alternating projection annihilates symmetric terms, including a scalar bulk contribution, without estimating the surviving scalar finite-size defect.
