---
name: Factorial locality from forced thermal zeros
does: Bound a Laurent coefficient decay exponent by counting poles of a thermal multiplier in an annulus.
use_when: A stationarity identity eliminates the coherent drift and leaves a nonzero holomorphic factor times a meromorphic function.
kind: rigidity
field: Harmonic reservoirs
status: proved
checked: CHECKED by Codex on the exterior root count, annular exponent comparison and attaining series. No unbounded-generator domains verified.
source: https://hexagonmath.org/2612.07515v1 — Factorial converse and attaining bath sections, especially the thermal pole identity · [TeX 21](../work/21.txt) lines 120, 156, 185, 207, 224
found: 2026-12-27
---

## Statement

PROVED, scalar core. Let \(w(z)=\sum_{-d}^d w_jz^j\), \(w_j=w_{-j}\) real, \(d\ge1,\ w_d\ne0\), \(w>0\) on the unit circle. Let \(\beta>0,\ g(x)=\coth(\beta\sqrt x/2)/(2\sqrt x)\). Suppose Laurent symbols \(b,\gamma\) with \(\gamma\not\equiv0\) obey \(b=4wg(w)\gamma\) a.e. on the circle and, for each \(0<a'<a\), both coefficient sequences are bounded by \(C\exp(-a'|r|\log(2+|r|)+B|r|)\) with constants allowed to depend on \(a'\). Then \(a\le2/d\).

## Why it works

The source adds \(w\) times the position equation to the momentum equation after reflection averaging. For covariance \(\mathrm{diag}(g,wg)\) and diffusion \(D\), this gives \(b=wD_{qq}+D_{pp}\), \(\gamma=-\mathrm{tr}(A)/2\) for the drift \(A\). Noise Gram positivity excludes zero damping identically when noise density is positive. A convolution of two amplitude envelopes preserves every smaller exponent by convexity.

CHECKED. Both symbols extend to the punctured plane. Thermal poles at \(-(2\pi n/\beta)^2,\ n\ge1\), force zeros of \(\gamma\) at every preimage. Rescaling by \(n^{2/d}\) gives \(d\) simple exterior roots for large \(n\), hence order at least \(R^{d/2}\) zeros inside \(R/2\). CITED annular Jensen between a fixed zero-free circle and \(R\) bounds that count by \(O(\log R+R^{1/a'})\) via maximizing the Laurent terms. Let \(a'\uparrow a\).

Sharp scalar example with \(t=\beta/4\), \(C=\cosh(t\sqrt w)\), \(T=\sinh(t\sqrt w)/\sqrt w\), is \(\gamma=2wCT,\ b=2w(C^2+wT^2)\). Powers \(w^n\) reach distance at most \(nd\) with denominators of order \((2n)!\).

## Limits

A disk argument through zero is invalid. Use real-space imaginary coefficients before continuation. A coherent drift alone need not supply a nonzero factor.

## Tried on

- Yang–Mills (2026-12-27) · ARGUED. No direct use. An exact meromorphic relation and a pole count for a blocked gauge observable would be needed first. The free harmonic source cannot supply an SU(2) distinction.
