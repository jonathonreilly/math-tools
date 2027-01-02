---
name: Recovering a vacancy determinant from finitely many slow modes
does: Reduces convergence of determinants in growing dimension to local covariance entries and one uniform Hilbert–Schmidt tail.
use_when: The propagator has oscillating mode phases and small omitted amplitudes but a growing number of orbitals.
kind: comparison
field: Open quantum dynamics
status: proved
checked: Codex checked the trace-norm error, determinant Lipschitz constant and phase cancellation
source: https://arxiv.org/pdf/2612.36939v1 Appendix C.1, (C1), pp. 9–10 and C.5, p. 11
found: 2026-12-28
---

## Statement

PROVED mechanism of (C1). Let \(B_L\) be contractions on finite-dimensional complex Hilbert spaces and \(0\le C_L\le I\). Suppose
\[
 D_{L,K}=\sum_{j\le K} d_{Lj}u_{Lj}u_{Lj}^*,\quad
 |d_{Lj}|\le1,\qquad
 \lim_{K\to\infty}\limsup_{L\to\infty}\|B_L-D_{L,K}\|_{\rm HS}=0
\]
in orthonormal modes available for all sufficiently large \(L\) at each fixed \(K\). Assume \(|d_{Lj}|^2\to e_j,\sum_j e_j<\infty\) and \(\langle u_{Li},C_Lu_{Lj}\rangle\to A_{ij}\) on fixed indices. Then \(A\) gives a positive contraction on \(\ell^2\), and with \(E=\operatorname{diag}(e_j)\),
\[
 \det(I-B_L C_L B_L^*)\to\det(I-E^{1/2}AE^{1/2}).
\]

## Why it works

CHECKED. Finite sections give \(0\le A\le I\). For \(D=D_{L,K}\), the covariance changes by at most \((\|B_L\|_{\rm HS}+\|D\|_{\rm HS})\|B_L-D\|_{\rm HS}\) in trace norm by expanding one factor at a time. The limsup of the prefactor stays bounded. Determinant of the complement is 1-Lipschitz in this norm on positive contractions. Differentiate the polynomial on the segment, where the adjugate eigenvalues are products of numbers in \([0,1]\), including at singular endpoints. In fixed dimension diagonal unitary conjugation removes all phases. Truncate \(E^{1/2}\) in Hilbert–Schmidt norm for the final limit.

## Limits

Pointwise mode convergence alone is insufficient. With \(B_L=L^{-1/2}I_L,C_L=I_L\) the limit is \(e^{-1}\), although all fixed amplitudes vanish. I did not check the full random localization or the band-edge asymptotics used to produce the tail.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED. Open, worth testing. Apply the squared Hilbert–Schmidt tail criterion directly to a normalized transfer half-power after projecting out the vacuum. Bound the omitted sum with multiplicities on each required rectangle. A family of \(L\) modes of squared size \(1/L\) kills a test based solely on individual decay. The [tail test](../coverage/2026-12-23.md) gives a sufficient bound on the first modes and a sharp bound on the omitted sum. The Wilson application uses no determinant identity.
