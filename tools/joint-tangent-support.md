---
name: Joint support tests for a shared uncertain parameter
does: Exclude simultaneous constraints by cancelling coefficients of a common displacement before bounding errors.
use_when: Separate interval tests succeed only by choosing conflicting values of the same hidden variable.
kind: computation-to-proof
field: Certified optimization
status: proved
checked: CHECKED by Codex through a scalar conflicting-witness example and the adjoint calculation.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-maximum-number-of-mutually-unbiased-bases-in-dimension-six-September-24-2026/The-maximum-number-of-mutually-unbiased-bases-in-dimension-six-September-24-2026.pdf — §6, joint necessary support and graph exclusion (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-maximum-number-of-mutually-unbiased-bases-in-dimension-six-September-24-2026/build/sections/exclusion.tex#L464-L605)
found: 2026-12-26
---

## Statement

PROVED. In real Euclidean spaces suppose $\|x_i\|\le s_i$ for $i=0,1$, $\|u\|\le r$ and the two constraints have residuals
$b_i=c_i+J_i x_i-B_i u$ with $|\langle y,b_i\rangle|\le E_i(y)$ for all $y$. Suppose also $\|q+D(x_0-x_1)\|\le E$. Then for any $y_0,y_1,z$,
$$
 \left|\sum_i \langle y_i,c_i\rangle+\langle z,q\rangle\right|
 \le \sum_i\left[s_i\|J_i^*y_i+(-1)^iD^*z\|+E_i(y_i)\right]
 +r\|B_0^*y_0+B_1^*y_1\|+E\|z\| .
$$

## Why it works

Pair the constraints with the chosen directions and add. Each genuine variable incurs one support function of its combined coefficient. CHECKED with $u=1$ and $u=-1$ as two requirements and $|u|\le1$. Each survives on its own. With $B_i=1$, $c_0=1,c_1=-1$, no errors and $y_0=1,y_1=-1$, the necessary inequality reads $2\le0$.

In the paper $u$ describes the common Hadamard tangent displacement. A strict violation deletes the pair from one of two graphs. Two extra bases require disjoint orthogonality cliques of size six with every cross pair surviving the unbiasedness test.

## Limits

A proposed separating direction can come from an unreliable optimizer, but its inequality needs outward verification. Do not combine independently bounded nonlinear errors as if they were a shared linear variable. A surviving graph need not be realizable. The manuscript's finite execution, including fallback on initially unresolved records, was not replayed here.

## Tried on

- Yang–Mills (2026-12-26). ARGUED use the same boundary perturbation in two reflected conditional tests only if their coupling enforces equality. A single independent Haar copy invalidates the cancellation. No such identification follows merely from matching boundary laws. Untested.
