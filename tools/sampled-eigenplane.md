---
name: Detecting an exceptional eigenplane in a random principal submatrix
does: Lift a second singular value estimate from a sample to a whole bounded-degree graph.
use_when: Only small induced samples have a tractable distribution and their mean degree grows.
kind: comparison
field: Random graphs
status: proved
checked: CHECKED by Codex. Recomputed the shared-index variance and the min–max step including opposite eigenvalue signs.
source: https://hexagonmath.org/2612.09667v1 §7, sample to whole graph, spectrum proposition.
found: 2026-12-28
---

## Statement

PROVED in the round graph. CHECKED deterministic sampling version. Let $A$ be a simple undirected graph adjacency matrix on $D$ vertices with maximum degree at most $2d$. Fix $\epsilon>0$. If $\sigma_2(A)\ge\epsilon d$, $s\le D$ and $sd/D\to\infty$, then a uniform $s$-subset $I$ satisfies
$\sigma_2(A[I])\ge\epsilon sd/(4D)$ with probability $1-o(1)$ uniformly over such graphs.

## Why it works

CHECKED. Start with independent vertex indicators $\xi_i$ of mean $q=s/(2D)$. For two orthonormal eigenvectors spanning the exceptional plane, any basis member $w$ has $\|w\|_\infty^2\le2/(\epsilon^2d)$ by the row equation. Restricted Gram entries have variance $\le2q/(\epsilon^2d)$. For basis members $w,v$, symmetrize $u_{ij}=A_{ij}(w_i v_j+w_j v_i)/2$. The restricted form has mean $q^2 w^TAv$ and variance bounded by
$4q^3\sum_i(\sum_j u_{ij})^2+2q^2\sum_{ij}u_{ij}^2\le8q^3d+2q^2$
by grouping pairs sharing one or both indices. Thus on this fixed plane the Gram matrix is $q(I+o(1))$ and the form is $q^2(A_{\rm plane}+o(d))$. Test each unit $w$ against $Aw/\|Aw\|$ inside the plane to avoid sign cancellation. Min–max gives $\epsilon qd/2$. With high probability the sample fits in $s$ slots. Fill uniformly, using singular value monotonicity under compression.

## Limits

CHECKED. Diagonal entries would have mean factor $q$, not $q^2$. A bounded sampled degree invalidates concentration. The distributional comparison between first rounds and a sequential construction is a separate CITED input.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, untested for finite approximations to a normalized transfer kernel. Kill if row square sums after vacuum normalization grow too quickly for a feasible sample, or the approximation misses a localized mode. Even a second eigenvalue bound alone leaves trace multiplicities uncontrolled.
