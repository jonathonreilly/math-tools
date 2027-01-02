---
name: Suppressing a mixed coefficient near a rank-one Hessian
does: Linearize a nonsmooth spectral operator with a small mixed coefficient and obtain a corner lower bound of degree arbitrarily close to two.
use_when: A reflected difference vanishes to higher than quadratic order but the usual differentiable corner lemma is unavailable.
kind: rigidity
field: Nonlinear elliptic PDE
status: proved
checked: CHECKED by hand, commutator identity, mixed-term bound and order of parameter choices
source: https://arxiv.org/pdf/2612.35799v1 Lemma 4.1, Eqs. 4.4–16 and Remark 4.3, pp. 13–17
found: 2026-12-26
---

## Statement

PROVED ([Lemma 4.1](https://arxiv.org/pdf/2612.35799v1#page=13)). Let \(F\) on real symmetric \(n\times n\) matrices be orthogonally invariant with increments between the infimum and supremum of \(\mathrm{tr}(A(X-Y))\) over \(\lambda I\le A\le\Lambda I,\ 0<\lambda\le\Lambda\). Put \(M_0=\kappa e_ne_n^t,\ \kappa>0\). For each \(X,Y\) there exists such an \(A\) representing \(F(X)-F(Y)\) exactly with
\[
 |A_{in}|\le (2\Lambda/\kappa)\max(\|X-M_0\|,\|Y-M_0\|),\quad i<n
\]
in operator norm.

PROVED consequence. Near zero in the open quarter-space \(x_1,x_n>0\) let \(w>0\) be \(C^2\), continuous and nonnegative up to the boundary, zero at the vertex. Suppose pointwise \(\mathrm{tr}(AD^2w)+b\cdot Dw-lw\le0\) with the above ellipticity, bounded \(b,\ l\ge0\) constant and \(A_{1n}\to0\). For every \(\epsilon>0\), \(w(r(e_1+e_n))\ge c_\epsilon r^{2+\epsilon}\) for all sufficiently small \(r>0\).

## Why it works

CHECKED. Smooth by radial convolution on matrix space. A mean-value derivative \(A\) at an intermediate \(M\) commutes with \(M\) by invariance. For projection \(P\) off \(e_n\),
\(\kappa PAe_n=PA(M_0-M)e_n+P(M-M_0)Ae_n\).
Pass to a convergent subsequence of matrices. No continuous coefficient selection is required.

In \(s=x_1-\tau|x|>0,\ t=x_n-\tau|x|>0\) use \((st)^\gamma,\ \gamma=1+\epsilon/2\). Dividing its second-order term by \(\gamma(st)^\gamma\) gives a lower bound of \(s^{-2}+t^{-2}\) times
\[
 (\gamma-1)\lambda(1-\tau)^2-\gamma(|A_{1n}|+3\Lambda\tau)-n\Lambda\tau .
\]
CHECKED use \(2/(st)\le s^{-2}+t^{-2}\). Choose \(\tau\) small, then radius small for the mixed term and drift. Compare a small multiple on the cap, with zero lateral values, by an interior minimum test.

## Limits

No exact quadratic bound. The paper's \(x_1x_n/\log(1/|x|)\) example explains why \(o(r^2)\) alone cannot contradict the result. I did not rebuild the boundary regularity that supplies \(O(r^{2+\alpha})\) in its application.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED possible diagnostic for a spectral effective action. Kill if the Hessian has several comparable normal modes or \(\kappa\) vanishes with the cutoff. No applicable scalar comparison equation identified.
