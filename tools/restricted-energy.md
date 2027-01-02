---
name: Energy tests from restricted quadratic positivity
does: Transfer a spectral inequality to a signed matrix by testing explicit rows of an approximate square root.
use_when: Quadratic positivity is available on a small class of vectors that need not contain eigenvectors.
kind: bound
field: Quantum information
status: proved
checked: CHECKED by Codex · rederived the polynomial tail and entrywise trace cost, without any protocol assumption
source: https://hexagonmath.org/2612.09610v2 · Consequences of Restricted Positivity, basic trace bounds and proof of the energy bound
found: 2026-12-29
---

## Statement

PROVED (row version). Let \(W\) be real symmetric of size \(n\) with \(\sum|W_{ij}|\le B\), \(0<gI\preceq\Gamma\preceq I\) real symmetric, \(R\) real square of norm at most one. For integer \(J\ge1\) set
\[
 D=\left[I-\sum_{j=1}^J2^{1-2j}\mathrm{Cat}_{j-1}(I-\Gamma)^j\right]R,
 \qquad \mathrm{Cat}_{j-1}=\binom{2j-2}{j-1}/j.
\]
If every row \(r\) of \(D\) satisfies \(rWr^T\ge-\epsilon\), then
\(\mathrm{Tr}(WR^T\Gamma R)\ge-n\epsilon-2B e^{-gJ}\).

## Why it works

CHECKED. The positive coefficients subtracted in the series for \(\sqrt{1-z}\) sum to one. For \(0\le z\le1-g\) the remainder is at most \(z^{J+1}\), and squaring costs at most twice that. Sum the row tests and charge the error entrywise using the operator norm. All polynomial coefficients have a common dyadic denominator, essential for the paper’s restricted test class.

## Limits

The paper takes \(B=n=2^m\) and proves availability of these rows using circuit closure. Only the matrix implication was checked here. A singular operator requires separate treatment of its nullspace.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED · Possible check for a finite projected moment problem. It assumes the spectral lower bound on the comparison operator. Kill it if row errors times dimension grow under refinement. No direct estimate on Wilson data.
