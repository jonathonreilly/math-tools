---
name: Height bounds by contracting an intersection wedge
does: Transfers simultaneous small linear forms on an unknown fixed subspace to a lower bound on a moving family of rows.
use_when: Auxiliary approximants span only a subspace and choosing a basis of its intersection may destroy height control.
kind: bound
field: Transcendence theory
status: proved
checked: Codex checked contraction, completion and exponent optimization
source: https://hexagonmath.org/2612.05855v1 §4, Proposition 1 and proof (6–7)
found: 2026-12-22
---

## Statement

PROVED · The determinant step in abstract form. Let \(\ell:\mathbb Q^R\to\mathbb C\) be injective and \(1\le s\le R,\ k=R-s\). Suppose \(\tau>k\) and for each sufficiently small \(\epsilon>0\) there is a fixed nonzero rational subspace \(V\) admitting for every sufficiently large \(Q\) an integral spanning basis (over \(\mathbb Q\)) of norm \(O(Q^{1+\epsilon})\) and \(|\ell|\le O(Q^{1-\tau+\epsilon})\). If \(s\) independent integral rows have norm at most \(H\) and values at most \(Y\) in modulus, then for any \(\delta>0\), for large \(H\),
\[
 Y\gg_\delta H^{-(s-1+sk/(\tau-k)+\delta)}.
\]
The paper supplies \(\tau=R/m\) by simultaneous Padé approximation in its E-value setting.

## Why it works

CHECKED · Let \(U\) span the rows and \(u=\dim(U\cap V)\). Contract their wedge by \(s-u\) integral forms from a fixed annihilator basis of \(V\), independent on \(U\). This leaves a nonzero integral \(u\)-vector \(B\) on the intersection. Commuting contraction by \(\ell\) to the front gives \(\|\iota_\ell B\|\ll H^{s-1}Y\). Complete with \(b=\dim V-u\le k\) auxiliary rows. On the fixed top exterior line contraction is injective. Integrality gives
\(1\ll H^{s-1}YQ^{b(1+\epsilon)}+H^s Q^{b(1+\epsilon)-\tau}\).
Take \(Q=H^\alpha\) with \(\alpha\) just above \(s/(\tau-k(1+\epsilon))\) and choose small slack.

## Limits

A moving \(V\) loses both the fixed forms and the uniform top-line constant. The second term is absent if \(b=0\). I did not check the differential lattice and Padé construction.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · No use seen. There is no discrete height floor for the Wilson integral, and dimension-dependent constants would need new estimates.
