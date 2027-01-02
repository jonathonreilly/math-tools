---
name: One-sided rounding through signed Schur pivots
does: Certify a negative Schur complement using integer divisions and a dimension-sized diagonal guard.
use_when: An exact Gram block is positive and rational elimination creates large denominators.
kind: computation-to-proof
field: Certified linear algebra
status: proved
checked: CHECKED by Codex · verified the quadratic form guard and the negative-subspace argument independently of pivot monotonicity
source: https://hexagonmath.org/2612.09616v1 · §3, rigorous integer-rounded inertia test
found: 2026-12-29
---

## Statement

PROVED. Let a real symmetric matrix \(S=\left(\begin{smallmatrix}M&D\\D^T&H\end{smallmatrix}\right)\) have a known positive definite leading block of size \(p\) and a trailing block of size \(q\). In units \(h>0\), start with \(B=\lfloor S/h\rfloor+(p+q)I\) entrywise. For a nonzero pivot \(a=B_{11}\), replace \(B\) by the trailing matrix
\[
 B'_{ij}=B_{ij}-\lfloor B_{i1}B_{1j}/a\rfloor+k\,\delta_{ij},\qquad i,j>1,
\]
where \(k\) is the new dimension. A full run with \(p\) positive then \(q\) negative pivots proves \(H-D^TM^{-1}D\prec0\).

## Why it works

CHECKED. Each entrywise error before guarding is at most one in magnitude. Its quadratic form is bounded by \(\|x\|_1^2\le k\|x\|_2^2\), hence every guarded matrix dominates the corresponding exact operation on its current input. A negative subspace of an upper matrix stays negative for the lower one. Each exact elimination is a congruence splitting off the pivot. Induction backwards therefore gives at least \(q\) negative directions of \(S\), all accounted for by its Schur complement.

## Limits

Floor even for a negative divisor. A zero pivot or failed pattern is inconclusive. The paper uses \(h=10^{-30}\), with no universal success guarantee. Pivot sizes are not spectral margins. Archived counts were not replayed.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED · Possible verifier for a finite comparison after an analytic tail bound. Kill the application if the matrix size must grow unchecked with the cutoff. [Trace truncation](electric-trace-cutoff.md) supplies a finite reduction, but its size still grows with the cutoff.
