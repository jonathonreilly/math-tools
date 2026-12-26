---
name: Two restored rows identify a random covariance
does: One and two fresh rows can force a limiting empirical average to be a deterministic function of the overlap.
use_when: An unknown response is exchangeable across constraints and a cavity calculation can evaluate two distinct reinsertions.
kind: concentration
field: Ising, spherical and matrix perceptrons
status: proved
checked: CHECKED by Codex — derived the finite-size mean-square identity and diagonal loss. Cascade convergence and good perturbation sets were not checked.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-free-energy-of-the-Ising-random-perceptron-September-24-2026/build/sections/bulk.tex#L195-L316 §6, restored gradient covariances | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-free-energy-of-the-spherical-random-perceptron-September-24-2026/build/paper.tex#L1135-L1196 §6, two-pattern removal | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-spherical-perceptron-with-bi-orthogonally-invariant-disorder-September-24-2026/build/paper.tex#L651-L676 §6, matrix version
found: 2026-12-22
---

## Statement

**PROVED, common step.** Suppose \((T_N,A_1,\ldots,A_M)\) is exchangeable in the row indices, with \(T_N\) in a compact metric space, \(|A_i|\le K\), and \(M/N\to\alpha>0\). Along a subsequence let \((T_N,B_N)\Rightarrow(T,B)\) where \(B_N=N^{-1}\sum_i A_i\). If restoring two omitted rows in the full normalized law gives, for every continuous \(\varphi\) and a bounded measurable \(d\),
\[
 E[\varphi(T_N) A_1]\to E[\varphi(T)d(T)],\qquad
 E[A_1A_2]\to E[d(T)^2],
\]
then \(B=\alpha d(T)\) almost surely. Apply entrywise for fixed matrix size. For tilted gradient marks branching into conditionally independent visits after level \(i\), \(d_i=E[M_iM_i^T]\) with \(M_i\) the conditional mean gradient through that level. These matrices increase in positive semidefinite order with \(i\).

## Why it works

**CHECKED.** Use exchangeability to sum the first identity over rows to get \(E[B\mid T]=\alpha d(T)\). Exactly
\[
 E B_N^2={M(M-1)\over N^2}E A_1A_2+{M\over N^2}E A_1^2.
\]
The diagonal term is at most \(MK^2/N^2\). Thus \(E B^2=E(E[B\mid T])^2\), killing conditional variance. Orthogonality of martingale increments gives \(d_{i+1}-d_i=E[(M_{i+1}-M_i)(M_{i+1}-M_i)^T]\).

**PROVED.** In the scalar models \(T_N\) is a two-replica overlap, \(A_i=f'(b_i(x^1))f'(b_i(x^2))\) for row field \(b_i\). Delete both rows before sampling fresh Gaussian fields. With additive log weights the two tilted mark paths factor given the transformed cascade shape. Retain independent final noise on each visit, even on the same leaf. In the matrix setting the label specifying sharing belongs in \(T_N\) too. The response must be constant on unsplit atoms of the limiting order.

## Limits

**CHECKED.** Independence before reweighting is insufficient. If \(A_i=X\) for every row with \(X\) a shared fair sign independent of \(T_N\), the first test gives zero while the second gives one. The argument controls a density, with no rate for an extensive pressure remainder.

## Tried on

- **ARGUED · SU(2) (2026-12-22), secondary diagnostic.** Randomize two distinct plaquette labels and test whether their responses factor after conditioning on a candidate coarse observable. Check the common-seam case first. A surviving conditional covariance kills the deterministic-response approximation. Even successful density concentration can miss an order-one doubling defect.
- **ARGUED · [Three-dimensional Edwards–Anderson transition in a field](https://arxiv.org/abs/2601.19192) (2026-12-22), untested.** For the de Almeida–Thouless question compare two uniformly sampled blocks of the squared local response conditioned on the replica overlap. A surviving covariance after accounting for nearby block pairs excludes a one-parameter description. A concentration result would still need an estimate of the susceptibility itself.
