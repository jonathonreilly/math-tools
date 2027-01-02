---
name: One trace-class weight for a family of commutators
does: Build a positive weight controlling conjugation and all normalized commutators at a prescribed trace cost.
use_when: Several averages must share the same positive regularizer and the error operators are trace class.
kind: bound
field: Operator theory
status: proved
checked: CHECKED by Codex · checked both polar factors, the trace series and the adjoint requirement
source: https://hexagonmath.org/2612.09612v1 · Final section, A common positive operator
found: 2026-12-29
---

## Statement

PROVED (abstracted). Let \(S=S^*\) be bounded, \(B_0\ge0\) trace class, and \(\phi_j\) a countable adjoint-closed family of contractions with equal weights for adjoint partners. Let \(D_j=[\phi_j,S]\), \(\tau_j>0,\ r=\sum\tau_j<1,\ \sum\tau_j\|D_j\|_1<\infty\). There is \(B\ge B_0\) of trace at most
\[
 (\mathrm{Tr}B_0+\sum\tau_j\|D_j\|_1)/(1-r).
\]
For \(C=B+\delta I,\ \delta>0\),
\(\|C^{\pm1/2}\phi_j C^{\mp1/2}\|\le\tau_j^{-1/2}\) and \(\|C^{-1/2}D_j C^{-1/2}\|\le\tau_j^{-1}\).

## Why it works

CHECKED. Iterate \(B=B_0+\sum\tau_j(|D_j|+\phi_j B\phi_j^*)\) from zero. The linear part contracts trace norm by \(r\). Each positive summand is dominated by the limit. The same holds for \(\tau_j\phi_j C\phi_j^*\) relative to \(C\). Apply the partner inequality and adjoint to reverse the powers. Since \(D_{j^*}=-D_j^*\), both absolute values are controlled. Factor \(D_j=|D_j^*|^{1/2}U_j|D_j|^{1/2}\) to obtain the last assertion.

## Limits

Summability costs a power per family of modes. The source takes weights proportional to \(L^{-2}(1+|k|)^{-4}\) in two Fourier dimensions across \(O(L^2)\) frames. I did not verify the paper’s input estimates on trace norms.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED · Untested. On a blocked transfer space use the same weight for several bounded local multipliers. Test the trace cost divided by the vacuum power for one translated family. A volume divergence at fixed physical size, or shrinking weights that undo the estimate, kills this version.
