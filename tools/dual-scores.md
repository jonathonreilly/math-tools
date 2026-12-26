---
name: Separating cluster and bond fluctuations by torus homology
does: Bound a cross covariance by the dimension of the homology and localize the centered scores using only qualitative arm decay.
use_when: A score becomes invariant under edge complementation up to a winding correction, and a local resampling matters only via a long connection.
kind: comparison
field: Planar percolation
status: proved
checked: Cycle quotient, two-edge variance lower bound and order of the block limits by hand (Codex)
source: https://hexagonmath.org/2612.08049v1 §§2–3, Theorem 1 part 1 and Lemma 2, pp. 1–3
found: 2026-12-26
---

## Statement

PROVED. On the nearest-neighbor square torus with $N=L^2$ vertices, integer $L\ge3$, take independent fair bonds. Let $K$ count connected components including isolates, $M$ count open bonds, $X=K+M/2$. Then
\[
 N/4096\le\operatorname{Var}X\le N/8,\qquad
 |\operatorname{Cov}(X,M)|\le\tfrac12\sqrt{N/2}.
\]
As $L\to\infty$, $(X-\mathbb EX,M-N)/L$ tends to a centered normal with diagonal covariance $(\sigma^2,1/2)$, $1/4096\le\sigma^2\le1/8$. The elementary covariance bound needs no decay estimate.

## Why it works

CHECKED. Open dual edges across closed primal edges. Over $\mathbb F_2$ the primal open cycle space has dimension $M-N+K$. Its subspace of face boundaries has dimension $K^*-1$ since a choice of faces must be constant on each dual cluster, modulo the global constant. The difference $h$ lies in $[0,2]$ by injection of the quotient into torus homology. Thus $X-X^*=h-1$, and $M^*=2N-M$. Equal laws yield $2\operatorname{Cov}(X,M)=\operatorname{Cov}(h-1,M)$. Use $\operatorname{Var}M=N/2$.

The change in $X$ on opening an edge is $\pm1/2$, so variance tensorization gives the upper bound. For the north and east edges at a vertex the mixed change is nonnegative and equals one if the other incident edges close and the two opposite edges of that square open. This has probability $1/16$. The coefficient on the product of those two fair signs is at least $1/64$. The $N$ such products are orthonormal, giving the lower bound.

PROVED. Keep only edges within disjoint $b$-by-$b$ vertex blocks, count leftover vertices as isolates and recenter both coordinates at their new means. At distance $>r$ from cuts a change of a score difference requires a connection leaving the block. Tensorization gives a squared $L^2$ error for the normalized vector of order
\[
 (r+1)/b+b/L+\Pr_{\mathbb Z^2,1/2}(0\leftrightarrow\partial[-r,r]^2),\qquad 1\le r<b/3.
\]
First send $L$ to infinity at fixed block size for the independent-block central limit theorem, then $b$ to infinity, then $r$. CITED absence of an infinite cluster kills the last term. Standard deviations of every projection are Cauchy by the same approximation. The covariance estimate identifies the zero off-diagonal entry.

## Limits

Failure to recenter leaves a deterministic boundary cost. A growing homology dimension can overwhelm the bound. With interacting bonds one needs a replacement for independent variance tensorization. I did not check the paper's full family of likelihood limits.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No direct estimate. The learned test is to isolate a winding correction before claiming cancellation of two extensive responses. A four-dimensional continuous gauge configuration has no such exact pair of complementary cluster counts here. Even the proved covariance bound grows with the side.
- Random-cluster fluctuation limits away from independent percolation (2026-12-26) — ARGUED. First test invariance of the torus law under duality, including its winding weights, then test the variance comparison. Open for this transfer.
