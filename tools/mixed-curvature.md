---
name: Deleting and flattening sites on an odd orbit
does: Certify all mixed principal determinants of a singular curvature Hessian using one positive null vector.
use_when: An analytic Schur reduction must allow any subset of sites to keep their diagonal correction, lose it or disappear.
kind: algebraic
field: Billiard rigidity
status: proved
checked: Author of this entry checked both quadratic forms, mixed inertia and the even counterexample by hand.
source: Odd-cycle matrices https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Rigidity-of-Smooth-Billiards-with-a-Continuous-Caustic-Collar-September-24-2026/build/sections/10-odd-slice.tex#L130-L199
found: 2026-12-22
---

## Statement

**PROVED.** On a cycle of odd length \(n\ge3\) let \(z^TMz=\sum_j(z_j+z_{j+1})^2/\ell_j\), all \(\ell_j>0\). Suppose \(H=M-\operatorname{diag}(V)\) has \(Hw=0\) for a strictly positive real vector \(w\). Keep the diagonal correction on sites \(I\) with \(I\) proper, remove it on \(F\subseteq I^c\), and delete other sites. Then
\[
 M_{I\cup F,I\cup F}-\operatorname{diag}(V_j1_{j\in I}:j\in I\cup F)
\]
is invertible, with empty determinant one. Hence a meromorphic family with such a real specialization has a generically invertible reduction.

**CHECKED.** Its inertia is \(|I|\) negative and \(|F|\) positive.

## Why it works

**CHECKED.** Conjugating by \(D=\operatorname{diag}(w)\) gives
\(z^TDHDz=-\sum_j(w_jw_{j+1}/\ell_j)(z_j-z_{j+1})^2\)
since the off-diagonals are fixed and row sums vanish. Pinning one site kills constants, so \(H_{II}<0\). Oddness kills the alternating vector, giving \(M>0\). Eliminate \(M_{FF}>0\), which subtracts a positive semidefinite form from \(H_{II}\). This proves inertia by congruence and covers empty blocks by omission. The same proof works for any finite connected nonbipartite graph with positive edge weights.

## Limits

**CHECKED.** On an even cycle, set \(w=1,\ V=Mw,\ I=\varnothing,\ F\) all sites. The alternating null vector survives. No uniform inverse bound follows even on odd cycles since scaling all weights and corrections down preserves the hypotheses. I checked the reduction assuming the null vector, without verifying every geometric continuation.

## Tried on

- ARGUED · Yang–Mills (2026-12-22) — No application identified. Periodic nearest-neighbor boxes with all sides even have the alternating mode. A scalar positive Jacobi field would also need a gauge-fixed analogue.
