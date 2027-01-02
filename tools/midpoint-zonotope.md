---
name: Growing a zonotope by rounding half-differences
does: Extracts a nearly cubical section defined by original facets from a body with few inequalities.
use_when: A greedy long segment leaves too few centres available for subsequent choices.
kind: construction
field: Asymptotic geometric analysis
status: proved
checked: CHECKED by the reader for the Gaussian loss, covering step and diagonal dominance.
source: https://arxiv.org/pdf/2612.36542 Theorem 1.3 and §§2.3–2.5 pp. 6–7
found: 2026-12-26
---

## Statement

PROVED. For $d,N\ge1$, a bounded $P=\{x\in\mathbb R^d:|f_i(x)|\le1,\ 1\le i\le N\}$ with linear $f_i$, and $0<\epsilon\le1$, there exist a linear $m$-plane $H$ and $m$ of the inequalities cutting out a parallelotope $Q$ on $H$ such that
\[
m\ge c\epsilon(d/\log(4N))^{1/4},\qquad (1+\epsilon)^{-1}Q\subseteq P\cap H\subseteq Q
\]
for an absolute $c>0$.

## Why it works

PROVED using CITED regular ellipsoids and Prékopa–Leindler. Set $k=\log(4N)$, $s=(k/d)^{1/4}$, $\tau=\epsilon/8$. In suitable coordinates $\gamma((1-\tau)P)\le e^{-\tau d/2}\gamma(P)$ for standard Gaussian mass, and $2\sqrt k B_2$ admits an $sP$-net of size $\le e^{2Csd}$ for $2Cs\le1$, with absolute $C$. Track $L=\{w:w+Z_j\subseteq(1+js)P\}$ for the sum of the first $j$ symmetric segments. When at least half the mass lies outside $(1-\tau)P$, a cap $A=L\cap\{f_i\ge1-\tau\}$ costs at most a factor $4N$.

CHECKED. For $w\pm v$ in opposite caps the geometric mean of the Gaussian densities is $\phi(w)e^{-|v|^2/2}$. Thus the midpoints admitting $|v|\le2\sqrt k$ have mass at least $\gamma(A)-e^{-2k}\gamma(L)$ by Prékopa–Leindler. Rounding $v$ to a common net point $z$ keeps at least $\frac12 e^{-k-2Csd}\gamma(L)$ centres and adds only $sP$ to the dilation. Both endpoints fit, so the segment fits. Take $\lfloor\tau/(4(2C+2)s)\rfloor$ steps if this is at least two, otherwise use a line. After dividing generators by $1+ms$, the chosen facet in each row has diagonal at least $1-\epsilon/4$ and absolute row sum at most one. The largest coefficient then gives a lower norm bound $1-\epsilon/2$.

## Limits

The net and shrinkage must hold in the same coordinates. No efficient search is asserted. I did not rebuild the regular ellipsoid theorem. A fixed distortion approximation of a finite-cotype space cannot contain these cubes with unbounded dimension.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. Untested as an obstruction to replacing an entire Hilbert norm by the maximum of few linear probes. Test for a growing independent linear subspace and uniform distortion. A quadratic integral estimate would escape this obstruction. No gap mechanism.
