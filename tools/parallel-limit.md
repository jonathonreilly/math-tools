---
name: Normalizing approximate parallel sections on a fixed interior region
does: Deduce vanishing of a weighted nonnegative potential even when the unnormalized tests have no local upper bound.
use_when: A reference annulus prevents collapse and the covariant derivative error tends to zero on connected compact regions.
kind: rigidity
field: Spin geometry and elliptic analysis
status: proved
checked: Codex by hand, compactness after normalization and nonvanishing propagation
source: https://hexagonmath.org/2612.08140v1 §15 Propagation of the amplitude and Density and equality
found: 2026-12-26
---

## Statement

PROVED, local form. Let $G$ be a connected relatively compact finite union of open coordinate cubes with smooth frames up to their closures. Use a finite-rank vector bundle with smooth fibre metric and smooth connection $D$ defined near the closure. Let $A\subset G$ be measurable, $P\ge0$ continuous, and $q_j$ smooth with finite $L^2(G)$ norms. If
$$
 \liminf_j\|q_j\|_{L^2(A)}>0,\quad \|Dq_j\|_{L^2(G)}\to0,\quad
 \int_G P|q_j|^2\to0,
$$
then $G$ admits a nowhere-zero parallel section and $P=0$ there.

## Why it works

CHECKED. Put $x_j=\|q_j\|_{L^2(G)}$ and divide by $1+x_j$. The new norms $x_j/(1+x_j)$ stay positive uniformly on a tail, even if the mass moves away from $A$. Bounded connection coefficients give uniform ordinary $H^1$ bounds in each cube. Take a common subsequence converging strongly in $L^2$ on each full cube, hence on the finite union. The limit is nonzero in norm and solves the parallel equation weakly. Iterating its first derivative equations gives smoothness. Parallel transport implies nonvanishing on connected $G$. Restrict the weighted inequality to compact subsets to conclude.

PROVED application. The paper first integrates a scalar residual from infinity to get the reference annulus. For a spinor $\psi$ it uses $f=(|\psi|^2+\tau^2)^{1/4}$, $q=\psi/f$, so $f^2-|q|^2\le\tau$. The same compactness test applied to a putative annihilator yields density of the correction space.

## Limits

Finite rank and compactness on the whole normalization region matter. The argument is qualitative. I did not check the full weighted spinor construction or the global classification.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Open only after an independent compactness theorem. If normalized slow transfer modes produced almost parallel sections in one fixed finite-dimensional region, test for escape into growing representations. Orthogonal constant vectors in increasing rank already defeat strong compactness. No cutoff-uniform compactness is supplied here.
