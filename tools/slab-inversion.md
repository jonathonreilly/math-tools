---
name: Gibbs reconstruction from two layers
does: Recovers an entire Gibbs law from one adjacent pair of layers using an injective boundary kernel.
use_when: Each exposed variable has just one missing neighbor and a known conditional density.
kind: local-to-global
field: Statistical mechanics
status: proved
checked: CHECKED by Codex by disintegration and polynomial density, including the temporal gauge application.
source: https://hexagonmath.org/2612.07648v1 §3.2, Lemma 3.3, p. 5 and kernel (8) on p. 3
found: 2026-12-28
---

## Statement

**PROVED.** For unit spins in \(\mathbb R^N,\ N\ge2\), on \(\mathbb Z^d,\ d\ge1\), Haar probability on the sphere and nearest-neighbor density proportional to \(\exp(\beta\sum_{\langle x,y\rangle}s_x\cdot s_y)\), \(0<\beta<\infty\), equality of two Gibbs laws on layers 0 and 1 implies equality everywhere. No translation symmetry is needed.

**CHECKED extension.** Intralayer terms may be arbitrary fixed positive continuous finite-range factors, and layer sites may have finitely many types. It suffices that on every finite exposed patch the product crossing kernel separates finite signed measures. The interior reference measure must have full support on a compact spin space.

## Why it works

**CHECKED.** With patch spins \(s\), unknown predecessors \(t\), and remaining observed slab \(\eta\), the conditional density is \(w_\eta(s)k(s,t)/Z_\eta(t)\), because the kernel given the whole exterior depends only on these variables. Here \(Z_\eta(t)=\int w_\eta(s)k(s,t)\,ds\). Divide the observed density given \(\eta\) by \(w_\eta\). This determines the transform of \(\rho(dt)=P(dt\mid\eta)/Z_\eta(t)\), everywhere by continuity. A signed difference with zero transform has zero kernel energy. For \(k=\prod_i e^{\beta s_i\cdot t_i}\) this energy is a sum of squares of all tensor moments with strictly positive coefficients. Polynomial density forces the difference to vanish. Restore \(Z_\eta\), then use the conditional density to recover the joint law. Exhaust a layer by patches, alternate ends and iterate.

## Limits

**CHECKED.** At \(\beta=0\) the transform has rank one. For positive coupling the infinite-dimensional operator is compact, so inversion need not be bounded. Matching a few low moments does not give equality of layers.

## Tried on

- **Yang–Mills (2026-12-28), CHECKED for identification, failed for a uniform inverse.** In infinite time, fix temporal gauge by parallel transport from time zero. Spatial links are unit quaternions. Their temporal plaquettes have precisely this kernel and spatial plaquettes enter \(w_\eta\). See [the transfer tests](../coverage.md#transfer-tests) for the conditional-law justification, periodic seam restriction and a gauge-invariant stability obstruction. A finite periodic time circle cannot simply drop its holonomy.
- **ARGUED.** For the classification of nonperiodic Gibbs states of vector magnets, one can now focus on the adjacent-layer law. This does not classify such marginals.
