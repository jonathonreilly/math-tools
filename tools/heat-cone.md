---
name: Relative chord loss by heat comparison
does: Control the fractional loss of a chord using later horizontal reach and an upper speed multiplier.
use_when: Additive parabolic errors swamp the thickness of a very thin convex body.
kind: comparison
field: Geometric evolution
status: proved
checked: Codex checked the sign, heat moment and addition of the two graph estimates
source: https://arxiv.org/pdf/2612.40253v1 Lemma 4.2 pp. 8–9
found: 2026-12-26
---

## Statement

PROVED · In a smooth nested flow of closed convex plane curves with inward normal velocity \(a\kappa,\ 1\le a\le\lambda\), tending to a point at time \(T\), use remaining time \(\tau=T-t\). Write \(h(x,\tau)\) for vertical chord length. If \(0<\tau\le\sigma\le T\) and \([-r,r]\), \(r>0\), lies strictly inside the horizontal projection at remaining time \(\tau\), then
\[
0\le h(0,\sigma)-h(0,\tau)
\le \frac{2h(0,\sigma)}r\sqrt{\lambda(\sigma-\tau)/\pi}.
\]

## Why it works

Join two points at \(x=\pm r\) in the later body by an affine segment \(b\) that persists throughout. Write the upper graph in elapsed time \(s\) as \(U\). CHECKED · Concavity gives \(U_s=aU_{xx}/(1+U_x^2)\ge\lambda U_{xx}\). Evolve the whole-line tent \(b(x)+(U(0,0)-b(0))(1-|x|/r)\) by heat diffusivity \(\lambda\). It starts below the graph on the interval and decreases by concavity, preserving the comparison at the sides. At the center it loses the initial excess times \(\mathbb E|N(0,2\lambda s)|/r=2\sqrt{\lambda s/\pi}/r\). Reflect the lower graph and add. The affine offsets cancel.

## Limits

The later reach is essential. If \(2\sqrt{\lambda(\sigma-\tau)/\pi}\ge r\) the estimate is vacuous. I did not check the global weighted depth constants or existence appendix.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED · No use seen without concavity, a scalar parabolic comparison and a persistent two-sided chord. These are missing for the difference of log partition functions.
