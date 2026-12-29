---
name: Frequency selection before removing a regulator
does: Extract a small oscillatory branch without separately taking limits of larger competing branches.
use_when: A regulated expansion converges only in total and each demodulated summand is locally analytic.
kind: comparison
field: Real-time asymptotic analysis
status: proved
checked: CHECKED the Taylor order, tail and Fourier moment signs by hand.
source: https://doi.org/10.5281/zenodo.25651426 §9, equation (9.1) and proof of Theorem 1
found: 2026-12-26
---

## Statement

PROVED mechanism. CHECKED finite version. Let \(F_h\) be uniformly bounded on the real line, tending pointwise to \(F\). For large \(t\) on \(|u-t|\le t/2\) suppose
\(F_h(u)=\sum_{j=1}^m e^{-i\lambda_j u} A_{j,t,h}(u)+O(t^{-D})\)
uniformly in \(h\), with distinct fixed real frequencies, \(D>0\), and each amplitude analytic and bounded by \(Ct^P\) on \(|u-t|\le3t/4\). Choose smooth compactly supported \(\chi\) equal to one near \(\lambda_k\), zero near the others, with \(\chi(x)=\int\widehat\chi(v)e^{ivx}dv\). Then
\[
 \limsup_{h\to0}\left|\int\widehat\chi(v)F(t-v)\,dv-e^{-i\lambda_k t}A_{k,t,h}(t)\right|=O(t^{-D}).
\]

## Why it works

CHECKED. Cut the integral at \(t/2\). Taylor expand to degree \(L-1\), \(L>P+D\) positive integral. The remainder costs \(O(t^{P-L}|v|^L)\). Extend the polynomial terms back to the line using Schwartz decay. Each moment gives \(i^{-\ell}\chi^{(\ell)}(\lambda_j)\), so only the desired constant survives. Pass to the limit in the total convolution.

## Limits

No separate amplitude convergence is implied beyond the error. Colliding frequencies or regulator-dependent growth of the analytic bound can destroy the estimate. No independent verification of its scattering hypotheses.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No direct use seen. Assuming a cutoff-independent window isolating the vacuum risks assuming the very gap sought.
