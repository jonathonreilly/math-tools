---
name: Effective stability interval from local zero excess
does: Compute a field interval preserving all stationary minimizers from a pointwise rigidity implication.
use_when: Local violations have a discrete energy cost but a uniform forcing radius is unknown.
kind: local-to-global
field: Symbolic dynamics and lattice models
status: proved
checked: CHECKED by Codex — checked the compactness search, constants and the late-cut marginal estimate.
source: https://hexagonmath.org/2612.05718v1 — §3, Cost of defects through Effective intervals, and §4 sign law
found: 2026-12-22
---

## Statement

PROVED (general form of the interval proof). On the full shift over a finite alphabet in $\mathbb Z^d$ take rational local tables $g\ge0$ and $Q$, positive $g$ at least $\delta>0$. Assume a configuration exists with every translate of $g$ zero and all such configurations have $Q=q$ at the origin. Take $M\ge\max|Q-q|$, $M>0$. Enumerate radii until zero excess at translates in $[-R,R]^d$ forces $Q=q$. Then for $|h|<\delta/[2M(2R+1)^d]$ the stationary minimizers of $E[g-h(Q-q)]$ are exactly the laws supported on globally zero configurations.

## Why it works

CHECKED. Failure at all radii would give a counterexample by compactness. Each radius uses only finitely many sites. Orbit averaging supplies a stationary zero law. A union bound gives $|EQ-q|\le M(2R+1)^d Eg/\delta$. In the paper an $n$-square uses $\delta=1/n,M=2n^2$. A diagonal difference of bits controls the discrepancy of intact row and column counts, making a finite defect penalty sufficient even as the spacing grows.

## Limits

No complexity bound. The rigidity implication must already be proved. The effective-subshift realization is CITED. In the contour example a halt at time $t$ gives cuts every $t+2$ columns with uniform offset, so $k$ observed columns see a cut with probability at most $k/(t+2)$. This explains how computable marginals coexist with an undecidable contour question. I did not audit the separate reversed-bond construction.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED. No direct use. Continuous Wilson fields lack a positive atom of local excess and compactness alone supplies no decay rate. The counterexample cautions against deciding an infinite connectivity event by sampling local laws.
