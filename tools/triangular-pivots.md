---
name: Diagonal-by-diagonal pivot control
does: Prescribe rank jumps in a triangular array by avoiding one scalar at each eligible corner.
use_when: A global operator is built one superdiagonal at a time and both kernel and cokernel defects matter.
kind: algebraic
field: Filtered linear algebra in chromatic homotopy
status: proved
checked: CHECKED here by rank increments and a singular interior block reduction
source: [Family 319, §4, rank matching, and §5, pole topology](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Counterexamples-to-the-Hahn-Wilson-conjecture-at-height-two-September-26-2026/paper.pdf)
found: 2026-12-22
---

## Statement

PROVED. Let $A=(a_{lj})$ be upper triangular over a field indexed by an integer interval, possibly infinite. Put $R(l,j)=\operatorname{rank} A_{[l,j],[l,j]}$ and use zero on empty intervals. Then
\[
 d(l,j)=R(l,j)-R(l,j-1)-R(l+1,j)+R(l+1,j-1)
\]
is zero or one, with at most one 1 in each row and column. $R(l,j)$ counts the matches in that interval. When filling entries by increasing depth $j-l$, a new match is possible exactly when both indices remain free and the entry avoids one scalar determined at smaller depths. Decisions on the same diagonal are independent as matrix-entry tests.

## Why it works

CHECKED. Adding column $j$ gives a rank increment of zero or one. It cannot decrease upon adjoining row and column $l$ because the new earlier column is zero on the old rows. Transpose and reverse order for rows. Telescope. If the two shorter border ranks equal the interior rank, permute the corner column to the front to get $\left(\begin{smallmatrix}c&r\\u&B\end{smallmatrix}\right)$. Write $r=\rho B$, $u=B\eta$. Elimination leaves $c-\rho B\eta$ even for singular $B$. The scalar is independent of both choices. All other entries have smaller depth.

## Limits

Shared parameters may couple entries on a diagonal. Realizing these decisions by a restricted algebra of operators is a separate interpolation problem. No conclusion on closed range follows for an infinite array without topology and tail bounds. I did not check the digit construction enforcing persistent unmatched rows.

## Tried on

- Yang–Mills mass gap (2026-12-22) — ARGUED, untested. Use to identify redundant rows of a triangular set of local identities, if such an ordering exists. A single backward coupling breaks the rank monotonicity proof. Exact rank without size control gives no spectral estimate.
