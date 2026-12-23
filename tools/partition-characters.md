---
name: Character cancellation for fixed-size random partitions
does: Makes prescribed block sums nearly uniform after deleting a small part of an abelian group.
use_when: Sampling without replacement couples several sums and leaves a free remainder class.
kind: concentration
field: Additive combinatorics
status: proved
checked: CHECKED by Codex, variance identity, cross mass, inversion loss and small-block count by hand
source: https://arxiv.org/pdf/2612.33393v1#page=2 (§§3–6, Lemmas 1–3, pp. 2–4)
found: 2026-12-22
---

## Statement

PROVED. Let $G$ be finite abelian of order $n$, $W\subseteq G$, $m=|W|=n-s$, $s\le m$. Partition $W$ uniformly into labeled classes $A_0,\ldots,A_k$ of given positive sizes $w_i$ with minimum $M$. For characters $\chi_0=1,\ldots,\chi_k$ not all trivial,
$$\left|\mathbb E\prod_i\chi_i\left(\sum_{x\in A_i}x\right)\right|\le(m+1)^{k+1}e^{-M(m-s)/(2m)}.$$
If $s\le n/4$, $r\ge2$ integral, $k<r$, $M\ge6r\log(n+1)$, any prescribed sums for classes $1,\ldots,k$ have joint probability $n^{-k}(1+\theta)$, $|\theta|\le1/(n+1)$.

## Why it works

PROVED. Extract the coefficient of $\prod t_i^{w_i}$ in $\prod_{x\in W}\sum_i t_i\chi_i(x)$ and divide by the multinomial. Take radii $w_i/m$ so the type probability costs at most $(m+1)^{k+1}$ in the inverse.

CHECKED. For unit $z_i$ the squared deficit $m^2-|\sum w_i z_i|^2$ equals $\sum_{i<j}w_iw_j|z_i-z_j|^2$. For unequal characters the distance square sums to at least $2(m-s)$ even after arbitrary constant rotations by complete orthogonality. Cross mass between the trivial class group and its complement is at least $mM/2$. Use $\log u\le(u^2-1)/2$ and sum fewer than $n^k$ errors on inversion.

## Limits

Tiny blocks break near-uniformity. For $W=G$, $r$ classes and integer $L\ge6r\log(n+1)$ with $r(L+1)\le n/4$, the probability all except class zero sum to zero is at most $2^rn^{1-r}$. Expose all but one position of each block smaller than $L$, costing at most $2/n$ per forced last element. If the free block is small, its sum is forced by the total too. Designate a large block free and use the preceding estimate on the rest. I did not replay Lean or the second-order asymptotics.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no direct use. The central sign cancels for a single Haar variable, but shared-link Wilson integrations lack this uniform random permutation and the product over a complete orthogonality set.
- Sequenceability in finite abelian groups (2026-12-22) — untested for prescribed subsets. Check the Fourier bias of the omitted set first.
