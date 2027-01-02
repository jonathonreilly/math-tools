---
name: Freezing the metric for an inverse Laplacian martingale
does: Bounds the bracket of an inverse matrix flow relative to its initial form without paying the largest Green eigenvalue.
use_when: A random positive form has a fixed kernel and a quadratic drift, with noise small in its own energy.
kind: comparison
field: Random Schrödinger operators
status: proved
checked: CHECKED by the reader by conjugating the inverse differential on the fixed complement.
source: https://arxiv.org/pdf/2612.36895 §4.4 pp. 26–27, (4.42)–(4.50)
found: 2026-12-26
---

## Statement

PROVED (matrix step stripped of model constants). Up to a stopping time on a finite-dimensional real space let $L$ be symmetric, positive on a fixed subspace with projection $P$, zero on its complement. Write $R=L^\dagger$, $S=L(0)^{1/2}$. Suppose
\[
dL=[a(L-LDL)+E]dt+\sum_i B_i\,dW_i ,
\]
with independent standard Brownian motions, symmetric adapted coefficients, $E=PEP,\ B_i=PB_iP$, finite sums, and the usual local Itô integrability. Assume $R\preceq c R(0)$, $\pm E\preceq eL$ and $\sum_i B_iRB_i\preceq bL$ with nonnegative bounds. Then
\[
dR=[a(PDP-R)+F]dt+dM,\qquad
-eR\preceq F\preceq(e+b)R,\quad
\frac{d\langle SMS\rangle}{dt}\preceq c^2 b P ,
\]
where bracket means sum of squares of symmetric noise coefficients.

## Why it works

CHECKED. On the complement of the kernel differentiate $LR=P$ including quadratic covariation. The noise is $-RB_iR$ and $F=R(\sum B_iRB_i-E)R$. In the square of $SRB_iRS$ use $RS^2R\preceq cR$ in the middle, then $SRS\preceq cP$. This avoids bounding $R^2$ by $\|R\|R$. The source obtains $b$ by interpolating the noise vectors' counting norms against a torus Green form, see existing torus-green-interpolation.

## Limits

No moving zero modes. Comparability must be bootstrapped and matrix concentration can still cost dimension. The reset, disorder comparison and universality proofs were not verified.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. Untested. For a gauge-fixed coarse response compare on a common transverse subspace over one scale. Kill the argument if parallel transport changes the nullspace without a controlled connection term or if $b$ already costs the softest eigenvalue. No stochastic evolution of the required Wilson form established.
