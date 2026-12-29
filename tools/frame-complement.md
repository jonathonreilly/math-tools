---
name: Complement graph of a saturated frame slice
does: Turn hyperplane saturation in a real equiangular tight frame into a graph feasibility test.
use_when: Only the absolute inner products are specified and a tight hyperplane slice would force equality.
kind: rigidity
field: Frame theory
status: proved
checked: CHECKED by Codex by frame subtraction and the quadratic adjacency identity.
source: https://doi.org/10.5281/zenodo.25651046 Thm 4.1, pp. 7–8
found: 2026-12-26
---

## Statement

**PROVED.** Take a unit real equiangular tight frame of $n$ vectors in dimension $d\ge3$ with off-diagonal absolute inner product $1/q$, integer $q\ge2$, $1\le t=q^2-d\le q$. Suppose $k$ vectors are a tight frame for a hyperplane with unit normal $e$ and the remaining $m=n-k$ have common absolute inner product $\beta$ with $e$. Then
$$
n=d(q^2-1)/t,\quad k=(d-1)(q^2-1)/(t+1),\quad
m=q^2(q^2-1)/(t(t+1)),\quad \beta^2=(t+1)/q^2 .
$$
Orient the remaining vectors positively against $e$. Join pairs of negative inner product. The graph is regular of degree $K=(q-1+m-qn/d)/2$. On the space orthogonal to constants its eigenvalues, with multiplicities, are
$$
r=(q-1)/2\ (m-d),\qquad
-s=(q-1-q(q^2-1)/(t(t+1)))/2\ (d-1).
$$
For $t\le q-2$ the adjacent and nonadjacent common-neighbor counts must be $K-rs+r-s$ and $K-rs$. For $t=q-1$ there must be cliques of size $(q+1)/2$ partitioning the graph without cross edges. For $t=q$ it is empty. Even $q$ is impossible when $t<q$.

## Why it works

**CHECKED.** Tracing the square of each frame operator gives both sizes. Subtract the hyperplane operator $k(I-ee^T)/(d-1)$ from $nI/d$. The oriented analysis map sends $e$ to $\beta\mathbf1$, so the residual Gram matrix $G$ has row sum $n/d$ and $m\beta^2=n/d$. Use $2A=(q-1)I+J-qG$. The matrix $(A-rI)(A+sI)$ is constant on all entries, with diagonal $K-rs$, giving the counts. For $(q,t)=(3,1)$ the required adjacent count is $7-5+1-5=-2$. A rational graph eigenvalue must be integral, and $m>d$ for $t<q$.

## Limits

Necessary only. Complex phases invalidate the binary graph. I did not replay the other sections' sporadic enumerations or state-exclusion certificates.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no direct use. Test the Gram matrix of a proposed finite set of orbit probes first. A continuum of overlap magnitudes already defeats this reduction.
- Equiangular lines (2026-12-26) · ARGUED, open as a search filter for maximal systems with a large tight slice. The test says nothing about systems with no such slice.
