---
name: Splitting a framed intertwiner at equal slope
does: Factor a rank-r defect into smaller defects uniquely up to the intermediate basis.
use_when: An intertwining relation has a low-rank defect and an invertible rectangular controllability matrix.
kind: algebraic
field: Bow varieties
status: proved
checked: Reader derived an explicit inverse for the increasing-dimension case. Symplectic compatibility and the Coulomb branch application not checked.
source: https://arxiv.org/pdf/2612.40060v1 §2(i),(iv), equations (2.2),(2.12) and Theorem 2.13, pp. 5–11
found: 2026-12-26
---

## Statement

PROVED, increasing case. Work over complex vector spaces. A triangle from U to V with frame W has maps A:U→V, a:W→V, b:U→W, H and B endomorphisms of U and V, with \(BA-AH+ab=0\). Require \(\dim V-\dim U=n\dim W\) for integer n≥1 and \([A,a,Ba,\ldots,B^{n-1}a]\) invertible. Split W=W₁⊕W₂ into nonzero summands. Triangles through E of dimension dim U+n dim W₁, with these successive frames, slope n and a shared endomorphism L on E, modulo change of basis of E, correspond isomorphically to single triangles by
\[
 A=A_2A_1,\qquad a=[A_2a_1,D],\ D=a_2,\qquad b=(b_1,b_2 A_1)^t
\]
where the last expression denotes stacking the two maps.

## Why it works

CHECKED inverse. Write a=[C,D]. Identify E with its image by A₂. Seek basis blocks A and \(Y_j=A_2 L^j a_1\), 0≤j<n. Set \(Y_0=C,\ Y_{j+1}=BY_j+D u_j\). Require \(Y_n=AX+\sum_{j<n}Y_j Q_j\). In the original basis of A, powers of B on C and powers on D, first read X and Q from \(B^n C\), since every correction uses only D columns. Compare D columns from \(B^{n-1}D\) down to D. This determines u₀ through uₙ₋₁ successively with coefficient one. The corrected blocks remain independent by triangularity. Put b₂ on A equal to the W₂ component of b, and on Y_j equal to u_j. Then \(L=B|_E+Db_2\) takes values in E by the terminal equation and \(LA=AH-Cb_1\). This gives both triangles and forces uniqueness. Conversely the same triangular change preserves invertibility in composition. The paper compares the slices on a common reduction.

## Limits

Distinct slopes need another argument. Mere generation after arbitrarily many iterates does not give this basis.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no use seen for the Wilson trace. An algebraic change of frame would require control of its Jacobian and conditioning in a positive integral.
