---
name: Second-order error after correcting a compression
does: Bounds individual singular values from a retained block and bounds on the three other blocks.
use_when: An accessible finite subspace captures candidate slow modes and the return from discarded modes matters.
kind: bound
field: Operator theory and control
status: proved
checked: CHECKED here by min–max and the two-dimensional eigenvalue formula
source: https://arxiv.org/pdf/2612.41445v1 §3.7.3, Theorem 3.7.2, pp. 87–88
found: 2026-12-26
---

## Statement

PROVED block argument. Let \(T=\left(\begin{smallmatrix}D&B\\ C&E\end{smallmatrix}\right)\) be a bounded map between orthogonal sums of Hilbert spaces, with a finite retained block \(D\). Assume \(\|B\|,\|C\|,\|E\|\le M\). For \(j\) in the retained singular list put \(\sigma=s_j(D)\), in decreasing order. For the min–max singular numbers,
\[
 \sigma\le s_j(T)\le\frac{\sigma+M+\sqrt{(\sigma-M)^2+4M^2}}2 .
\]
If \(\sigma>M\), the excess is at most \(M^2/(\sigma-M)\).

## Why it works

CHECKED. Remove the first \(j-1\) right singular vectors of the actual compression \(D\). Bound the two component norms on the remaining subspace by the nonnegative matrix with rows \((\sigma,M),(M,M)\) applied to the two input norms. Its top eigenvalue is its operator norm. Compress for the lower bound. Rationalizing the square root gives the second estimate. The paper includes a boundary term in \(D\) before applying the argument to a Hankel operator.

## Limits

Dropping a first-order correction in \(D\) defeats the quadratic accuracy. There is no trace-class conclusion and no small relative error at the threshold.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, open. Compress the centred transfer over a fixed physical time to a span of smeared gauge-invariant probes. For \(j=1\), require \(M<1,\ (1-\sigma)(1-M)>M^2\). First seek an upper bound on the complementary block using the exact Wilson interaction. An overlooked normalized state whose return tends to one kills this plan. A full trace estimate needs multiplicities as well. See coverage.md.
