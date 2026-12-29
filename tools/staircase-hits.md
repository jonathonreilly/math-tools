---
name: Staircase witnesses on stretched grids
does: Reduce hitting convex hulls by arbitrary points to counting hits on dyadic rectangles.
use_when: A union of many disjoint scales must avoid the same prescribed set after convexification.
kind: counterexample
field: Discrete geometry
status: proved
checked: CHECKED by Codex by the high-row weight bound and exact anchor count.
source: https://doi.org/10.5281/zenodo.25652635 §§3–4, Lemmas 4.1–4.6, pp. 3–7
found: 2026-12-26
---

## Statement

**PROVED.** For integer $t\ge8$ set $m=2^{t+2}$, $B=4^{m+1}$ and $P=\{(4^i,B^j):0\le i,j<m\}$ with integer indices. For every $X\subset\mathbb R^2$ of size at most $2^{t-1}$ there exists $S\subset P$ of size at least $(t-1)2^{t-1}$ with $\operatorname{conv} S\cap X=\varnothing$. Thus with $r=2^{t+5}/(t-1)$ a weak $1/r$-net has size $>2^{t-1}$.

## Why it works

**CHECKED.** Ignore points outside the grid bounding box. For $q$ inside, take the largest index $I$ with $4^I\le2q_x$ and least $J$ with $q_y\le2B^J$. Any convex representation uses some point with $i\ge I,j\le J$. Otherwise the total weight above row $J$ is at most $2/B$, giving $q_x\le4^{I-1}+2\cdot4^{m-1}/B<4^I/2$.

Choose integer anchors $0\le a<m/2\le b<m$. For $1\le s<t$ put $W=2^{t+1-s},H=2^{s+1}$. Take the quarter $W/2\le i-a<W,\ H/2\le b-j<H$. These quarters are disjoint in $i$, each of size $2^t$. A hit on the convex hull of any union of them requires $I\ge a,J\le b$ and a witness in one included quarter. For that scale $I-W<a\le I$, $J\le b<J+H$, at most $WH=2^{t+2}$ anchors. At most half of all anchor-scale pairs are hit. Take an anchor with at least half the scales free and join those quarters.

## Limits

The vertical base must dominate the entire horizontal spread. The result has logarithmic gain along the displayed sequence. No general upper bound follows.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use seen. Wilson link coordinates lack this extreme anisotropic order.
- Weak epsilon-net problem (2026-12-26) · ARGUED, open. A higher-dimensional version would need a simultaneous witness for all projected indices. Test first on convex combinations supported on distinct coordinate extremes.
