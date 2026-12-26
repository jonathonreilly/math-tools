---
name: Bounding Neumann reflection errors by free paths
does: Pay for reflecting a short-range repulsive potential by estimating close pairs at walls under the original state.
use_when: Reflection diagonalizes an interaction but pointwise comparison fails for a nonmonotone potential.
kind: comparison
field: Bose gases with bounded repulsion
status: proved
checked: Codex checked the endpoint reduction, ordered pair estimate and wall scaling. Local density tails and later box energy estimates were not proved here.
source: OpenAI math, [§2, free paths and local pairs](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Quantum-Depletion-for-Fixed-Bounded-Repulsive-Potentials-October-5-2026/build/source/sections/setup.tex#L203-L268), [§3, wall correction and cosine basis](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Quantum-Depletion-for-Fixed-Bounded-Repulsive-Potentials-October-5-2026/build/source/sections/energy.tex#L62-L110)
found: 2026-12-22
---

## Statement

**PROVED · Path estimate.** On a periodic cube of volume $V=K^3$, let $H_N=-\sum_i\Delta_i+\sum_{i<j}W(x_i-x_j)$ with bounded even nonnegative $W$. Take the positive normalized labeled ground state $\Phi$, $\mu=\Phi^2dx$ and energies $E_j$ with the same potential. Assume $E_N-E_{N-m}\le cm$. On $[-T,T]$, $0<T\le1$, weight independent Brownian paths (generator $\Delta$, Lebesgue starts) by $e^{2TE_N}\Phi(X_{-T})\Phi(X_T)$ times the exponential of minus the integrated interaction. For nonnegative reversal-invariant functionals of $m$ distinct paths,
$$
 \mathbb E\prod_{i=1}^m H_i(\omega_i)
 \le e^{2Tcm}\mathbb E_{Y\sim\mu}\prod_{i=1}^m\mathbb E_{\rm free}^{Y_i} H_i .
$$
Here $\mathbb E_{\rm free}^{Y_i}$ starts at time $-T$. A functional can be enlarged by adding its reversal. **CITED** The ground-state path identity uses Feynman–Kac.

**PROVED · Wall estimate.** Suppose $K\ge2$, $D\ge1$, $r\asymp D^{-1}$, $0<r\le1$, and a radial $W$ of range $r$ has $\|W\|_\infty\lesssim D^2$, with uniform $c$. Assume $\mathbb E_\mu(\sum_i e^{-2d_K(Y_i,z)})^2\lesssim D^2$ uniformly in $z$, using periodic Euclidean distance. Partition into cubes of side $E>4r$ dividing $K$. Restrict to each cube in the Neumann form sense and reflect its interior pair interaction evenly at all faces. For the original ground state, the sum of the expected local energies is at most $E_N+CV/E$.

## Why it works

**CHECKED.** Delete interactions touching the marked labels. At their endpoints $y,z$ the remaining semigroup costs at most $e^{-2TE_{N-m}}g(y)g(z)$ where $g(y)=\|\Phi(y,\cdot)\|_2$. By reversal symmetry replace the product by $(g(y)^2+g(z)^2)/2$ and integrate either square. This preserves the original starting marginal, including its correlations. A constant extra coordinate supplies $c$ when $(N/V)\int W$ is bounded.

Use $T=1$ and time zero. The free probability of a cube of side $r$ at bounded distance from $z$ is at most $Cr^3e^{-2d_K(Y_i,z)}$ by the periodized Gaussian. Sum over two distinct labels. Each pair of nearby such cubes has expected ordered count at most $CD^2r^6$. The density moment here comes from the paper's **CITED** count estimates. Added mirror pairs must be within $O(r)$ of one another and of a wall. There are $O((V/E)r^{-2})$ covering cubes, boundedly many neighbors and images per cube. Multiply by $D^2r^6$ and the potential height $O(D^2)$ to get $O(V/E)$. Between-box repulsion can be discarded. Reflection means summing $W(p_z(x)-y)$ over translated copies, with coordinate $i$ reversed precisely for odd $z_i$. Even extension yields the ordinary Fourier multipliers on the Neumann cosines.

## Limits

**CHECKED.** This is an expectation in a specified state, with gradients restricted before any sector splitting. Differentiating sharp sector indicators would add an uncontrolled boundary term. A hard core invalidates the height estimate. Attraction would break deletion monotonicity.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), untested.** Mark a few plaquette neighborhoods on a reflection plane. First estimate the normalized partition ratio after deleting their couplings. The analogue of $c$ must stay bounded. A cost per microscopic face can still diverge at fixed physical area.
- **ARGUED · Bose condensation near the critical temperature (2026-12-22), untested.** Check for a thermal substitute for the ground-state removal cost that accounts for permutations.
