---
name: Projection bounds with repeated direction labels
does: Force a large projected covering count for neighbors of one full label from a weighted incidence graph.
use_when: A direction can have many labels with different neighbor sets and only its pushforward distribution is regular.
kind: bound
field: Geometric measure theory
status: proved
checked: CHECKED by Codex, retained counts, multiplicities and loss order in the sampling reduction
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Bochner-Riesz-Multipliers-in-Three-Dimensions-September-24-2026/Bochner-Riesz-Multipliers-in-Three-Dimensions-September-24-2026.pdf §3
found: 2026-12-26
---

## Statement

**PROVED** Fix bounded point and slope domains, \(0<d\le2,\ 0<s\le1,\ \alpha>0\). There exist \(\eta,\rho_0>0\) such that for \(0<\rho<\rho_0\), take finite probabilities \(\mu\) on planar points and \(\nu\) on tags \(b\) with slope \(a(b)\). Require
\[
 \mu(B(x,r))\le\rho^{-\eta}r^d,\quad (a_*\nu)(I_r)\le\rho^{-\eta}r^s
 \quad(\rho\le r\le1)
\]
for all balls and length-\(r\) intervals. A graph \(G\) has product mass \(q\ge\rho^\eta\). If each tag's neighbors project by \(x_2-a(b)x_1\) into at most \(M\) length-\(\rho\) intervals, then \(M\ge\rho^{-\min(1,d,(d+s)/2)+\alpha}\).

## Why it works

**CHECKED** Sample independently \(N=\lceil\rho^{-d}\rceil\) points and \(Q=\lceil\rho^{-s}\rceil\) whole tags. Binomial tails simultaneously bound occupancies by \(C\rho^{-3\eta}(r/\rho)^{d}\) and its slope analogue outside a superpolynomially small event. Since edges are at most \(NQ\), some good sample has at least \(qNQ/2\) incidences. Prune point degrees below \(qQ/4\), take one survivor per finest square, then identify grid tubes through each point. Slope occupancy bounds multiplicity. There remain \(\gtrsim q\rho^{3\eta}N\) points and \(\gtrsim q\rho^{3\eta}Q\) tubes per point. Equalize by dyadic selection. Relative nonconcentration losses are \(\rho^{-O(\eta)}\).

**CITED** Discrete Ren–Wang gives at least \(\gtrsim \rho^{-\min(1,d,(d+s)/2)+\alpha/4}\) times the common tube degree in distinct tubes, for sufficiently small input loss. The upper bound is \(CQM\), since each sampled tag has its own projection cover. Choose \(\eta\) after \(\alpha\) and then shrink \(\rho_0\).

## Limits

**ARGUED** Merging labels before sampling can inflate a cover. A dependent incidence law of mass \(m\) dominated by \(K\mu\otimes\nu\) gives only \(q\ge m/K\). A Shannon entropy bound alone does not provide the required all-scale concentration. I did not verify the external incidence theorem.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26) · No direct use seen. A planar affine projection with regular slopes and subpower losses has no identified role in the fixed threshold.
- **ARGUED** Higher-dimensional restriction (2026-12-26) · Untested. Try two-dimensional slices keeping all auxiliary packet labels. Reject if conditioning concentrates slopes at any intermediate scale.
