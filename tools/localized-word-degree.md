---
name: Localized degree for SU(2) word maps
does: Count the degree on an isolated invariant part of a word fiber using only its torus roots.
use_when: A continuation argument must keep the solution within a prescribed open region.
kind: local-to-global
field: Geometric group theory and degree theory
status: proved
checked: CHECKED by Codex on the fixed and free strata and by the all-primes argument, using ordinary transversality.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-finitely-generated-counterexample-to-the-Eilenberg-Ganea-conjecture-September-23-2026/paper.pdf — §2 and §3.3, localized degree and continuation (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-finitely-generated-counterexample-to-the-Eilenberg-Ganea-conjecture-September-23-2026/build/sections/degree.tex#L13-L72)
found: 2026-12-26
---

## Statement

PROVED. Write $H=SU(2)$, $J$ a maximal circle and $f:H^m\to H^m$ a tuple of words in $m\ge1$ variables and inverses without coefficients. Let $B_{ij}$ count the signed occurrences of variable $j$ in word $i$, with $\det B\ne0$. If $O$ is open, invariant under simultaneous conjugation, contains the identity tuple and $\partial O\cap f^{-1}(1)=\varnothing$, then with matching product orientations
$$
 \deg(f,O,1)=\operatorname{sgn}(\det B)\cdot |O\cap J^m\cap f^{-1}(1)|\ne0 .
$$
For a continuous deformation $f_s$ from this map and continuous $h(s,x)$ with $O=\{h(0,x)<\delta\}$, if no root has $h=\delta$ throughout the deformation, a root with $h<\delta$ exists at each time.

## Why it works

For any odd prime $p$ conjugate by the unit quaternion $e^{2\pi i/p}$. The fixed set is $J^m$, with $|\det B|$ torus roots in total. The normal action rotates every complex coordinate by $4\pi/p$. Hence tangent and normal derivatives separate, the former is $B$ and the latter complex linear. Add a tiny invariant bump times a real scalar times the normal coordinate at each fixed root. This keeps the torus unchanged and makes each normal determinant nonzero with positive real sign.

Away from protected neighborhoods of the fixed roots the remaining zero set is compact and the action is free. Use bumps on small disjoint translates of each chart, with an independent target vector per chart and equivariant translates. Parameter derivatives span near every residual zero, so Sard gives regularity. Compactness protects the boundary. Free roots contribute in equal-sign packets of $p$. CHECKED the same integer degree minus the signed fixed count is divisible by arbitrarily large primes, hence zero. For moving regions excise to one fixed neighborhood of the selected compact fiber over each short parameter interval.

## Limits

CITED ordinary degree, excision and Sard. The result says nothing about Jacobian bounds, volume of a neighborhood, or a continuous choice of roots. Equivariance is needed at the starting system only. I did not verify the infinite presentation changes in §3.

## Tried on

- Yang–Mills (2026-12-26). CHECKED a failed direct application to flat torus constraints. After tree gauge fixing the commutator of two fundamental cycles has zero exponent row. Such a row defeats the determinant test. Even a successful local elimination needs control of the positive integral and its multiplicities.
