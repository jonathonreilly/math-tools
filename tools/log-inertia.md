---
name: Log-spectrum transport by first differences
does: Transfers adjacent gap statistics to absolute eigenvalues with dimension-free average logarithmic error.
use_when: A dense symmetric kernel depends on the later of two ordered indices.
kind: comparison
field: Spectral asymptotics
status: proved
checked: Codex checked the diagonal congruence, inverse norm and determinant budget
source: https://arxiv.org/pdf/2612.36887v1 Proposition 1.4, (1.3) and Lemma 8.1, pp. 3 and 12
found: 2026-12-28
---

## Statement

PROVED. For \(0<d_1<\cdots<d_M\), let \(H_{ij}=d_{\max(i,j)}\), \(w_i=d_{i+1}-d_i\) for \(i<M\), \(w_M=d_M\). Sort weights \(w_{(j)}\) and absolute eigenvalues \(\sigma_j\) decreasingly. The inertia is \((1,M-1)\) and
\[
 w_{(j)}/4\le\sigma_j\le M^2 w_{(j)},\qquad
 M^{-1}\sum_j|\log\sigma_j-\log w_{(j)}|\le2\log4 .
\]

## Why it works

CHECKED. Take \(V\) with columns \(e_i-e_{i+1}\), then \(e_M\). Direct differencing gives \(V^THV=\mathrm{diag}(-w_1,\ldots,-w_{M-1},w_M)\). Use \(\|V\|\le2,\ \|V^{-1}\|\le M\) in the singular-value ideal inequality in both directions. The determinant is unchanged in absolute value. Thus the log ratios sum to zero and their negative parts are individually bounded by \(\log4\). This eliminates the growing inverse norm from the average.

## Limits

The average says little about rare extremal eigenvalues. Zero gaps invalidate the logs. No check of the paper's partition limit laws.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED. No direct use. A transfer kernel would require a comparable factorization, and a bounded average logarithmic error does not isolate its largest excited eigenvalue.
