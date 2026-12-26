---
name: Propagation of a joint ellipse bound along lines
does: Transport one spatial capacity bound through a shear and a time refinement on a large submeasure.
use_when: Line directions and intercepts can be dependent and times have controlled branching conditional on each line.
kind: multiscale
field: Geometric measure theory and Fourier restriction
status: proved
checked: Codex checked the quantifier order, the focusing obstruction and terminal power cancellation. The incidence and compactness arguments remain unaudited.
source: [Manuscript](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Elliptic-capacity-propagation-and-Fourier-restriction-to-the-sphere-September-24-2026/Elliptic-capacity-propagation-and-Fourier-restriction-to-the-sphere-September-24-2026.pdf) §2, geometric propagation, §§3–5 and §7, terminal capacity and mass [TeX lines 1–142](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Elliptic-capacity-propagation-and-Fourier-restriction-to-the-sphere-September-24-2026/build/sections/01-geometric.tex#L1-L142)
found: 2026-12-22
---

## Statement

PROVED (manuscript theorem). Fix $0<s\le1,\ 0<\kappa<1/10,\ q<1+2s-10\kappa$. For sufficiently small fixed $\epsilon>0$ and any fixed finite $D\ge1$, consider standard Borel probability laws along $M=2^n\to\infty$. Let $U,V$ be uniformly bounded planar random vectors determined by a base label, and $0\le T<1$. Almost surely given that label, at every dyadic depth $0\le j\le n$ there are at most $M^\epsilon2^{sj}$ time cells of positive probability and each has probability at most $M^\epsilon 2^{-sj}$. For every ellipse $E$ centered at zero with radii $M^{-D}\le w\le L\le1$, assume, uniformly in independent centers,
$$
 \Pr(U\in u+E,V\in z+E)\le K W(E),\qquad W(E)=L^{1+\kappa}w^{1-\kappa}.
$$
Here $K$ can vary with the instance. There exists a dominated measure $\nu$ of total mass $M^{-o(1)}$ satisfying simultaneously for all $v\in M^{-1}\mathbb Z$, centers and ellipses with $M^{-(D-1)}\le w\le L\le1$,
$$
 \nu\{\lfloor MT\rfloor/M=v,\ U\in u+E,\ V+vU\in x+M^{-1}E\}
 \le M^{-q+o(1)}K W(E).
$$
The time error can be chosen before $D$. The little-oh need not be uniform in unbounded complexity.

## Why it works

PROVED route. A failure leaves heavy anisotropic tests at successive lags. [Tilted boxes](tilted-boxes.md) limit the simultaneous choices of axis. Trace heavy tests backwards, keeping the large growth rate of a putative failure. Regularize the counts of the sheared observations and differentiate their entropy profiles using [sheet peeling](sheet-peeling.md). The source uses planar incidence bounds (CITED) for the resulting scalar projections, paying for dependence between time and angle, and compares each possible change in aspect ratio with the required growth. The theorem depends on those comparisons.

CHECKED downstream use. In the packet argument $M=m^2$. Raise both output radii to a common floor as needed to cover endpoint uncertainty. The ratio $W(E)/|E|$ can only decrease. Apart from losses $m^{10\kappa+\zeta+o(1)}$ for tolerance $\zeta>0$, square-root capacity costs $m^{1-s}\sqrt h$ at a height $h>0$. Time support plus a frame bound gives mass factor $m^{-2(1-s)}$, while a fourth moment gives $h^{-1}$. The smaller is bounded by their geometric mean, cancelling the entire height and time cost. Both estimates must hold for the same output.

## Limits

CHECKED. For $U$ uniform on the unit disk, $V=0$ and independent uniform time, the source test holds with $K=1$. At $v=0$ a unit test has full bin mass $M^{-1}$, violating a full-law estimate with $q>1$. The surviving mass can go to zero. No endpoint, effective uniform constant, or proof of the full projection and limiting argument is certified here.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no direct use. Even proving this for a linearized holonomy would leave an uncontrolled complementary measure and a power loss.
- Restriction in four dimensions — ARGUED, untested. The first obstruction is an analogue of the angular exclusion when a heavy ellipsoid has two long axes.
