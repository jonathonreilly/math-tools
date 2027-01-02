---
name: Prescribed responses with a zero inverse submatrix
does: Realizes ordered products in a self-adjoint system while shielding measured responses from selected perturbations.
use_when: One must vary couplings on a chosen set without feeding changes back through that set.
kind: algebraic
field: Linear algebra in arithmetic geometry
status: proved
checked: CHECKED by the reader by two-sided multiplication and tracking source and target blocks.
source: https://github.com/elliotglazer/cubic-rational-solubility/blob/3dbb8cdfbc3a904d3e6630cfb79b9e2b65cc8150/output/pdf/cubic-three-torsion-draft-C.pdf §6 step 3 p. 14 and §7 pp. 15–16
found: 2026-12-26
---

## Statement

PROVED (matrix core). For square matrices $A_1,\ldots,A_m$ of the same size over a field with an adjoint involution, form the upper unit bidiagonal block matrix $T$ with superdiagonal $-A_j$. Then $P=\left(\begin{smallmatrix}0&T^*\\T&0\end{smallmatrix}\right)$ is self-adjoint and invertible. An input at the last block of the second half has response $A_1\cdots A_m$ at the first block of the first half and zero in the second half. The inverse vanishes on the entire first principal half.

More generally for invertible $P$, if a principal set $I$ satisfies $(P^{-1})_{II}=0$ and $\Delta$ is supported on $I\times I$, then
\[
(P+\Delta)^{-1}=P^{-1}-P^{-1}\Delta P^{-1}.
\]
In particular the response to a column family $R$ is unchanged if $\Delta P^{-1}R=0$.

## Why it works

CHECKED. The inverse has off-diagonal blocks $T^{-1}$ and $(T^*)^{-1}$ in that order. The geometric series for $I-T$ follows the unique forward path. The zero principal block forces $\Delta P^{-1}\Delta=0$, eliminating all further feedback. Taking direct sums and changing basis on target coordinates alone lets one read linear combinations without losing the zero. Draft C uses this before changing two alternating pairings.

## Limits

This exact inverse step does not supply the number-theoretic interpolation or simultaneous prime choices. An invertible positive definite matrix has strictly positive inverse diagonal, so a direct positive Hessian implementation is impossible.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. Failed on a positive transfer covariance. A doubled indefinite system can encode a response, but one must recover positivity and a norm bound after elimination. Test the smallest singular value of $T$ as the path grows.
