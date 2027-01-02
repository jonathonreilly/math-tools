---
name: Matching compressed trace loss to heat escape
does: Bound an individual Dirichlet count by a phase volume discounted by free heat escape in sufficiently high dimension.
use_when: A leading Weyl bound needs an error proportional to the actual boundary loss, even when that loss is tiny.
kind: bound
field: Spectral geometry
status: proved
checked: CHECKED by Codex · verified radial overlap and projection loss, not the transport and index estimates
source: https://hexagonmath.org/2612.09612v1 · Main theorem, §2.1–2.5 and final two-resolvent estimate
found: 2026-12-29
---

## Statement

PROVED by the paper. For some absolute \(C,\gamma>0,d_0\) with \(Cd_0^{-\gamma}<1\), for every \(d\ge d_0\), open \(\Omega\subset\mathbb R^d\) of finite positive measure and \(E>0\), let \(N(E)\) count Dirichlet eigenvalues at most \(E\) with multiplicity. Put \(W=|\Omega||B_1|E^{d/2}/(2\pi)^d,\ \chi=1_\Omega\). Then
\[
 W-N(E)\ge (1-Cd^{-\gamma})W\left(1-\langle\chi,e^{d\Delta/(8E)}\chi\rangle/|\Omega|\right)
\]
with the free nonpositive Laplacian.

## Why it works

Scale to \(E=d/2\). In Fourier space project by \(P=\mathcal F\chi\mathcal F^{-1}\). Use \(g(\xi)=f(d/2-|\xi|^2)\), \(f(x)=e^{x/4}/(1+16e^{-x})\). CHECKED. The trace lost by squaring after compression is \(\|(I-P)gP\|_{HS}^2\). Log concavity bounds the translated overlap by the integral of \(f(d/2-|\xi|^2-a)^2\), \(a=|v|^2/4\). In radial coordinates call this \(R(a)\) after division by the ball volume. Integrating by parts with \(k=(f^2)'\) gives \(-d(R'+R)/2\ge k(-a)(d/(d+2)-16/25)\), using \(k(x-a)\le k(-a)e^{9x/4}\) for \(x\le0\) and monotonicity on the positive side. Thus overlap falls by \(e^{-a}\), giving the heat loss by Plancherel.

PROVED. In the reverse estimate dilate each level to the same sphere. Convex tangents give a common count by min–max. Average translations on patches to undo dilation, controlling the error of joining patches with paired resolvents. The radial volume ratios integrated against twice the level recover precisely the quadratic trace normalization.

## Limits

The upper estimate is the deep input. I checked neither the patch recombination nor a Lean replay. No numerical \(d_0\) supplied here. A Riesz mean alone cannot justify differentiation through jumps.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED · No direct use on a lattice with many links. Configuration dimension does not imply Euclidean translated multipliers with Dirichlet compression.
- Pólya’s conjecture (2026-12-29) · PROVED in the stated regime by the source. The loss in reversing the dilation is the first test for extension to smaller dimensions.
