---
name: Backward solution of triangular attached-disc equations
does: Produce holomorphic discs with independently movable centers whose centers approach a prescribed endpoint of a path.
use_when: Real recentering maps depend polynomially on later blocks and an initial arc admits complex perturbations.
kind: construction
field: Boundary scaling in several complex variables
status: proved
checked: CHECKED by Codex for the sign convention, triangular derivative and polynomial moment passage.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Semialgebraic-universal-covers-of-normal-projective-varieties-September-24-2026/build/sections/localization.tex#L27-L81 (§3, accessible containment) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Semialgebraic-universal-covers-of-normal-projective-varieties-September-24-2026/build/sections/localization.tex#L308-L456 (§3, triangular disc equation)
found: 2026-12-26
---

## Statement

**PROVED (limiting equation).** Split \(\mathbb C^d\) into finitely many ordered blocks. Let \(G_j(u_{>j})\) be real polynomial square matrices with \(G_j(0)=I\). Let \(F:[0,1]\to\mathbb C^d\) be Lipschitz, \(a:S^1\to[0,1]\) Lipschitz and zero on an open arc, and \(\chi\ge0\) a smooth nonzero bump there. For any complex block parameter \(\zeta\), there is a unique mean-zero real \(C^\alpha\) correction \(u\), \(0<\alpha<1\), making
\[
 u_j+G_j(u_{>j})F_j(a)+\chi\zeta_j
\]
the boundary values of a holomorphic disc continuous up to the circle. Its center depends with full real rank on \(\zeta\). If the schedules equal one except on sets of measure tending to zero (the arc may shrink), the unperturbed centers tend to \(F(1)\).

## Why it works

**CHECKED.** Let \(H\cos n\theta=\sin n\theta\) for \(n>0\), \(H1=0\), and use normalized means. Starting with the last block put \(V_j=G_jF_j(a)+\chi\zeta_j\) and
\[
 u_j=-H\operatorname{Im}V_j-\operatorname{Re}V_j+\langle\operatorname{Re}V_j\rangle .
\]
This removes exactly the negative Fourier modes. The center is \(\langle V_j\rangle\), with only later blocks entering through \(G_j\). Each diagonal derivative is \(\langle\chi\rangle I\). The linearization in the correction variables is identity plus a strictly triangular operator, inverted by a finite geometric series. At zero perturbation the last correction tends to zero in every finite \(L^q,\ q>1\). For a monomial of degree \(m\) use Hölder with \(mq\) for its factors and continue backwards.

**CITED.** Boundedness of harmonic conjugation in Hölder and \(L^q\) spaces is used. **PROVED.** The paper persists the discs under small differentiable perturbations, deforms schedules from zero and uses pseudoconvexity to fill them. A fixed ball of centers then survives, and one-variable subanalyticity upgrades recurrent inclusion to eventual inclusion.

## Limits

**CHECKED.** First fix the schedule, then the perturbation radius, then the scale. No uniform inverse with shrinking arc follows. The equation alone guarantees no domain containment. I did not audit the subanalytic path replacement or the finite-scale operator convergence.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No use seen. Local gauge fixing does not supply triangular complex recenterings with a domain-filling principle.
- **ARGUED · Boundary scaling with degenerate Levi form (2026-12-26).** Check the last block for dependence on its own unknown. A feedback term removes the finite inverse. Untested beyond these families.
