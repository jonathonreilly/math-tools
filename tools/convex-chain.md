---
name: Sharp inverse decay along convex chains
does: Bounds distant inverse blocks despite unbounded positive diagonal terms.
use_when: Nearest-layer Hessians have two-sided bounds and extra convex terms act inside individual layers.
kind: decay-and-gaps
field: Analysis
status: proved
checked: Codex checked the weighted real-part estimate and gradient resolvent reduction.
source: https://doi.org/10.5281/zenodo.25552030 Theorems 1–2
found: 2027-01-01
---

## Statement

PROVED. Let $A$ be a nonnegative self-adjoint block diagonal operator on a finite orthogonal sum of Hilbert spaces and $H$ a bounded self-adjoint block tridiagonal operator with $mI\le H\le MI,\ 0<m<M$. For $i<j$ and $0\le a<\operatorname{arcosh}((M+m)/(M-m))$,
\[
 \|P_{\ge j}(A+H)^{-1}P_{\le i}\|\le
 \frac{e^{-a(j-i)}}{m-(M-m)(\cosh a-1)/2}.
\]
For finite-dimensional Euclidean layers use a smooth potential with this Hessian structure and bounds in a neighborhood of the whole domain, all space or a bounded nondegenerate closed coordinate box. Add smooth convex potentials within layers. With density proportional to the exponential of minus this sum, the same right side times $\|\nabla f\|_2\|\nabla g\|_2$ bounds the absolute covariance of smooth bounded-gradient functions on the indicated opposite sets of layers.

## Why it works

CHECKED. The alternating sign operator $J$ gives the entire off-diagonal part as $(H-JHJ)/2$, of norm at most $(M-m)/2$. Conjugation by $e^{ak}$ on layer $k$ leaves $A$ and its domain unchanged. The symmetric part changes by $\cosh a-1$ times just that off-diagonal part. The lower bound on the conjugated operator's real part gives the inverse estimate. Conjugate back.

Differentiating the centered Poisson equation gives the Helffer–Sjöstrand formula with the scalar nonnegative Langevin operator in each component and the extra on-site Hessians in $A$. The paper takes smooth convex approximations and uses a slightly enlarged box to pass to hard walls. The operator argument above does not require elliptic boundary regularity.

## Limits

The matrix is a chain with no corner block. In a circle one must adapt the weights or split at cuts. A positive lower bound for the whole dependence between layers is essential.

## Tried on

- Wilson auxiliary law (2027-01-01), FAILED. Its singular Gaussian representation already has Hessian $(1-\beta/2)I$ at the origin. For the paper's 3D sparse grids the result is used inside a controlled chart. Reconstruction still leaves the correlation between the grids.
