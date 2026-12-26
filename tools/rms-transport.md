---
name: From fourth moments of deletion densities to coherent cell averages
does: Bound the loss between arithmetic and quadratic averages using local changes of measure that need only agree after projection.
use_when: The squared amplitudes have tractable marginal laws and the target error must be smaller than their local fluctuations.
kind: local-to-global
field: Quantum depletion
status: proved
checked: Codex checked projection and interpolation, and sharpened the grid factor by counting paths. The estimates on the lifted densities remain inputs.
source: OpenAI math, [§5, adjacent deletion measures](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Quantum-Depletion-for-Fixed-Bounded-Repulsive-Potentials-October-5-2026/build/source/sections/local-palm.tex#L531-L610), [§7, root mean square comparison](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Quantum-Depletion-for-Fixed-Bounded-Repulsive-Potentials-October-5-2026/build/source/sections/assembly.tex#L54-L125), [§9, paths in a coarse cell](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Quantum-Depletion-and-Momentum-Distribution-in-the-Dilute-Hard-Sphere-Bose-Gas-October-5-2026/build/sections/assembly.tex#L115-L193)
found: 2026-12-22
---

## Statement

**PROVED · Reduction.** Index nonnegative $s_i\in L^2(dY)$ by an $m\times m\times m$ grid, $m\ge1$. For each undirected nearest-neighbor edge $e=(i,j)$ suppose that for $v=i,j$ a finite reference measure $P_{v,e}$ projects to $s_v^2dY$ and $\ell_{v,e} P_{v,e}$, $\ell_{v,e}\ge0$, projects to the **same** measure $r_e\,dY$ for both endpoints. Define
$$
 d_e=\sum_{v\in e}\int|\ell_{v,e}-1|^4dP_{v,e},\quad \bar d=m^{-3}\sum_{e}d_e,\quad
 D=\left\|\sqrt{\mathbb E_i s_i^2}-\mathbb E_i s_i\right\|_2^2
$$
using uniform indices. The paper's path bound gives $D\le864m^6\bar d$ with constants made explicit. **CHECKED · Refinement.** $D\le864m^4\bar d$. If the actual cell averages $a_i$ have $\mathbb E_i\|a_i-s_i\|_2^2\le\epsilon$, then $\|\sqrt{\mathbb E_i s_i^2}-\mathbb E_i a_i\|_2^2\le2D+2\epsilon$.

## Why it works

**CHECKED.** Put $Q(y,z)=(y-z)^4/(y^2+z^2)$, with $Q(0,0)=0$. The projected likelihood $r_e/s_v^2$ is a conditional expectation. Insert $\sqrt{r_e}$ in the difference. Using $|1-\sqrt x|\le |1-x|$, the fourth power triangle bound and conditional Jensen gives $\int Q(s_i,s_j)dY\le8d_e$, also when one density vanishes.

For independent uniform $i,j$, write $A=\mathbb E_i s_i^2,b=\mathbb E_i s_i$ pointwise. By Cauchy–Schwarz, $\tfrac12\mathbb E_{i,j}Q\ge(A-b^2)^2/A\ge(\sqrt A-b)^2$ where $A>0$. Further,
$$
 |\sqrt y-\sqrt z|^4\le Q(y,z)\le8|\sqrt y-\sqrt z|^4 .
$$
Telescope the square roots along a path, paying at most $(3m)^3$ by Hölder. Bounding every path sum by all edges gives $D\le32(3m)^3\sum_e d_e$.

For the improvement, change coordinates in order $1,2,3$. On a specified edge in direction $k$, the two transverse coordinates fix the target values before $k$ and the source values after $k$. There are at most $m^2$ free transverse choices and $m^2$ choices for the axial endpoints. Thus at most $m^4$ of the $m^6$ ordered pairs use that edge. Multiply the previous estimate by $m^{-2}$. Jensen gives the last assertion.

## Limits

**CHECKED.** Both densities must describe the same projected comparison measure. A rejected event has likelihood zero and contributes its full reference mass. A second moment alone does not supply this rate. Even the improved cost requires $m^4\bar d$ to be small. Nonnegative amplitudes do not control varying phases.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), untested.** Compare amplitudes of a cut under nearby displacements after integrating out the interior. Test whether rare representation labels make the fourth moment grow faster than the path gain allows. A local coherence estimate would still need a trace estimate for all orthogonal states.
- **ARGUED · Dilute Bose gas at the critical temperature (2026-12-22), untested.** Check first for a common projected law after conditioning on exchange cycles crossing the cell. The estimate does not control long cycles by itself.
