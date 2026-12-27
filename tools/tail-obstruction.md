---
name: Injecting a joint obstruction into every tail cokernel
does: Upgrades separate finite-head solvability and compatibility to one exact joint solution without convergence of the finite solutions.
use_when: Two commuting equations act on different indices and the cokernel of a combined operator can be bounded only at high indices.
kind: local-to-global
field: Homological algebra and operator theory
status: proved
checked: CHECKED by hand here, including the off-diagonal head residual, linearity and the two cancellations. The small-length estimate is an external input.
source: https://github.com/openai/math/blob/0364b3e06d/preprints/The-strong-Birch-and-Swinnerton-Dyer-conjecture-for-elliptic-curves-over-Q-December-25-2026/build/main.tex#L2517-L2586 (§3, simultaneous equations on paired indices)
found: 2026-12-27
---

## Statement

**PROVED, abstract algebraic form.** Work in a module \(M\) split as finite head plus tail \(M=H_l\oplus S_l\) for each cutoff \(l\), with the given inclusions and projections admissible. Let \(Q=1-T\) be block diagonal for each split, commute with \(J=1-P\), and be injective on each head. Subscripts \(*\) mean square tail compressions. Assume
\[
 A_*=Q_*+T_*J_*=1-T_*P_*
\]
is injective for each \(l\). Consider pairs \(Ju=Qv\) having \(u_{H_l}\in QH_l\) for every \(l\), modulo \((Qx,Jx)\), \(x\in M\). This obstruction module injects into \(\operatorname{coker}A_*\) for each \(l\). Thus if a nonnegative length, monotone under injections and zero only on zero objects, tends to zero on these cokernels, every such pair is solvable. If \(1-TP\) on \(M\) is injective the solution is unique. The same argument applies locally when the maps and head solutions define sheaf morphisms.

## Why it works

**CHECKED.** Solve the first equation on the head, uniquely, and extend that solution \(y\) by zero. Subtract \((Qy,Jy)\). Call the resulting tails \(u_*,v_*\). Since the first residual has zero head, \(J_*u_*=Q_*v_*\) even when \(J\) mixes head and tail. Send the pair to \([u_*+T_*v_*]\). Changing it by an actual solution changes this by \(A_*\) of the solution's tail.

If \(A_*z=u_*+T_*v_*\), apply \(Q_*\) and \(J_*\) in turn. Commutation and compatibility give
\[
 A_*Q_*z=A_*u_*,\qquad A_*J_*z=A_*v_* .
\]
Cancel \(A_*\). Extend \(z\) by zero and add \(y\). The remaining second error is supported on the head and killed by \(Q\), so it vanishes. No inverse norms or compactness of the sequence of head solutions were used.

**PROVED / CITED.** The paper takes \(T\) and \(P\) on disjoint axes. Products decay in both indices and the §3 disk determinant argument supplies injectivity and shrinking tail length, using *Cohomology II* [III] §§58–60. See [moving the anchor](anchored-submean.md). This is the algebra in the detection step used again in §15.

## Limits

**CHECKED.** An unbounded formal inverse need not act in the chosen module. If \(J=0\) and \(Q\) multiplies coordinate \(j\) by \(1/j\) on \(\ell^2\), then \(u_j=1/j,\ v=0\) passes all finite tests but has no joint solution. Here the tail range is dense yet not onto. A size that ignores dense nonclosed images cannot certify exactness.

## Tried on

- **ARGUED · Yang–Mills (2026-12-27), untested.** Model a boundary correction and a gauge constraint as equations on independent axes. Check commutation on a single common edge and look for a head null vector before estimating any tail. If only weak convergence or small norm of each omitted mode is available, the length hypothesis is missing. This does not directly bound a scalar free energy.
- **ARGUED · Small-divisor cohomological equations (2026-12-27), open as a test.** Seek shrinking cokernel size for a combined difference of two commuting actions. The diagonal example rules out using only solvability on trigonometric polynomials.
