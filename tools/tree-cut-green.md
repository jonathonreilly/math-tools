---
name: Reciprocal tree cuts for small-source potentials
does: Converts second moments of inverse cut sizes along a tour into a uniform Hölder estimate in source mass.
use_when: A random spanning tree turns cuts into time intervals and its dual measures their sizes.
kind: bound
field: Random planar maps and potential theory
status: proved
checked: CHECKED here by regrouping the polarized two-forest sum, testing parallel edges and summing the grid cost.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Linear-Clock-for-Random-Walk-on-Tree-Weighted-Planar-Maps-October-5-2026/linear-clock-random-walk-tree-weighted-planar-maps.pdf — §6, forest representation through summation over scales, and §7, uniform resolvents
found: 2026-12-22
---

## Statement

**PROVED** (§6). Take the uniform law on pairs of a rooted connected planar map with $n\ge1$ edges and a spanning tree, all edges of conductance one. Set $N=2n,\ \mu(x)=\deg(x)/N$ (loops count twice), and $H$ the counting-measure Laplacian. For $0<\rho<1/2$ there is a map-measurable $A$ with $\sup_n\mathbb E A<\infty$ such that simultaneously for $\mu(f)=0,\ |f|\le1$,
$$Hu=\mu f,\quad\mu(u)=0\quad\Longrightarrow\quad
\|u\|_\infty\le A\,\mu(|f|)^\rho.$$

The following is the reusable sufficient condition. Conditional on a connected finite multigraph draw a uniform spanning tree $T$. Require a cyclic tour of $N$ slots visiting vertices with frequencies $\mu>0$ and placing the smaller-mass component $S_e$ of each deleted tree edge on a cyclic interval $I_e$ (break ties consistently). Let $b_e$ count all crossing edges with multiplicity. For dyadic $M\le N/2$, require
$$\sup_{M,t}\mathbb E U_{M,t}^2\le C,\quad
U_{M,t}=\sum_{e:\ M\le |I_e|<2M,\ t\in I_e} b_e^{-1}.$$
Expectation includes graph and tree. These inputs suffice for the same conclusion.

## Why it works

**PROVED.** For $q=\mu f$, the matrix-tree expansion with a rank-one source, polarized against $\delta_x-\mu$, gives
$$u(x)=\mathbb E_{T\mid G}\sum_{e\in T}
 q(S_e)\,[1_{x\in S_e}-\mu(S_e)]/b_e.$$
Each two-forest is produced by precisely $b_e$ choices of the added edge. **CHECKED** on two vertices with $b$ parallel edges, the formula gives potential difference $q(x)/b$ as required.

A grid of $O(N/M)$ points spaced at most $M/4$ apart (all points for small $M$) hits each relevant interval through $t$ within $2M$ of $t$. Only boundedly many grid points are this close on a regular grid. Thus $\mathbb E\sup_t U_{M,t}\lesssim\sqrt{CN/M}$ by summing squares. The centering term uses the tour average of $U$. Bound $|q(S_e)|$ by $(2M/N)^{1-\rho}\mu(|f|)^\rho$. **CHECKED** the remaining dyadic series costs $O(\sqrt C/(1-2^{\rho-1/2}))$. Take the conditional expectation of that random weighted sum given the graph.

**PROVED** in the map application, condition on the interlacing schedule and horizontal tree. A cut size is one plus the distance between the two corresponding dual contour points, since only odd traversals cross the cut. On balanced schedules the conditional inverse has $L^2$ norm $O(M^{-1/2})$. Smaller sides through a slot are nested, their count bounded by the horizontal contour diameter in a window of length $O(M)$, of $L^2$ size $O(\sqrt M)$. Triangle inequality suffices, even with dependent denominators. Bad schedules have exponentially small cost up to polynomial factors.

## Limits

The grid argument gives no endpoint at $1/2$. The independent conditional dual contour is special. The Dyck distance tails were not independently checked. In §7 the estimate removes a local source with a compensator far away, leaving a harmonic function amenable to equicontinuity. That step also needs harmonic compactness.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), untested.** No direct fit. The transfer kernel has continuous states and no such tour. A finite approximation would first have to bound the reciprocal-cut moment uniformly as resolution increases.
- **ARGUED · Random walk scaling on critical random maps (2026-12-22), open.** For correlated contours test the conditional negative second moment at matched primal times. A polynomial loss changes the summability threshold and may destroy the uniform estimate.
