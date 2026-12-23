---
name: Scale-weighted Jensen obstruction to averaging
does: Detect when averaging local logarithmic valuations fails to preserve direct sums.
use_when: Each member uses its own positive log-sum-exp scale and all calibration tests pass.
kind: counterexample
field: Asymptotic tensor spectra
status: proved
checked: Codex checked the reweighting and strictness on a noncollinear triple
source: https://hexagonmath.org/2612.05476v2 Theorem 1.6.3(2), pp. 19–20
found: 2026-12-22
---

## Statement

PROVED in the directional setting. CHECKED general form. On a probability space let \(c>0\), \(0<\delta<\infty\) almost surely, \(\delta,x,y\) integrable real quantities. Define \(M_s(x,y)=s\log_2(2^{x/s}+2^{y/s})\) for \(s>0\), \(h=c\mathbb E\delta\). Then
\[
 c\mathbb E M_\delta(x,y)\ge M_h(c\mathbb E x,c\mathbb E y),
\]
with equality precisely for \((y-x)/\delta\) constant almost everywhere.

## Why it works

CHECKED. Subtract \(c\mathbb E x\), divide by \(h\) and take probability density \(c\delta/h\). Both sides are now compared by strict convexity of \(\log_2(1+2^t)\). In the paper take uniform projection directions for a noncollinear triple \(a,b,c_0\), projected diameter as scale and the projected lengths of \(ab,ac_0\) as \(x,y\). Orthogonality to each edge in turn gives normalized gaps of opposite signs, persisting on open sets. The projected valuations can reproduce distances and widths yet fail the sum axiom.

## Limits

The common calibration factor must multiply the scale too. This only obstructs that averaging procedure. The construction and uniqueness of one-dimensional tensor valuations are CITED inputs, not required for the scalar inequality.

## Tried on

- ARGUED — Yang–Mills (2026-12-22), diagnostic only. Averaging sector-dependent pressures before combining sectors loses this Jensen defect. Test two sectors with unequal normalized logarithmic differences. There is no estimate of the needed small defect here.
