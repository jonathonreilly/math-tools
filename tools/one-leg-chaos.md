---
name: One projected chaos coordinate and one local coordinate
does: Bound nonlinear variance recovered by a rank-k Gaussian observation from local chaos tails.
use_when: A normalized spatial average has summable localization errors after the linear Gaussian part is removed.
kind: bound
field: Gaussian analysis and Ising fields
status: proved
checked: Codex checked the projection argument, overlap count and normalization by hand.
source: https://doi.org/10.5281/zenodo.25646428 §§6–7, pp. 10–12, proof of (6.1)
found: 2026-12-26
---

## Statement

PROVED, abstract form of the estimate. Let \(W\) be isonormal on a real Hilbert space. Write \(X=EX+W(b)+N^{-1/2}\sum_R\sum_i F_{i,R}\) in \(L^2\), with finite site sets at each radius. The \(F_{i,R}\) have only Wiener chaoses of orders at least two, norms at most \(a_R\), and depend on Gaussian subspaces with projections \(Q_{i,R}\). At fixed radius each subspace is nonorthogonal to at most \(D_R\) others counting itself, and \(\sum_iQ_{i,R}\le B_R I\). If \(\sum_R a_R\sqrt{D_R B_R}<\infty\), every deterministic orthogonal projection \(P\) of finite rank \(k\) satisfies
\[
 \|E[X\mid W(PH)]-EX-W(Pb)\|_2^2
 \le (k/N)(\sum_R a_R\sqrt{D_RB_R})^2.
\]

## Why it works

CHECKED. On order \(d\), conditioning projects every tensor coordinate by \(P\). Drop every projection except the first **after summing** the tensors. This increases the norm but leaves a second, local coordinate, so at most \(D_R\) terms interact per site. The first coordinate costs \(\|PQ_i\|^2\le\operatorname{Tr}(P Q_i P)\) in squared norm. Sum over chaos orders with the Wiener isometry, then over sites using the trace bound \(B_R k\). Take square roots before summing radii. In three dimensions exponential errors absorb both cubic overlap factors.

## Limits

First chaos has no spare coordinate. One reading can capture that entire part. The field localization, sharp lower bound and adaptive experiment need other hypotheses and were not checked.

## Tried on

- Yang–Mills (2026-12-26) ARGUED. Use only as a negative test for attempts to recover a nonlinear bulk statistic from few Gaussian auxiliary variables. If localization in lattice units grows with the cutoff, the prefactor can consume the rank gain. No direct gap estimate.
