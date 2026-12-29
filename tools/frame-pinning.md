---
name: Pinning amplitudes near a tight product basis
does: Bound squared weight drift by squared fit error and the square of total alignment defect.
use_when: A concave amplitude penalty rewards imbalance and the Hessian has extra null directions.
kind: rigidity
field: Tensor optimization
status: proved
checked: CHECKED by Codex the reshaping, cross-term factorization and off-diagonal frame bound.
source: https://arxiv.org/abs/2612.39951 Appendix C Proposition C.1 and Lemmas C.6–C.8, pp. 20–22
found: 2026-12-26
---

## Statement

PROVED. In real \(n\times n\) matrices, \(n\ge2\), write \(T=\sum_{ijk}E_{ij}\otimes E_{jk}\otimes E_{ki}\) and \(K=n^3\). Let \(0<p\le1,\ 0<\gamma\le1/8\) and \(s\in[3/4,1)\) solve \(1-s=\gamma p s^{p-1}\). For any finite width at least \(K\), let \(X_r=\lambda_rx_r\) with \(\lambda_r\ge0\) and \(x_r\) a tensor product of three unit Frobenius matrices. Require the first \(K\) terms each within \(\rho\) in Frobenius norm of its corresponding summand of \(sT\), and \(\Lambda=\sum_{r>K}\lambda_r\le\rho\). For sufficiently small \(\rho>0\) depending only on \(n\), put \(D=\sum_rX_r-sT,\ \epsilon_r=1-\langle T,x_r\rangle\). Then
\[
 \sum_{r\le K}(\lambda_r-s)^2
 \le4\|D\|_F^2+C_n\big[\Lambda^2+(\sum_{r\le K}\epsilon_r)^2\big].
\]

## Why it works

Replace each active unit by the nearest aligned triple \(y_r=(ab^t)\otimes(bc^t)\otimes(ca^t)\) with unit vectors. Lemma C.6 bounds the squared factor distance \(m_r^2\) by \(C_n\epsilon_r\). CHECKED. Reorder the six indices into rows \((i,j,k)\) and columns \((k',i',j')\) in \(A_{ii'}B_{jj'}C_{kk'}\). This sends \(T\) to \(I\) and \(y_r\) to \(v_rv_r^t,\ v_r=a\otimes b\otimes c\). For \(V=[v_r]\) near identity, \(V\operatorname{diag}(\lambda)V^t=sI+E\) implies \(\|\operatorname{off}((V^tV)^{-1})\|_F\le\|V^{-1}\|^2\|E\|_F/s\). Multiply back by the Gram matrix and invert the diagonal part to control its off-diagonal norm too.

Pair back against \(y_r\). Other aligned terms cost squared overlaps. Even a first-factor error \(\alpha_q\) pairs as \(\langle\alpha_q,a_rb_r^t\rangle(c_q\cdot c_r)\langle v_q,v_r\rangle\). This extra overlap makes the accumulated errors quadratic in distances. Absorb small multiples of \(\|D\|^2\) as in C.8.

## Limits

A square near-basis and small total inactive mass matter. The argument loses dimension-dependent constants. I did not verify the tubular estimate C.6 or every absorption constant.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED · No direct use. A frame at fixed dimension supplies no multiplicity control under lattice refinement.
