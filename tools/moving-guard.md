---
name: Holomorphic compactness across moving holes
does: Small boundary values make zero extensions compact, and a sector condition with one surviving value forces exhaustion.
use_when: Holomorphic functions live on varying open sets and it is unclear whether an internal hole can persist.
kind: local-to-global
field: Several complex variables
status: proved
checked: CHECKED by Codex for the annular energy, winding argument and necessity of control at disappearing zeros.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Semialgebraic-universal-covers-of-normal-projective-varieties-September-24-2026/build/sections/quotient.tex#L318-L450 (§5, cutoff compactness) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Semialgebraic-universal-covers-of-normal-projective-varieties-September-24-2026/build/sections/quotient.tex#L451-L484 (§5, trapping)
found: 2026-12-26
---

## Statement

**PROVED.** On a complex manifold \(D\), let \(A_i\subset D\) be open and \(h_i\) holomorphic there with \(|h_i|\le C\). At **every** relative boundary point \(x\), require
\(\limsup_{A_i\ni z\to x}|h_i(z)|\le\epsilon_i\) with a single \(\epsilon_i\to0\). Extend by zero. A subsequence converges locally uniformly to a holomorphic function. If \(D\) is connected, all nonzero values lie in \(|\arg z|\le\theta<\pi/2\), and \(x_i\to x\in D,\ h_i(x_i)\to a\ne0\), every subsequential limit is nowhere zero and every compact subset lies in \(A_i\) eventually along the full sequence.

## Why it works

**PROVED.** On interior discs set \(\eta=2(\epsilon_i+1/i)\). Paste \(\max(|h_i|,\eta)\) to the constant \(\eta\). Its Riesz mass on smaller discs is bounded by integrating against a cutoff. Since \(\Delta|h_i|=|h_i'|^2/|h_i|\) away from zeros, the Dirichlet energy on \(2\eta<|h_i|<4\eta\) is \(O(\eta)\). Cut the function off smoothly in this annulus. The error is at most \(4\eta\), the new functions are bounded in \(W^{1,2}_{\rm loc}\), and their \(\bar\partial\) tends to zero in \(L^2_{\rm loc}\).

**CHECKED.** The derivative of the cutoff costs \(1/\eta\), canceled by the factor \(h_i\). Rellich gives only an \(L^2\) limit. Choose a subsequence with summable squared errors on an annulus, then a radius with trace convergence and bounded tangential energy on a further subsequence by Fubini and Fatou. Circle Sobolev compactness gives uniform trace convergence. Around a nonzero limit value trap the circle image in a small disc avoiding zero. On the region above a regular modulus level \(t\in(4\eta,5\eta)\), outer winding about any point outside that disc of modulus \(>t\) is zero, as is inner winding. The argument principle excludes all such values. The outer component cannot reach an inner boundary without crossing them. Near a zero use the maximum principle on the pasted modulus. Applying this subsequence test to any proposed failure gives local uniform convergence.

**PROVED.** Moving lines through pairs of approaching points give asymptotic equicontinuity in several variables. Apply compactness to the continuous cutoffs. The real part of any limit in the sector case is positive by the minimum principle and the seed. On each compact set it excludes zeros of the extensions.

## Limits

**CHECKED.** On the unit disc take \(A_i=\{|z|>1/i\}\), \(h_i=z\). Internal boundary values vanish uniformly and a seed survives, but the origin stays missing. The sector prevents this. I did not verify the source's global construction of all chart functions.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** A possible use would require bounded sector-valued functions of complex coupling with uniformly small values on the entire moving boundary. Positivity on real coupling gives neither. No use established.
- **ARGUED · Scaling limits of pseudoconvex domains (2026-12-26).** Test all internal boundary pieces, including artificial chart cuts, before inferring exhaustion. Open beyond the prepared charts.
