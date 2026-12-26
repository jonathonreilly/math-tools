---
name: Tetrahedral shell construction for a three-branch pressure
does: Creates a stable radial reference gas whose scaled pressure has three explicit competing branches.
use_when: A single species needs different effective occupancies without labels or a fixed cell lattice in the interaction.
kind: construction
field: Continuum statistical mechanics
status: proved
checked: Codex checked the Gram obstruction, deletion factor, cluster rates and common crossing by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-continuum-temperature-singularity-for-a-radial-pair-potential-September-24-2026/paper.pdf §2 and §4, free-cluster limit · https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-radial-continuum-phase-transition-with-algebraic-decay-September-24-2026/paper.pdf §2 and §6, bare core and three limiting planes
found: 2026-12-22
---

## Statement

**PROVED** for two separate cores in $\mathbb R^3$. Fix $\Delta=10^{-3}$, $\ell=e^{-t}$ with $t>1$ large, $I=[\ell,(1+\Delta)\ell]$. Use either of the following radial pair energies.

- The first equals $t^2+(\ell/r)^{12}$ below $\ell$ (infinite at zero), vanishes on $I$, equals $t^2$ above $I$ up to distance one and is zero from one onwards.
- The second equals $t^2$ on $[0,\ell]\cup[(1+\Delta)\ell,1]$, vanishes on the middle third of $I$ and from $1+1/t$ onwards, and interpolates affinely across the gaps.

For inverse temperature $\beta>0$ let $Q_t$ be the infinite-cube limit of $(tV)^{-1}\log\sum_{N\ge0}e^{thN}\int_{V^N}e^{-\beta\sum_{i<j}\psi_t(|x_i-x_j|)}dx/N!$, where $V$ denotes the cube and its volume. Let $p$ be the limiting maximum number of points per unit volume with separations at least one. Locally uniformly in $(\beta,h)$,
\[
 Q_t\longrightarrow\max\{0,ph,4ph-9p\}.
\]
Both cores have energy at least $t^2\sum n_i^2/8-t^2N/2$ on a partition into cubes of side $1/4$, with counts $n_i$.

## Why it works

**CHECKED.** Five mutually shell-separated points would give four vectors after subtraction and scaling with Gram matrix within $4(2\Delta+\Delta^2)<1/2$ in norm of the matrix with diagonal one and off-diagonal $1/2$. Its smallest eigenvalue is $1/2$, contradicting dimension three. **CITED** Motzkin–Straus, also derived in the papers, gives at most $3m^2/8$ shell edges among $m$ points. This pays for quadratic stability.

**CHECKED.** Delete all endpoints of close non-shell pairs. Each removed particle costs at least $t^2/2$ in the aggregate. Summing over all possible deleted labels contributes at most $\exp(Ve^{th-\beta t^2/2})$. In a clean configuration edges below one form cliques since two short edges span less than one. Roots are unit-separated. A size-$m$ cluster pays $\ell^{3(m-1)}$ in relative volume, hence its exponential rate is $mh-3(m-1)$, affine in $1\le m\le4$. Only the endpoints matter. Lower bounds come from slightly dilated packings, with one freely moving center and either no satellites or three satellites in balls of radius proportional to $\Delta\ell$ around a regular tetrahedron. Take thermodynamic limits before removing packing slack.

The ideal reward $\beta A d^2/2$ at density $d$, $A=3/(2p)$, adds $0,3\beta p/4,12\beta p$ respectively to the three branches. All meet at $(1,-3/4)$ with noncollinear slopes.

## Limits

I did not audit the entire thermodynamic-limit construction. The limiting crossing alone does not force a corner for any finite $t$. The two tails subsequently added in the papers have different guarantees.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22) · no direct use.** The construction deliberately changes the interaction to create coexistence. It is a warning against deriving uniqueness from stability and symmetry alone.
- **ARGUED · Continuum liquid–vapor transition (2026-12-22) · untested for Lennard–Jones.** Test whether the attractive shell suppresses larger connected clusters. In an ordinary fluid the short-bond graph need not break into cliques, so this explicit count cannot be assumed.
