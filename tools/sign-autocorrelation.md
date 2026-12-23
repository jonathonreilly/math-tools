---
name: Rounding flat circulant amplitudes to signs
does: Turns near uniform mixing into impossible exact integral autocorrelations.
use_when: A unitary circulant has reflection symmetry and a fixed phase on each parity class.
kind: counterexample
field: Quantum walks
status: proved
checked: Codex checked the parity involution and the exceptional order four.
source: https://arxiv.org/pdf/2612.33602 §§2–3 pp. 3–4, Theorem 1.1
found: 2026-12-22
---

## Statement

PROVED — Let \(n=2m\ge6\), \(H_{jk}=c(j-k)\) on cyclic indices, \(c\) real and even, zero on all even residues. For each real \(t\),
\[
\max_j\left||(\exp(-itH))_{j0}|^2-1/n\right|\ge 1/n^2.
\]

## Why it works

The first column times \(n\) equals \(r_j\) on even indices and \(ir_j\) on odd ones, with \(r_j=r_{-j}\) real, by the power series. Column orthogonality gives \(\sum r_jr_{j+l}=0\) for nonzero even shifts. Violation would put every \(r_j^2\) strictly within 1 of \(n\), so each product differs from \(n\sigma_j\sigma_{j+l}\) by less than 1 for \(\sigma=\operatorname{sign}r\). Summing forces each even nonzero sign correlation to vanish by integrality.

CHECKED — Write \(\sigma=1-2b\) and \(B=\sum b\). Correlations equal \(n\bmod4\). When \(4\mid n\), the correlation at \(-2e\) for \(e\ne0,m\) forces \(\sum_j b_j b_{2e-j}=B-n/4\). Only \(e,e+m\) are fixed by the reflection. Thus \(\sigma_e\sigma_{e+m}\) is constant outside \(0,m\). The two exceptions cannot cancel \(n-2\) equal signs at the even shift \(m\).

## Limits

At \(n=4\) the symmetric signs \(1,1,-1,1\) have zero correlation at shift two. Odd cycles lose the parity constraint. The quantitative error shrinks with order. No external formalization replayed.

## Tried on

- Yang–Mills (2026-12-22) — Failed as a transfer estimate. Imaginary-time evolution does not have orthogonal columns. Even the resulting error scale vanishes with dimension.
