---
name: Common routing by distance bands and grid multicuts
does: Convert a grid multicut bound into one random terminal retraction with simultaneous edge congestion control.
use_when: One extension must work for all boundary data without knowing their gradients.
kind: construction
field: Metric geometry and optimization
status: proved
checked: Codex checked the first-exit argument, overlap, band constants and convex separation
source: https://github.com/tmrajala/ai-mathematics/blob/69315f882a1ff2daba92c8aace17aeb3d2708719/grid-multicut.tex §§2, 4–5, TeX lines 279–301 and 814–973
found: 2026-12-22
---

## Statement

PROVED. On the nearest-neighbour grid $\{1,\ldots,2^m\}^n$, $m\ge0,n\ge2$, let $K$ be a unit-cost multicut rounding constant. This means any nonnegative lengths $p$ separating every demanded pair by distance at least one permit at most $K\sum p_e$ edge deletions disconnecting those pairs. The source gives $K=K(n)$. For any nonempty terminal set $S$, there is one distribution of retractions $R:G\to S$ with simple paths from $Rv$ to $Rw$ for every edge $vw$, such that every grid edge has expected path load at most
$A=144K+5+6/\log 2$.
Consequently $La(v)=E[a(Rv)]$ is positive, preserves constants and has edge total variation at most $A$ times that of **any** extension of $a$.

## Why it works

CHECKED. Given positive prices $\ell$, take $b(v)=d_\ell(v,S)$, and bands $t\le b<2t$, $t=2^{k+\theta}$ with one uniform shift. Demand disconnection of same-band pairs farther than $t/2$. Length $2\ell_e/t$ on edges touching $t/2<b<3t$, zero elsewhere, is feasible even on exit. Each edge occurs in at most six enlargements. Map each band portion of a surviving component to a nearest terminal of a representative. Movement is at most $3b$. Same-band image distances sum to at most $(144K+1)\sum\ell_e$, charging $12t+\ell_e$ on each cut. For different bands use $6b_{\min}+4\ell_e$, with crossing probability at most $\ell_e/(b_{\min}\log 2)$ if the minimum is positive.

Route shortest paths. This gives one good load vector per price, including zero prices by limits. If their convex hull missed the box $m_e\le A$, a separating functional would be nonnegative and contradict its own price test. Telescope values on the paths and average.

## Limits

The minimax step works for any finite family of candidate routings with this price property. Dimension-only control here uses unit deletion costs and an intact grid. No sharp value of K was checked.

## Tried on

- Yang–Mills mass gap (2026-12-22) · ARGUED. Open for routing multiple scalar seam corrections. Price only a narrow separating set first. Failure of a uniform movement bound there kills this implementation. Gauge-covariant transport would also need a path-dependent holonomy error estimate.
