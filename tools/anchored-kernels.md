---
name: Rank bounds from anchored kernel intersections
does: Rules out proposed ranks by counting remaining zeros on every forced intersection.
use_when: Each nonzero input can vanish at only a bounded number of evaluation sites.
kind: counting
field: Finite geometry and coding theory
status: proved
checked: CHECKED by Codex the incidence count, monotonicity and integer secant. No enumerative optimum assumed.
source: https://arxiv.org/pdf/2612.41165v1 §6 Theorem 4 (20)–(21), pp. 20–21
found: 2026-12-26
---

## Statement

**PROVED.** Let $N>z\ge1$ and $\ell\ge1$ be integers. Let $L_i$ be linear maps on $\mathbb F_q^\ell$ to arbitrary vector spaces over that field with ranks $b_i$. Every nonzero vector lies in at most $z$ kernels. For each $A\subseteq[N]$ of size $a<z$, put $d=(\ell-\sum_{i\in A} b_i)_+$. Then
$$\sum_{j\notin A}(q^{(d-b_j)_+}-1)\le(z-a)(q^d-1).$$
Every $z+1$ ranks sum to at least $\ell$. For each integer $0\le r<d$, writing $M=N-a$, the sum of ranks outside $A$ is at least
$$\left\lceil\frac{M([q+(q-1)r]q^{d-r-1}-1)-(z-a)(q^d-1)}{(q-1)q^{d-r-1}}\right\rceil.$$

## Why it works

**CHECKED.** Intersect the anchored kernels and choose a $d$-dimensional subspace of their intersection. Each remaining map kills at least $q^{(d-b_j)_+}-1$ nonzero vectors there, each vector has at most $z-a$ remaining zeros. This avoids even needing the paper's monotone ratio in the actual intersection dimension. That ratio is zero up to $t=b_j$ and then $q^{-b_j}-(1-q^{-b_j})/(q^t-1)$ for $t>0$. The integer secant at $r,r+1$ of $b\mapsto q^{(d-b)_+}-1$ is a lower bound on integer arguments by convexity. Sum and rearrange. The subset condition is joint injectivity.

## Limits

When $d=0$ the count is vacuous. Apply all choices of anchors together. The inequalities do not construct maps, and the paper's numerical profile searches were not replayed.

## Tried on

- ARGUED · Yang–Mills (2026-12-26) — No direct use. A uniform bound on exact zero sites for linear evaluations is absent for arbitrary real transfer eigenfunctions.
