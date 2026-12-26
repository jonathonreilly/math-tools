---
name: Removing a nilpotent tangential shear
does: Compute subspace rotation from a large normal correction even when an absolute derivative error is misleading.
use_when: A normalized derivative correction maps high inputs to low outputs and kills the low inputs.
kind: comparison
field: Singular perturbation theory
status: proved
checked: Codex derived the finite-error version from the graph factorization
source: https://hexagonmath.org/2612.08376v1 Proposition 9.2, equations (9.6)–(9.8), p. 33 and (8.9), p. 29
found: 2026-12-26
---

## Statement

PROVED asymptotic mechanism, CHECKED quantitative form. Let $F$ be a closed Hilbert subspace with orthogonal projection $P$, $I:F\hookrightarrow H$ its inclusion, $C,D:F\to H$ bounded. Suppose $CPC=0$ and $\eta=\|D\|(1+\|PC\|)<1$. Set $J=(1-P)C$ and $G=\operatorname{ran}(I+C+D)$. Then $G$ is closed and
\[
\left|\|P_G-P\|-\frac{\|J\|}{\sqrt{1+\|J\|^2}}\right|\le \frac{\eta}{1-\eta}.
\]

## Why it works

CHECKED. Since $(PC)^2=0$, precomposing by $1-PC$ preserves the range and produces $I+J+D(1-PC)$. The first two terms together have minimum gain one by orthogonality. Thus the perturbed map has gain at least $1-\eta$. Comparing images on the same input bounds both directed distances by $\eta/(1-\eta)$. The gap of two closed subspaces is the larger directed distance, by squaring the difference of the projections. For the graph of $J$ the gap follows by the orthogonal decomposition of $x+Jx$ (and the adjoint graph for the complement).
 
PROVED application. The paper divides heat-damped columns by their original lengths. Two nearby high frequencies create a low difference mode in the second variation. Projecting that correction onto low outputs and retaining only high inputs forces $CPC=0$ in the homogeneous frame.

## Limits

The error must stay small after precomposition. A norm bound on a single column is insufficient. The PDE estimates ensuring this and the full fold construction were not independently verified.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, worth testing when matching gauge-invariant observable spaces at two cutoffs. Normalize by their own Gram matrices and inspect high-frequency pairs with fixed low difference. Reject a proposed identification if their normal component stays large after normalization and the remainder is smaller. This tests a passage to the limit and does not imply a gap.
