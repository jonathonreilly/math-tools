---
name: An ordered-cap envelope by adjacent ratios
does: Bound a rank-dependent integral over overlapping intervals by a single discrete convolution.
use_when: Endpoints vary under unequal upper bounds and the price depends on how many intervals remain active.
kind: bound
field: Analysis of algorithms
status: proved
checked: CHECKED the endpoint perturbation and multi-affine vertex argument by hand, including tied caps.
source: https://arxiv.org/pdf/2612.40044 Appendix A, Lemma A.1 and Lemma 7.1, pp. 43–44
found: 2026-12-26
---

## Statement

PROVED. Let $c_1\ge\cdots\ge c_M\ge0$ and $\alpha_1\ge\cdots\ge\alpha_M\ge0$, $0<z_1\le\cdots\le z_M$, $0\le s_i\le z_i$. Set $n(u)=\#\{i:s_i\ge u\}$, $\alpha_0=0$. Then
$$\sum_i\frac{c_i}{z_i}\int_0^{s_i}\alpha_{n(u)}du
\le\max_{1\le r\le M}\sum_{j=1}^r c_j\alpha_{r-j+1}.$$
For $c_j=\alpha_j=1/\lceil\sqrt j\rceil$ the right side is at most four.

## Why it works

CHECKED. Among maximizing endpoint lists choose one minimizing their sum. Every positive group of coincident endpoints must contain one at its cap, since sliding that group is locally affine until a collision or a cap. Write $s_i=z_{a_i}$ with $0\le a_i\le i$, choosing the earliest tie, $z_0=0$. On cap interval $\ell$ the count is $n_\ell=\#\{i:a_i\ge\ell\}$. For $\ell\le a_i$ its relative length is
$$(z_\ell-z_{\ell-1})/z_i=(1-x_{\ell-1})\prod_{h=\ell}^{i-1}x_h,\qquad x_h=z_h/z_{h+1},\ x_0=0.$$
Thus for fixed assignments the expression is multi-affine on the ratio cube. Maximize at a binary vertex. Zero ratios delimit blocks, and index $i$ contributes only if $a_i$ lies in its block. For the $j$th retained index out of $r$, the count at its block start is at least $r-j+1$ and its coefficient at most $c_j$. Sum. For inverse square-root weights split at the midpoint and bound each half by two using $\sum_{j\le h}j^{-1/2}\le2\sqrt h$.

## Limits

Zero ratios are vertices of the extended polynomial, not literal zero denominators. Both monotone weight sequences and the cap ordering enter the proof.

## Tried on

- Yang–Mills (2026-12-26). ARGUED, open. Test overlapping contributions to a centered insertion. For each $u$ let $v_i$ be the active vectors and $w$ a common unit probe. Suppose their Gram matrix has norm at most $C$ and the largest $|\langle w,v_i\rangle|$ is at most $K$ times the root mean square over active indices. Then the integral with these absolute projections in place of $\alpha_{n(u)}$ is at most $4K\sqrt C$ for $c_j\le1/\sqrt j$. Indeed the sum of squared projections is at most $C$, so use $\alpha_n=K\sqrt{C/n}$ and the same midpoint bound. Translates of one vector tested against an invariant probe have $K=1$. Uniform Gram control, ranked weights and the reduction from the desired Wilson observable remain open.
- CHECKED failure test. Orthogonality alone is insufficient. Use full unit intervals, $c_i=i^{-1/2}$, orthonormal $v_i$ and $w=\sum_i c_i v_i/\sqrt{H_M}$ with $H_M=\sum_{i=1}^M 1/i$. The integral is $\sqrt{H_M}$ even though the Gram matrix is the identity. Reject a proposed transfer that proves only this matrix bound.
