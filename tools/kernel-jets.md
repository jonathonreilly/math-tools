---
name: Low-degree polynomial kernels on translated jet grids
does: Recover most of the kernel on average, including all square-free infinitesimal directions, with degree independent of matrix size.
use_when: A polynomial matrix has modest coordinate degrees but its maximal minors are too large for pointwise interpolation.
kind: algebraic
field: Finite-field linear algebra
status: proved
checked: Codex checked multiplicity losses and the tensor product Hermite sampling factor.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000211-partition-rank-vs-analytic-rank/partition-rank-vs-analytic-rank.pdf (§5, pp. 9–10, Lemmas 5.1–5.2)
found: 2026-12-22
---

## Statement

**PROVED.** Let \(K\) be a field of \(Q\) elements and \(L(\tau)\) a polynomial matrix with \(n\) columns in \(d\ge1\) variables. Let \(B\) be even with \(2\le B\le Q,\ 0<\eta\le1\). Assume entry degree in each variable at most \(\eta B/(4d)\). Write \(N\) for the space of polynomial column solutions \(Lf=0\) with each coordinate degree below \(B\). Put \(\rho=\mathbb E_\alpha\operatorname{rank}L(\alpha)\) at a uniform point of \(K^d\). In \(R=K[e_1,\ldots,e_d]/(e_1^2,\ldots,e_d^2)\), write \(N(u)=\{f(u): f\in N\}\). Then
\[
 \mathbb E\dim_K N(\alpha)\ge n-(1+\eta)\rho,\qquad
 \mathbb E\dim_K N(\alpha+e)\ge2^d(n-(1+\eta)\rho).
\]

## Why it works

**CHECKED.** A minor witnessing generic rank \(s\) loses at least one order of determinant vanishing per rank lost at a specialization. Indeed take constant column combinations annihilated at that point. Specializing one variable at a time with the rest transcendental gives \(\rho\ge(1-\theta)^d s\), \(\theta=\eta/(4d)\). Only \(s\) independent rows over the fraction field impose conditions. Each costs at most \(((1+\theta)B)^d\) coefficient equations. Now \(((1+\theta)/(1-\theta))^d\le(1-\theta)^{-2d}\le(1-\eta/2)^{-1}\le1+\eta\).

Ordinary evaluation on a translated size-\(B\) grid per axis injects \(N\) into the sum of its point images. The jet version needs only \(B/2\) points per axis since vanishing modulo every squared linear factor would force degree at least \(B\). Tensor the injections, then average the common translation. The grid sizes give the factor \(2^d\), even in characteristic two.

## Limits

This is an expected dimension. It supplies neither a uniform basis nor a lower bound at a prescribed singular point. Do not interchange total degree and the box of allowed exponents.

## Tried on

- **Yang–Mills (2026-12-22), ARGUED.** No direct use for compact Lie group measures. One could test finite algebraic constraint models first, but dimension alone gives no positive real weight.
- **Tensor rank comparison (2026-12-22), PROVED in the source, worked in §6.** The jet estimate populates a random zero with many infinitesimal lifts. It fails as an informative estimate if the rank is already near the column dimension.
