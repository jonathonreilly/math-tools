---
name: Local constraint embedding with nonlocal loop elimination
does: Eliminate a constrained quadratic leaf while retaining neighbor couplings and parent coincidences.
use_when: Some constraints close within a small cluster but others join distant clusters in an elimination tree.
kind: algebraic
field: Constrained dynamics
status: proved
checked: Codex completed the square and checked coincident parent blocks
source: https://arxiv.org/pdf/2612.40245v1 §III pp. 4–6, equations (21)–(30)
found: 2026-12-26
---

## Statement

PROVED · The local acceleration constraints have already been parametrized exactly in independent coordinates. At a leaf write \(a=Xu+Sy+b\), with parent variable \(u\), full-column-rank \(S\), free \(y\) and remaining neighbors \(v\). In an augmented-Lagrangian subproblem let all terms involving this leaf be
\[
\tfrac12 a^THa+a^TBv-f^Ta-\tau^Ty,\quad H=H^T,\quad D=S^THS\succ0.
\]
Set \(c=Xu+b,\ r=\tau+S^T(f-Hc-Bv)\). Replace the leaf by
\[
 \tfrac12c^THc+c^TBv-f^Tc-\tfrac12r^TD^{-1}r .
\]
Keep every induced coupling. Recover \(y=D^{-1}r\) on the backward substitution. A fixed parent can be absorbed into \(b\).

## Why it works

CHECKED · The omitted term is exactly \((y-D^{-1}r)^TD(y-D^{-1}r)/2\). The new neighbor Hessian contains \(-B^TSD^{-1}S^TB\). If a parent coordinate is also among the neighbors, pull back by the map duplicating that coordinate. In particular a cross term \(u^TCu\) adds \(C+C^T\) to the diagonal Hessian block. This is the easy-to-miss update after grouping local loops. Eliminate only within-cluster constraints by parametrization. Use the residual multiplier iteration for the global ones.

## Limits

Exact for one minimization with the stated affine constraints. Global fill can become dense. ARGUED · The solver speedups are tests on specific mechanisms. I did not reproduce them or certify a stopping tolerance.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED · Try on a gauge-fixed quadratic block with periodic identifications. A Gaussian integral also needs the determinant \( (\det D)^{-1/2}\) and the coordinate Jacobian. Reject as a gap engine if the calculation carries over unchanged to Maxwell modes. It does at quadratic order. Failed as a discriminator.
