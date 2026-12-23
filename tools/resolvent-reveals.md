---
name: Resolvent budget for successive information reveals
does: Bounds the sum of squared mean changes visible to a commuting algebra along a positive operator martingale.
use_when: Conditional positive densities are bounded but individual refinements have no useful uniform size.
kind: multiscale
field: Operator algebras and communication complexity
status: proved
checked: Codex rederived the positive remainder, logarithmic derivative and endpoint errors
source: https://hexagonmath.org/2612.05869v1 §5.2, Lemma 8, equations (14)–(16), p. 11
found: 2026-12-22
---

## Statement

PROVED in the protocol setting · CHECKED finite-probability version before undoing smoothing. Let \(h_i\) be a finite martingale of operators on a Hilbert space over a finite probability tree, \(\tfrac12 I\le h_i\le DI,\ D\ge1\), with \(\langle\xi,h_i\xi\rangle=1\) on each branch for a fixed unit vector. Every value commutes with a fixed unital star algebra \(\mathcal B\). Write
\(\|\lambda_T\|=\sup_{S\in\mathcal B,\|S\|\le1}|\langle\xi,TS\xi\rangle|\).
For any fixed sublist of \(m\) increments \(H_i=h_i-h_{i-1}\), and \(0<a<b\),
\[
 \left(\sum_i(E\|\lambda_{H_i}\|)^2\right)^{1/2}
 \le 2\log(b/a)+\sqrt m(4Da^2+2D^2/b).
\]

## Why it works

CHECKED · Set \(h=h_{i-1}, k=h_i,\ H=k-h,\ R=s(s+h)^{-1}\), with \(R'\) the same expression for \(k\). Then
\[
 s(R'-R)=-RHR+RH(s+k)^{-1}HR .
\]
Conditional expectation kills the first term. The positive terms telescope in expectation against \(\xi\), bounded by one since \(s(I-R_{\rm initial})\le h_{\rm initial}\). Thus the sum over selected steps of \(E\|(s+k)^{-1/2}HR\xi\|^2\) is at most one.

Differentiate \(RHR\) in \(\log s\), obtaining \(JHR+RHJ,\ J=R-R^2\). Move the commuting test across one factor. Cauchy–Schwarz costs twice the preceding norm times \(\|(s+k)^{1/2}J\xi\|\). The latter has conditional mean square at most one by \(J(s+h)J\le h\). Integrate the Euclidean norm of the mean bounds. At \(a\), \(\|R\|\le2a\). At \(b\), \(\|I-R\|\le D/b\). Since \(\|H\|\le D\) these give the displayed errors.

## Limits

The mean is inside the square. There is no pathwise conclusion. Neither varying the tested algebra with the sample nor replacing commuting tests by arbitrary operators is justified by this derivation. I did not audit the protocol's depth induction.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · Open. Reveal nested gauge-invariant boundary data and test on a separated commuting region. First check domination of the conditional states by a common reference after smoothing. If \(\log D\) scales with boundary area, this budget loses uniformity. Even a uniform square sum needs an argument selecting a useful scale and controlling multiplicities.
