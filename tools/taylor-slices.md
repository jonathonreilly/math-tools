---
name: Taylor-weighted curvature on a rigid slice
does: Certify an energy basin even when a uniform pointwise Hessian lower bound is negative.
use_when: A curvature enclosure worsens with distance from the reference and only the endpoint energy matters.
kind: bound
field: Variational analysis
status: proved
checked: CHECKED by Codex by integration and by Lean 4.36.0 kernel for the 32-term scalar margin only (weightedMargin, no axioms).
source: https://doi.org/10.5281/zenodo.25652619 §6.3, equations (6.5)–(6.7), pp. 15–16
found: 2026-12-26
---

## Statement

**PROVED** in the source instance. Let $E$ be $C^2$ near $Y+\{D\in V:\|D\|\le R\}$, $V$ a linear subspace of a Euclidean space, $DE(Y)|_V=0$. Fix integer $K\ge1$. If for every such $D$ and $k/K\le t\le(k+1)/K$,
\[
D^2 E(Y+tD)[D,D]\ge[(1-s_k)a+s_k b]\|D\|^2,\qquad s_k=(k+1)/K,
\]
then $E(Y+D)-E(Y)\ge c_K\|D\|^2$ where
\[
c_K=\sum_{k=0}^{K-1}\frac{2K-2k-1}{2K^2}[(1-s_k)a+s_k b].
\]
For $K=32$, $a=5366/1000$, $b=-9494/1000$, this is $91167/1024000>0$.

## Why it works

**CHECKED.** Integrate the second derivative twice. The weight on each interval is the integral of $1-t$, so the last interval has only $1/(2K^2)$ of weight. A matrix lower form affine in $s_k$ needs only two endpoint matrix bounds on the same slice. The scalar computation is in the batch file `work/Waves.lean`.

## Limits

Prove the slice-wise minorant throughout each interval. Interpolation between two actual Hessians alone is invalid. The source's interval enclosures, slice basis and Cholesky data were not checked here. Positive $c_K$ does not imply convexity throughout the ball.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Open as a remainder estimate. For one Wilson angle the radial quotient is $(1-\cos\theta)/\theta^2\ge 2/\pi^2$ on $0<|\theta|\le\pi$ by concavity of sine on $[0,\pi/2]$, despite negative terminal curvature. The same calculation holds for U(1). A direct gap inference fails. Test a gauge-quotiented block difference for a cutoff-independent, specifically noncommutative gain after common terms cancel.
