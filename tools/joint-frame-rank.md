---
name: Joint frame rigidity by diagonal commutators
does: Certify local uniqueness of an orthonormal frame even when separate column tests leave free directions.
use_when: Several zero-diagonal Hermitian forms constrain the same unknown unitary basis.
kind: rigidity
field: Array identifiability
status: proved
checked: CHECKED the differential, rank count, subset restriction and a two-column witness by hand.
source: https://arxiv.org/pdf/2612.40300v1 §IV, Proposition 2 and Theorem 3, pp. 6–7, supplement I.A–B, pp. 14–15
found: 2026-12-26
---

## Statement

**PROVED.** Let $H_r$ be finitely many Hermitian $K$-square matrices and $Q$ unitary with $\operatorname{diag}T_r=0$, $T_r=Q^*H_rQ$. On zero-diagonal skew-Hermitian $\Omega$ form the real map
\[
J\Omega=\big(\operatorname{diag}[T_r,\Omega]\big)_r.
\]
If its rank is $K(K-1)$ then $Q$ is locally isolated modulo phases among unitary solutions and the squared residual has positive definite Hessian on this slice. For $K>1$ the forms must span at least $K$ real dimensions. The rank condition passes to every common principal subfamily of the $T_r$ and survives common congruence by a positive diagonal matrix.

## Why it works

**CHECKED.** Differentiate $e^{-\Omega}T_re^\Omega$. For each pair $a<b$ enter $-2(\Re T_{r,ab},\Im T_{r,ab})$ in output row $a$ and the opposite in $b$. Row sum zero costs one output per form. An invertible minor gives isolation, and the Hessian is $2J^*J$. A null tangent on a subset extends by zero, while diagonal scaling just rescales pairs. For $K=2$ the forms with upper entries $1,i$ and zero diagonals detect both coordinates. Using $1,2$ instead leaves the imaginary one free.

**CITED.** The paper gives a physical example with eleven columns, nineteen forms and rank 110 while single rays move. Its algebraic witness evaluates roots of unity in a finite field, conjugating before specialization. I did not recompute those minors.

## Limits

Local isolation gives no global uniqueness or uniform conditioning. The single-ray test ignores the paired signs in $J$. A count of equations alone cannot replace a minor.

## Tried on

- **ARGUED — Yang–Mills (2026-12-26).** No direct use. In a degenerate transfer eigenspace scalar restrictions commute with every rotation. Testing that block first kills a basis recovery proposal and even a rigid basis gives no energy separation.
