---
name: Prefix discounts and a shared rank-one majorant
does: Replace many pairwise chord products by a single squared linear price with a common part across roles.
use_when: Nested discounts make a positive-entry cost matrix nonpositive on zero-sum vectors.
kind: bound
field: Geometric combinatorics
status: proved
checked: CHECKED by Codex by factoring the discount and restricting to a two-dimensional span.
source: https://github.com/agolkjaoi/no-three-in-line-lean/blob/d3dd4bab2ef3312d440315794048153f1ee39f7b/docs/research-notes/shared-157802/README.md and https://github.com/agolkjaoi/no-three-in-line-lean/blob/d3dd4bab2ef3312d440315794048153f1ee39f7b/docs/research-notes/shared-157802/PROOF.md §3 shared computation for late roles
found: 2026-12-26
---

## Statement

PROVED. Partition ordered indices into groups. For \(i\le j\) let \(\Lambda_{ij}=b_j+1_{C_i=C_j}d_j\) and reflect symmetrically, with nonnegative \(b\) decreasing weakly and nonnegative \(d\) decreasing weakly within each group. Suppose \(A=\gamma\mathbf1\mathbf1^t-\Lambda\) is entrywise strictly positive. For any nonzero \(h\ge0\), put \(c=Ah/\sqrt{h^tAh}\). Then
\[
 J^tAJ\le(c^tJ)^2
\]
for every real \(J\), with equality for \(J=h\). For nonnegative chords \(J_i\) and a common total \(S=\sum J_i\), price this by \(\big(c_*S+\sum(c_i-c_*)J_i\big)^2\), \(c_*=\min c_i\), using separate upper enclosures.

## Why it works

CHECKED. Successive differences of \(b\) factor the first matrix into weighted prefix indicator squares. Repeat within groups for \(d\). Thus \(A\le0\) on the zero-sum hyperplane and has at most one positive direction. The \(A\)-orthogonal complement of \(h\) cannot contain another positive direction. Subtract the \(A\)-projection onto \(h\). For affine upper bounds in simplex coordinates, convexity bounds the square by interpolation of vertex squares. Restrict that affine bound to children before maximizing.

## Limits

Rounding prices up requires nonnegative inputs. A second positive eigenvalue rules out any such global rank-one upper bound. I did not replay the table or enclosure implementation.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED · Untested for a multiscale quadratic error budget. Kill on a two-dimensional positive restriction of the actual interaction matrix. Signed representation weights would also invalidate the upward rounding rule.
- No-three-in-line (2026-12-26) · Used for shared late-stage chords. This certifies only the comparison step.
