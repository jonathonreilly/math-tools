---
name: Sparse orthogonal sheets with bounded doubling
does: Builds a uniformly doubling Hilbert set defeating all finite-dimensional bi-Lipschitz targets and transfers finite witnesses to one compact Banach subset.
use_when: A covering bound controls one scale but a proposed coordinate system has to work coherently at all scales.
kind: counterexample
field: Banach space geometry
status: proved
checked: Codex checked scale counts, tail diameters, recurrence and cluster placement by hand. Rademacher, Lebesgue differentiation and Dvoretzky are cited inputs.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-doubling-Hilbert-subset-with-no-finite-dimensional-bi-Lipschitz-embedding-September-25-2026/main.pdf §2, sparse displacements, §§3–5, obstruction, §7, compact assembly
found: 2026-12-26
---

## Statement

**PROVED.** In $\mathbb R^2\oplus\bigoplus_{j\ge1}^{\ell_2}\mathbb R^{N_j}$ put $r_j=1000^{-j}$ and choose positive integer pairs $(N_j,W_j)$ with every pair recurring infinitely. Over a base point $(x,y)$ allow, at level $j$, zero or $r_je_{j,i}$ for an orthonormal coordinate $i$. A color $i\in\{1,\ldots,N_j\}$ is allowed if **either** $y/r_j$ **or** $x/(W_jr_j)$ lies in an open interval $(q,q+1)$ with $q\equiv i-1\bmod N_j$. Take every finite-support choice of such displacements. This fixed set $S$ is $\lambda$-doubling for $\lambda=76800$ yet has no finite-distortion bi-Lipschitz embedding into a finite-dimensional real normed space.

Every infinite-dimensional real Banach space contains a compact subset with the same obstruction and doubling constant at most $1+6\lambda^8$.

## Why it works

In a ball of radius $t$, coordinates at $r_j>t$ are fixed. At most one level has $t/64<r_j\le t$. Each projected interval meets at most 129 strips in its direction there, hence fewer than 300 choices including zero. The remaining squared diameter is at most $2(t/64)^2/(1-10^{-6})$. Divide a side-$2t$ base square into $16^2$ cells. Points in the same cell with the same intermediate choice have diameter $<t/2$. Take centers in the groups.

For a putative Euclidean embedding with lower constant 1 and upper constant $D$, fix $N>(1+2D)^k$ in dimension $k$. Fixing finitely many displacements gives an open planar sheet. Take the closure of the pairs of squared derivative norms at differentiability and Lebesgue points of all sheets. Approach its lexicographic maximum within $n^{-4}$ and take a square of mean square derivative error below $n^{-8}$ (**CITED** differentiation). Choose a later $(N,n)$ level so fine its period width is less than $n^{-8}/100$ times the side. Trim to full blocks, retaining half each side. Adding the new orthogonal displacement gives exactly the incompatible bounds of [crossing-energy](crossing-energy.md). Finite-dimensional norms are equivalent.

For compact transfer, choose a finite $X_j\subset S$ forbidding distortion $\le j$ in $\mathbb R^j$. Otherwise normalize at a basepoint and use compactness of the product of closed image balls to satisfy all pair constraints. By **CITED** Dvoretzky, place each finite span with distortion below two in the Banach space. Four halvings and recentering give cluster doubling at most $\lambda^4$. Translate and rescale each cluster into radius $a_j/100$ at $a_jv$, $a_j=2^{-j}$, $v$ a fixed unit vector. Adjoin zero.

A radius-$t$ ball's tail with $a_j\le t/4$ fits in one half-ball at zero. If two larger clusters meet the ball, their distance is at least $97/200$ times the larger scale, so all meeting larger scales lie in $(t/4,400t/97]$. There are at most five. Each intersection is covered by two halvings from a cluster ball of radius $2t$. The singleton-cluster case needs no upper scale restriction. Compactness follows from shrinkage. A putative Euclidean embedding of distortion $D$ restricts to a forbidden witness for $j\ge\max(k,2D)$.

## Limits

This defeats exact uniform distortion on the infinite set. It does not rule out dimension depending on cardinality or additive error. The finite witnesses come by compactness with no bound on their sizes.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, failed as a general compression principle.** Even compactness and uniform doubling together cannot justify finitely many bi-Lipschitz boundary coordinates. The example gives no obstruction to an observable-specific integral estimate.

