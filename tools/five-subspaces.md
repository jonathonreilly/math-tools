---
name: Cyclic substitution into five subspaces
does: Preserve all simultaneous dimensions of a finite list of sum and intersection terms using only five input spaces.
use_when: A realization problem limits the number of generators but permits a larger ambient space.
kind: construction
field: Linear algebra
status: proved
checked: Codex verified the transport, unique marker overlap and reverse inclusion over arbitrary fields.
source: https://hexagonmath.org/2612.09428v1 §14 Cyclic substitution lemma, lines 1046–1064
found: 2026-12-29
---

## Statement

**PROVED.** For any finite list of expressions in N≥1 subspaces using only sum and intersection, there are expressions in five subspaces with the same set of output dimension vectors over any fixed field, as the finite ambient space varies. No closure or asymptotic limit is needed.

## Why it works

**CHECKED.** Put a=N+1, m=2a+1. Form independent X,Y each the sum of m copies of the original space indexed cyclically. B is the sum of links \(x_i-y_{i+1}\) pairing identical coordinates and C uses \(x_i-y_i\) instead. For \(D\subset X\) the expression
\[
 T(D)=X\cap(C+(Y\cap(B+D)))
\]
shifts D forward by one. This follows by cancelling the X coordinate in the inner sum and the Y coordinate in the outer sum. Put full copies at 0,a, the N inputs at 1 through N and zero elsewhere in the fifth subspace A of X. The supports intersect only at a after shifting by a, so \(A\cap T^a(A)=X_a\). Generate each \(X_i\) by shifts. Substitute \(T^{m-i}(X_i\cap A)\) for input i. Conversely, on arbitrary five inputs these formulas return a legitimate collection of subspaces.

## Limits

The forward ambient dimension multiplies by 2m. Dimension ratios normalized by the enlarged ambient space need separate adjustment. No complement operation is available.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED · No use seen. Hilbert-space completions and spectral estimates are not preserved by equality of finite dimension profiles.
