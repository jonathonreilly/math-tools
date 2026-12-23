---
name: Odd formal series for alternating recurrences
does: Eliminate one interleaved sequence by a quadratic identity in the backward shift and expose the boundary error exactly.
use_when: A recurrence is known on one parity and a different equation on the other, with feedback across delays.
kind: algebraic
field: Linear recurrences
status: proved
checked: CHECKED by Codex by expansion with a separate check of the initial and final indices.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000026-ekex-from-code-equivalence/tex/correctness.tex#L28-L48 recurrence lemma, part b | https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000027-ekex-against-memory-attackers/tex/correctness.tex#L9-L20 One dialogue, first lemma
found: 2026-12-22
---

## Statement

**PROVED** in 000026 and reused in 000027. Work over a field of characteristic different from 2. Let \(S\) be the backward shift on sequences indexed by \(0,\ldots,T\), extending by zero at negative indices. Take the unique zero-constant power series \(\Lambda\) satisfying
\(2\Lambda=S(1-\Lambda^2)\), evaluated at this nilpotent shift. For sequences \(x,R\) put \(D=R-S(1+\Lambda)x\). Then for \(0\le t<T\)
\[
 D_t-2D_{t+1}-(\Lambda D)_t=
 R_t+2x_t-2R_{t+1}-(\Lambda R)_t.
\]
If \(D_t=0\) on one parity and the right side vanishes on the other, then \(D_t=0\) everywhere provided the final index is already known to vanish or lies on the known parity.

## Why it works

The coefficient of \(S^j\) is obtained by dividing an expression in lower coefficients by 2. Uniqueness and \(-\Lambda(-S)=\Lambda(S)\) show it is odd. Expand the left side. The extra coefficient on \(x\) beyond \(2x_t\) is \(2\Lambda-S(1-\Lambda^2)=0\). On unknown indices, \(D_{t+1}\) and every term of \((\Lambda D)_t\) have the other parity. The companion identity
\(S(1-\Lambda)-2=-2/(1+\Lambda)\)
follows by multiplication. Products of factors \(\pm\Lambda/(1\pm\Lambda)\) gain one order of vanishing per factor, terminating exactly on a finite horizon.

## Limits

The shift is zero-padded. Neither nilpotence nor the boundary condition holds for periodic indexing in general. One may impose a separate final equation, but omitting it leaves a free variable when \(T\) has unknown parity. A formal power series does not imply a bounded inverse on infinite sequences.

## Tried on

- **Yang–Mills (2026-12-22) · ARGUED, failed as a literal time recursion.** A periodic shift has eigenvalue one and is invertible. Truncating at the box length therefore discards a winding term of unknown size. Bounding precisely such terms is the difficulty.
