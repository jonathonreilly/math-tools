---
name: Flux cancellation on two triangles
does: Produces a nontrivial cycle gain invisible to the top normalized Laplacian eigenvalue.
use_when: One extreme spectral statistic is being used to certify trivial holonomy.
kind: counterexample
field: Spectral graph theory
status: proved
checked: CHECKED by Codex using determinant cycles, convexity below the candidate root and an explicit unbalanced example.
source: https://hexagonmath.org/2612.07646v2 §5, Theorem 5.2(a), pp. 11–12
found: 2026-12-28
---

## Statement

**PROVED.** On the simple diamond \(K_4\setminus\{34\}\) assign complex unit gains to directed edges with reverse gains conjugate. Let \(A\) be the Hermitian gain adjacency, \(D\) the ordinary degree diagonal, and \(L=I-D^{-1/2}AD^{-1/2}\). Let \(e^{is},e^{it}\) be products around \(1321\) and \(2412\). Put
\(k=4(\cos s+\cos t)-3\cos(s+t)-5\).
Then \(\lambda_{\max}(L)\) is less than, equal to, or greater than \(5/3\) according as \(k\) is positive, zero or negative.

## Why it works

**CHECKED.** The characteristic polynomial of \(I-L\) is
\[
p(z)=z^4-\tfrac79 z^2-\tfrac{\cos s+\cos t}{9}z+\tfrac{1-\cos(s+t)}{18}.
\]
Each edge transposition contributes its squared normalized weight, the two triangle orientations give each cosine, and the two perfect matchings compete with the four-cycle. At \(-2/3\) the value is \(k/54\). A negative sign forces a smaller root. For \(k\ge0\), \(\cos s+\cos t\ge1/2\), so \(p'(-2/3)<0\), and \(p''>0\) on the left ray. This rules out any smaller root. Taking \(s=t\) gives \(k=-2(3\cos s-1)(\cos s-1)\), so \(\cos s=1/3\) gives exact equality with nontrivial flux.

## Limits

**CHECKED.** This is an equality of a single extreme eigenvalue. Even the characteristic polynomials differ. The paper's further small signed examples were not checked.

## Tried on

- **Yang–Mills (2026-12-28), CHECKED as a negative test.** Embedding each gain as \(\operatorname{diag}(z,\bar z)\) in SU(2) gives the direct sum of the matrix and its conjugate after regrouping coordinates. Thus one such eigenvalue cannot certify flatness even for SU(2). This commuting example says nothing about the Wilson transfer spectrum or a mass gap.
