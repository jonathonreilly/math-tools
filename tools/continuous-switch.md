---
name: From permutation switches to orthogonal switches
does: Orthogonal invariance of marks promotes discrete reroutings to continuous finite-rank resolvent symmetries.
use_when: The combinatorics permits only swaps but the joint limiting channel law has more symmetry.
kind: construction
field: Random matrix universality
status: proved
checked: CHECKED by Codex — checked the action by conjugating the inverse minus the matching matrix and verified the determinant sign. The truncation estimates were not checked.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/GOE-bulk-universality-for-fixed-degree-random-regular-graphs-September-23-2026/build/sections/05-switching.tex#L12-L105 §5, continuous switching | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/GOE-bulk-universality-for-fixed-degree-random-regular-graphs-September-23-2026/build/sections/02-preliminaries.tex#L48-L54 §2, conventions
found: 2026-12-22
---

## Statement

**PROVED.** Take \(k\ge2\), \(J=\left(\begin{smallmatrix}0&I_k\\ I_k&0\end{smallmatrix}\right)\), \(D_O=\operatorname{diag}(I_k,O)\), \(B_O=D_OJD_O^T-J\). Let \(m,M\) be jointly random analytic functions on the upper half-plane, scalar and complex symmetric \(2k\times2k\) respectively, \(\Im M>0\). Define
\[
 T_O(m,M)=\left(m-\partial_z\log\det(I+B_OM),\
 D_O^T(M^{-1}+B_O)^{-1}D_O\right).
\]
If the joint law is invariant under \(T_O\) for permutation matrices and under \(M\mapsto Q^TMQ\) with \(m\) fixed for all \(Q=\operatorname{diag}(U,U), U\in O(k)\), it is invariant under \(T_O\) for every \(O\in O(k)\).

## Why it works

**CHECKED.** Write \(M'\) for the new matrix. Then \(M'^{-1}-J=D_O^T(M^{-1}-J)D_O\). Thus updates compose, and \(\det(I+B_OM)=\det M/\det M'\) telescopes. The sign of the trace change agrees with \(\operatorname{Tr}(A-z)^{-1}=-\partial_z\log\det(A-z)\). Negative imaginary part of \(M^{-1}\) prevents poles. Simultaneous conjugation sends a transposition to any hyperplane reflection. Reflections generate the full orthogonal group.

**PROVED.** In the graph limit matching permutations arise from bijections on induced disjoint edges and simultaneous rotations from jointly Gaussian endpoint pairs. Many small rotations are applied after taking that limit. Two nested spectral cutoffs and replacement of weak perturbations then supply Gaussian noise for a fixed-energy comparison.

## Limits

**CHECKED.** Separate marginal invariance is insufficient. A finite graph is not invariant under arbitrary real rotations of its edges. The argument takes each fixed \(k\) limit before increasing the number of switches.

## Tried on

- **ARGUED · SU(2) (2026-12-22), no direct use.** Check whether simultaneous rotations mixing two independent link channels preserve the joint fourth moments. A Haar SU(2) link is a unit quaternion. Mixing two independent unit quaternions by a 45-degree rotation changes the squared length to \(1+\langle x,y\rangle\), which fluctuates. This rules out the raw channel symmetry.
