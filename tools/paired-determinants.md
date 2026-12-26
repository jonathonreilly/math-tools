---
name: Deleting root factors to control paired Cauchy determinants
does: Get Gaussian decay in the number of labels despite poles in one half of a pair product.
use_when: A product of two cross-ratios is bounded while only one family of denominators stays separated.
kind: bound
field: Ising form factors and complex analysis
status: proved
checked: Codex checked the Cauchy identity, the deletion count and logarithmic submean estimate.
source: https://hexagonmath.org/2612.08230v1 Appendix A, first lemma on the complete pair product, used in §§4–6
found: 2026-12-26
---

## Statement

PROVED. Set $H(v,w)=(v-w)/(1-vw)$ for complex arguments. For lists $z,u$ of length $N$ with $1-z_i z_j$ and $1-u_i u_j$ nonzero for all $i,j$ including the diagonal, let $P_{ij}=H(z_i,z_j)H(u_i,u_j)$ for $i<j$. Also allow joint limits of the arrays $(u,P)$. Suppose $|u_i|,|P_{ij}|\le M$ and $|1-u_i u_j|\ge\delta>0$ throughout. Then
$$\left|\prod_{i<j}P_{ij}\right|\le C^N e^{-\kappa N^2}$$
for $C,\kappa>0$ depending only on $M,\delta$. One may divide out $(z_i-z_j)^2$ for all pairs within a fixed block of $\ell$ labels if their divided factors are bounded holomorphic functions, with $C$ enlarged depending on that bound and $\ell$.

## Why it works

CHECKED. The determinant $D(w)=\det[1+H(w_i,w_j)]$ equals $\prod_{i<j}H(w_i,w_j)^2$ by pulling out the factors $(1+w_i)(1-w_j)$ in the Cauchy matrix. On a fixed polydisk about $u$ keep the denominator gap. Among finitely many small disks covering the range, one contains $k\ge cN$ entries. Dilate those about its centre by $\lambda$, $|\lambda|\le2$, keeping half the gap. A zero of order at least $k(k-1)$ at zero and Hadamard on the outer circle give $|D|\le2^{-k(k-1)}(C\sqrt N)^N$ at one.

PROVED. In each angular row choose a largest entry. For an off-diagonal winner reserve one copy of its root factor from $D(u)$. At most $N$ copies are used, at most two per pair. The winner times the reserved factor is bounded by $2M/\delta+M$. CHECKED. For the remaining holomorphic product average its logarithm over circles of radius $r$ in the root polydisk. Jensen gives each removed numerator mean log at least $\log r$ and each denominator at most $\log K$ with $K$ uniform. Deletion thus costs at most $(K/r)^N$. Hadamard for the angular determinant costs another $N^{N/2}C^N$, absorbed by reducing $\kappa$ before taking square roots.

## Limits

ARGUED. The gap includes self-pairs. For a fixed divided block, apply the bound off the block and pay for its linearly many incident pairs individually. A growing block is different. I did not verify that every continued Ising branch satisfies the assumptions.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED — untested for a many-particle contribution to a transfer trace. Demand the exact paired product and a root gap uniform in the lattice spacing first. A root approaching its reciprocal, including itself, kills this estimate. No Wilson factorization of this form is known to me.
