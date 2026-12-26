---
name: Quadratic comparison after shifting the minimizer
does: Convert a linear Laplace bound into a quadratic one charging only eigenvalues below the reference precision.
use_when: An indefinite correction has a positive total Hessian and the linear source is too large to estimate separately.
kind: comparison
field: Log gases and probability
status: proved
checked: Codex rederived the finite dimensional inequality including its localized version. The empirical Sobolev cutoff and source bounds are unverified.
source: 237.03 integration of a compensated quadratic cost https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Cylinder-loop-weights-and-planar-nesting-September-26-2026/build/sections/03_reference.tex#L261-L366
found: 2026-12-22
---

## Statement

**PROVED** (finite test space). Let \(Q\) take values in real Euclidean space, \(\log\mathbb E e^{u^T Q}\le A+\|u\|^2/2\) for all real \(u\). For real symmetric \(F>0\), real \(c,l\), put \(V=c+l^TQ+Q^T(F-I)Q/2\). Then
\[
 \log\mathbb E e^{-V}\le -c+\tfrac12 l^T F^{-1}l + A
       +\tfrac12\sum_{\lambda_i(F)<1}\log(1/\lambda_i(F)).
\]
The same argument applies to a subprobability. In particular, if the sharper loss \(A'\) holds only for \(\|u-Q_*\|\le R\), \(Q_*=-F^{-1}l\), one may replace \(e^A\) in the exponentiated bound by
\(e^{A'}\Pr(\|Y\|\le R)+e^A\Pr(\|Y\|>R)\), where \(Y\) is Gaussian of covariance \(J(I-J)^{-1}\), \(J=(I-F)_+\), and mean zero.

## Why it works

**CHECKED** Put \(m=c-l^TF^{-1}l/2\). Expanding gives
\[
 -V=-m+Q_*^TQ-\|Q_*\|^2/2-(Q-Q_*)^T(F-I)(Q-Q_*)/2.
\]
Bound only the last term by its positive part. Linearize it with \(G\sim N(0,J)\). Applying the source inequality at \(Q_*+G\) cancels both the cross term and constant square. Integrating \(e^{\|G\|^2/2}\) costs \(\det(I-J)^{-1/2}\) and leaves exactly the tilted law \(Y\). For standard Gaussian \(Q\) and \(F\le I\), equality holds at \(A=0\).

## Limits

A negative or zero eigenvalue of \(F\) can destroy integrability. A small low-mode determinant can consume the whole estimate. In infinite dimension the source proof uses smooth compensated kernels, a trace class perturbation, a strictly positive lower bound and finite test truncations. Do not assign separate divergent energies to empirical measures.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, untested. After isolating a common extensive term in two blocked actions, use this on the fluctuation modes of a seam. First compute the relative Hessian in the physical subspace and sum \(-\log \min(1,\lambda)\) with multiplicities. Reject a comparison paying an uncanceled area cost or requiring linear source bounds only near zero when \(Q_*\) is large. The selective input would have to be a Wilson-specific source or Hessian estimate.
