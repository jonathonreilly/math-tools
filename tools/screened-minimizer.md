---
name: Restrict geometric estimates to separated energy minimizers
does: Produces an explicit exclusion distance at a minimizing configuration and passes the energy bound to arbitrary competitors.
use_when: A geometric certificate requires clearance that the full competitor class lacks.
kind: comparison
field: Coulomb systems
status: proved
checked: CHECKED by Codex · the disk normalization, cancellation of boundary charge and the union-of-disks argument.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Triangular-minimality-for-planar-Coulomb-renormalized-energy-September-23-2026/paper.pdf §3, Green representation and separation, §4, assembly
found: 2026-12-22
---

## Statement

**PROVED.** On a square flat torus of area $n\ge2$ integral let $G$ be mean zero with $-\Delta G=2\pi(\delta_0-1/n)$. A minimizer of $\sum_{i\ne j}G(x_i-x_j)$ over $n$ distinct sites has lift separation at least $r_*=1/\sqrt\pi$. The same holds for the puncture energy, which differs by a positive scaling and a configuration-independent self term. Thus any lower bound for that energy valid on the subclass of such separated configurations holds for every distinct configuration.

## Why it works

**CHECKED.** Compactness and logarithmic blowup ensure a minimum. Freeze all sites except $q$. The sum $\Phi(x)=\sum_{p\ne q}G(x-p)$ has its global minimum at $q$. Around each frozen site use
$$\phi(r)=-\log(r/r_*)+\pi(r^2-r_*^2)/2\quad (r<r_*),\qquad \phi=0\quad(r\ge r_*).$$
The disk embeds since $r_*<\sqrt n/2$. Both value and slope vanish at the boundary. Inside, $\phi>0$, and distributionally $-\Delta\phi=2\pi(\delta_0-1_{B_{r_*}})$. Now $\Psi=\Phi-\sum_{p\ne q}\phi(|x-p|)$ is continuous even at the frozen sites. In the union of disks $-\Delta\Psi\ge 2\pi/n$. The union has area at most $n-1$, and on its boundary $\Psi=\Phi$. The minimum principle excludes $q$ from the union, since there $\Phi(q)>\Psi(q)\ge\min_{\partial\mathrm{union}}\Phi\ge\Phi(q)$. Distinct translates of one point are already farther apart.

## Limits

**CITED.** The paper credits the screened-disk idea to Lieb, Rougerie and Yngvason. Its use here supplies a uniform Voronoi edge distance $1/(2\sqrt\pi)$ for a torus minimizer. It gives no separation of arbitrary configurations or near minimizers, and the whole-plane approximation is a further input.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED. No use seen for a log partition function. Replacing a Gibbs average by its minimizer loses the fluctuation contribution.
- ARGUED (2026-12-22) · Untested. Coulomb crystallization problems with a spatially varying background, if an embedded screening domain with the right density can be constructed.
