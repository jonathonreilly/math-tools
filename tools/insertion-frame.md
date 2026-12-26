---
name: Normalized insertion with a Fourier frame
does: Add a hard-core particle without changing the old marginal and recover a volume factor in a symmetric heat trace.
use_when: The energy is extensive and naive normalization or symmetrization loses a factor growing with volume.
kind: comparison
field: Many-body spectral theory
status: proved
checked: Codex checked the isometry, derivative cancellation, frame normalization and permutation factor. Spatial tail estimates not checked.
source: OpenAI math, [§3, normalized insertion](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Ground-state-condensation-in-the-dilute-hard-sphere-gas-September-24-2026/build/sections/spatial.tex#L130-L211), [§3, insertion and free energy](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Bose-Einstein-condensation-at-positive-temperature-in-the-dilute-hard-sphere-gas-October-5-2026/build/sections/energy.tex#L163-L344)
found: 2026-12-22
---

## Statement

**PROVED · Hard-core form.** On a flat three-torus of volume $V=K^3$ take the Dirichlet form $q_n=\sum_i\|\nabla_i F\|_2^2$ on configurations at pair distances $>r>0$. Let $w$ be a smooth real unit orbital. If on the support of $F$ at most $k$ old positions are within $2r$ of $\operatorname{supp} w$, and $C\|w\|_\infty^2kr^3\le1/4$ for a sufficiently large numerical $C$, one can append a coordinate preserving the old position marginal, with
$$
 q_{n+1}[\widetilde F]\le q_n[F]+C(\|\nabla w\|_2^2+\|w\|_\infty^2kr)\|F\|_2^2.
$$
Old symmetries persist. The new coordinate is distinguished.

**PROVED · Thermal step.** For $w=V^{-1/2}$, $K\ge100$, $j=n+1$, $Cjr^3/V\le1/4$, and any bounded attractive one-body field $-W\le0$, the symmetric partition functions at $\beta>0$ obey
$$
 Z_j^{(-W)}\ge(cV/j)\exp[-\beta(1+Cjr/V)]Z_{j-1}^{(-W)}.
$$

## Why it works

**CHECKED.** Multiply $w(y)$ by the minimum over old points of a cutoff increasing from zero at $1.1r$ to one at $2r$ with slope $O(1/r)$. Normalize in $y$ for each $X$, obtaining $a_X$. Its squared pre-normalization mass is at least $3/4$. Only a minimizing index contributes almost everywhere, giving the volume $O(kr^3)$ times $O(r^{-2})$. Normalization projects old derivatives off $a_X$, so all real kinetic cross terms cancel. Clip the normalizing denominator below $1/2$ away from the support.

For the constant orbital use $v_pF=F(X)a_X(y)e^{ip\cdot y}$ with $p\in(2\pi/K)\mathbb Z^3,\ |p|\le1$. Each is isometric with extra energy at most $1+Cjr/V$, including the field. Parseval and $V|a_X|^2\le C$ give $\sum v_pv_p^*\le CI$. Apply spectral Jensen on each inserted old eigenvector and sum at least $cV$ frequencies. Nonnegative heat kernels let the full symmetrizer keep just permutations fixing the new label, at cost $1/j$.

## Limits

**CHECKED.** A complex orbital can retain a derivative connection. Fermionic permutation signs invalidate the last step. The result does not use a normalized product trial with independent old and new coordinates.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), untested.** Try normalizing a real gauge-equivariant extension separately above each coarse field. First bound the sum of squared horizontal derivatives of that normalized extension. A growing bulk cost or a missing reverse comparison makes it unusable for the pressure difference.
- **ARGUED · Dilute Bose critical temperature (2026-12-22), open.** Optimize the momentum window against the entropy loss $\beta^{-1}\log(j/V)$ before sending the density to zero.
