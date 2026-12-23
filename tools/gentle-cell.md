---
name: Smooth cell measurements with a kinetic energy budget
does: Measure several local operators while controlling the mean increase of a transported Dirichlet form.
use_when: Moving one particle changes only a bounded number of cell averages by a small operator norm.
kind: comparison
field: Quantum lattice systems
status: proved
checked: Codex derived the graph version and its explicit error by Plancherel and Minkowski.
source: Hexagon 2612.05912v1 [§6.1, Lemma 6.1, (6.1), pp. 13–14](https://hexagonmath.org/pdf/2612.05912v1#page=13)
found: 2026-12-22
---

## Statement

PROVED for spin cells. CHECKED generalization. On a finite graph let $f_x$ lie in finite-dimensional Hilbert fibers, $\sum_x\|f_x\|^2=1$. Give unoriented edges nonnegative weights $w_{xy}$ and unitary transports $U_{yx}$ with reverse inverse. Let
$$K(f)=\sum_{\{x,y\}} w_{xy}\|f_y-U_{yx}f_x\|^2+\sum_x b_x\|f_x\|^2,\quad b_x\ge0,$$
and $\sum_y w_{xy}\le D$. In each fiber take a finite list of commuting self-adjoint $A_{ix}$. After transport across each edge at most $r$ entries differ, each by operator norm at most $\delta$. For a real smooth $g$ supported on $[-1,1]$, $\int g^2=1$, $\eta>0$, multiply $f_x$ by
$$M_x(s)=\prod_i \eta^{-1/2} g((s_i-A_{ix})/\eta).$$
The outcome density is $\|M(s)f\|^2ds$. For the normalized outputs $f_s$ of positive density,
$$\sqrt{\mathbb E K(f_s)}\le\sqrt{K(f)}+\sqrt D\,r\delta\|g'\|_2/\eta.$$
Each output component has $A_{ix}$ spectral support within $\eta$ of $s_i$.

## Why it works

CHECKED. Integration of a squared single factor gives identity. On a vector $\xi$ the integrated squared norm of the difference for $A,B$ is bounded by $\|g'\|_2^2\|A-B\|^2\|\xi\|^2/\eta^2$, by Plancherel and $\|e^{itA}-e^{itB}\|\le|t|\|A-B\|$. Telescope changed factors, integrating unchanged left and right factors as isometries. Split each edge difference into the measured old difference and the mismatch acting on the transported initial vector. Minkowski in the edge and reading variables gives the bound, since the outgoing weighted mass is at most $D$. Normalization cancels the density.

## Limits

No simultaneous diagonalization across the edge is required. Within a fiber commutation gives the spectral support claim. The cost is in square-root energy. For cell averages in the source $r\le2$, $\delta=O(l^{-d})$, $D\le2dh$ for $h$ holes. I did not check the free-domain compactness argument.

## Tried on

- **Yang–Mills (2026-12-22)** ARGUED, priority test, untested. Smoothly measure gauge-invariant block averages before splitting slow and fast configurations. Test $\sqrt D\,r\delta/\eta$ against the square root of the target energy while $\eta$ still resolves the sectors. If the relevant kernel moves an entire slice, a local-hop count cannot be assumed. No bound here relates a sampler energy to physical transfer energy.
