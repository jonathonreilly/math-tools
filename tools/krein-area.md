---
name: Integrated growth at Krein collisions
does: Recover the total area of unstable eigenvalue branches from the squared coupling norm.
use_when: Two finite Hermitian blocks have opposite metric signs and a relative scalar shift.
kind: algebraic
field: Non-Hermitian spectral theory
status: proved
checked: Assistant rederived the separating strip, residue and boundary limit by hand
source: https://arxiv.org/pdf/2612.36945 Appendix B, equations B1–B17, pp. 15–16
found: 2026-12-29
---

## Statement

PROVED. For Hermitian \(A\in M_n,B\in M_k\) and arbitrary complex \(W\in\mathbb C^{n\times k}\), put
\[
 L(z)=\begin{pmatrix}A&W\\-W^*&B+zI\end{pmatrix},\qquad
 h(t)=\sum_{\lambda\in\sigma(L(t))}(\Im\lambda)_+
\]
counting algebraic multiplicities. Then \(\int_{\mathbb R} h(t)\,dt=\pi\operatorname{tr} W^*W\).
For \(z=x+iy,\ y>0\), let \(F(z)\) be the sum of eigenvalues with imaginary part at least \(y\), minus \(kz+\operatorname{tr} B\). Then
\(\Im F(z)=\pi^{-1}\int yh(t)/((x-t)^2+y^2)\,dt\).

## Why it works

CHECKED. In the metric \(\mathrm{diag}(I,-I)\), an eigenvector \((u,v)\) satisfies \(\Im\lambda(\|v\|^2-\|u\|^2)=y\|v\|^2\). The open strip \(0<\Im\lambda<y\) is empty. Turn on \(W\) continuously to count exactly \(k\) roots above it. Their sum is analytic by a local Riesz projection even through collisions. Near infinity the high invariant subspace is a graph \(u=Xv\), with \(X=W/z+O(z^{-2})\) by the graph equation after division by \(z\). Its trace correction is \(-\operatorname{tr}(W^*W)/z+O(z^{-2})\). Close above and take imaginary parts. At the boundary all strictly positive imaginary parts enter and real collisions contribute zero by continuity of the root multiset. On compact intervals the matrix norm dominates, and the expansion controls the tails. The same argument with the two Cauchy kernels gives the second identity.

## Limits

ARGUED. The integral controls neither the position nor width of unstable intervals individually. The opposite signs matter. No random ensemble is needed here. I did not check the stationary bulk approximation or numerical calibration.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED, failed for direct transfer. The positive self-adjoint transfer matrix has zero such growth. Even an auxiliary indefinite pencil would need a lower estimate on a particular interval to yield pointwise information.
