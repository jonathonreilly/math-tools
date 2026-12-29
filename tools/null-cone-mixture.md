---
name: Independent directions without independent blocks
does: Use a hidden covariance sign to make an independent companion for every projection while excluding affine product structure.
use_when: A conjecture promotes direction-dependent independence to a single global decomposition.
kind: counterexample
field: Characterization of distributions
status: proved
checked: CHECKED by Codex on the mixed quartic, null cone and invariant-subspace contradiction. No general mixture classification checked.
source: https://hexagonmath.org/2612.07516v1 — Section on the indecomposable example, Proposition 5.1 and Theorem 5.2 · [TeX 22](../work/22.txt) lines 313, 334
found: 2026-12-27
---

## Statement

PROVED. For \(d\ge4,\ A=\mathrm{diag}(I_2,-I_{d-2}),\ 0<\epsilon<1\), mix the two centered Gaussians of covariance \(I\pm\epsilon A\) equally. Projections along \(a,b\) are independent exactly when
\(a^Tb=a^TAb=0,\ (a^TAa)(b^TAb)=0\).
Every nonzero direction has a nonzero independent partner. No invertible affine change splits the law into two nonempty independent blocks.

## Why it works

CHECKED. Covariance is \(I\). The log characteristic function adds \(\log\cosh(\epsilon x^TAx/2)\) to \(-|x|^2/2\). Put \(r=a^TAa,q=b^TAb,h=a^TAb\). The mixed quartic at \(sa+tb\) forces \(rh=qh=0,\ rq+2h^2=0\). Hence \(h=rq=0\), which also gives exact factorization. Choose in each sign block a unit vector perpendicular to the corresponding part of \(a\). Their concatenation is a null partner.

Independent blocks would give orthogonal complementary coefficient spaces invariant under \(A\), with one totally null. Polarization puts its image in its orthogonal complement too, contradicting invertibility.

## Limits

Both sign blocks need dimension at least two for this recipe. Gaussian one-dimensional projections can coexist with a common hidden variable.

## Tried on

- Yang–Mills (2026-12-27) · ARGUED. Use only to falsify an inference from individually chosen decorrelating observables to independent sectors. No direct Wilson realization.
- Rao's projection classification in dimension four (2026-12-27) · PROVED by the source as a counterexample to compulsory splitting. Classification beyond this family is open there.
