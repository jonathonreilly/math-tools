---
name: Energy control from local functionals on changing patches
does: Force a normalized energy to vanish using local primitives that need not agree where charts switch.
use_when: A static estimate holds after subsequence extraction but the limiting object cannot be followed differentiably in time.
kind: decay-and-gaps
field: Ricci flow
status: proved
checked: Codex proved the abstract estimate by direct integration and checked the fixed-parameter order. The geometric collar construction is not independently verified.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Bounded-scalar-curvature-and-smooth-extension-of-four-dimensional-Ricci-flow-September-24-2026/paper.pdf §6, positive core variation, uniform functional smallness and vanishing energy and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Path-selection-and-an-elliptic-inequality-on-degenerating-Ricci-flat-trees-September-24-2026/paper.pdf §§2 and 7, source of the static estimate
found: 2026-12-22
---

## Statement

**PROVED** in the flow application. **CHECKED** in this abstract form. Fix $N$ and for each index $i$ take a time interval $I$, numbers $a>0$, $K\ge0$, a nonnegative Lipschitz cutoff $\eta$, and a finite nonnegative absolutely continuous partition of unity $\chi_j$ subordinate to intervals carrying $C^1$ functions $E_j$. Require $\eta^2\chi_j$ compactly supported inside the corresponding intervals. Assume
\[
 \sum_j\int \eta^2\chi_j E_j'\ge
 a^4\{(2-CN^{-2\alpha})K^2-\epsilon_i(K+1)^2\},
\quad |\eta E_j|\le\zeta_i a^4 W
\]
on active patches for the second bound, with $\alpha>0$, $C$ independent of $N$, $\epsilon_i,\zeta_i\ge0$ tending to zero for fixed $N$, $W\ge0$, and
\[
 \|W\|_2+\|2|\eta'|+\eta\sum_j|\chi_j'|\|_2\le C_N(K+1).
\]
If $2-CN^{-2\alpha}>0$ then $K_i\to0$. The actual length power $a^4$ can be replaced throughout by any common positive scale factor independent of time.

## Why it works

**CHECKED.** Integrate by parts separately on each patch. The absolute upper bound is $\zeta_i a^4 C_N^2(K+1)^2$. Hence $K/(K+1)\le \sqrt{(\epsilon_i+C_N^2\zeta_i)/(2-CN^{-2\alpha})}$. This also rules out divergence of $K$. Never match the $E_j$ at a switch.

**PROVED.** For the uniform smallness input, a failing sequence of patch-time choices admits a subsequence with one fixed tree. In root units its renormalized functional is $o(M)$ with $M$ the dimensionless Ricci error, zero functional if $M=0$. Returning to interval units costs $a^2$, while $\eta M\le C_{\rm subseq} a^2W$. Their product contradicts failure at order $a^4W$. The collar is built from fixed material data on each patch. On the true flow the first variation pairs $\tfrac12 Rg-\mathrm{Ric}$ with $-2\mathrm{Ric}$, leaving $2|\mathrm{Ric}|^2-R^2$.

## Limits

**CHECKED.** Fix $N$ before taking the small error limit. Many fast switches can violate the derivative budget even if each $E_j$ is small. An energy estimate still needs a theorem ruling out scale change at small energy.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), worth testing.** Use a coupling interval where the defect crosses two specified levels. Try local bulk-subtracted free energies in overlapping effective descriptions. Test the sign and normalization of the derivative lower bound first. For a fixed volume the second coupling derivative is a variance, but subtracting the doubled torus leaves a difference of variances without automatic sign. Any useful lower bound must distinguish the nonabelian weight and survive summing patch derivatives. No such lower bound was obtained.
- Yang-Mills mass gap (2026-12-29), row 2756, gpt-6.3-astra max, four sessions, author only, not checked. Worked out on the Wilson field, one trial. Differentiated a conditional primitive at a ball boundary. Outcome: FAILED directly, §13.25. The covariance with the boundary score can involve the entire exterior. The component calculation (154) below replaces this primitive. Numbers in brackets are equations of the [write-up](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/astra63-toolkit-chains.md).
