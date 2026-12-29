---
name: A short trace obstruction to moving positive frames
does: Bound a fractional spectral moment of a long product from the cross ratios of any subset of its factors.
use_when: One wants to rule out many good positive factors simultaneously, even with independent changes of coordinates at the cuts.
kind: bound
field: Positive matrices and transfer operators
status: proved
checked: Codex derived the moment bound and separating family by hand and kernel-checked the rational weighted variance step in Lean 4.37.1
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/fock-goncharov-positive-local-systems.html §3, QO 3.40 proof annotation on framed products, as inspiration only. New deduction here
found: 2026-12-28
---

## Statement

CHECKED. Let $M=A_1\cdots A_m$ be square, with strictly positive real rectangular factors of finite nonzero sizes. Let $\lambda_0$ be the Perron eigenvalue. Count other eigenvalues with algebraic multiplicity. For any $r\ge1$ selected factors indexed by $I$, set
$$C_i=\max_{a,b,c,d}\frac{(A_i)_{ac}(A_i)_{bd}}{(A_i)_{ad}(A_i)_{bc}},\qquad h_i=\frac{C_i-1}{2\sqrt{C_i}}.$$
Then
$$\boxed{\ \sum_{j>0}|\lambda_j(M)/\lambda_0|^{2/r}\le\left(\prod_{i\in I}h_i^2\right)^{1/r}.\ }$$
In particular a uniform cap $C_i\le C$ at $r$ cuts costs at most $(C-1)^2/(4C)$ on the right. There is no cost from other factors. This survives similarity of $M$ and padding by zeros in its spectrum. It also passes to limits under convergence of each fixed ordered normalized eigenvalue by bounding every partial sum.

## Why it works

CHECKED. Rescale one factor to give Perron value one. Propagate a positive right Perron vector backwards around the cycle to get $A_i v_{i+1}=v_i$. Conjugating by their diagonal matrices gives row-stochastic $P_i$ with unchanged cross ratios. Propagate a stationary row probability of the product forwards so $\pi_i P_i=\pi_{i+1}$. On $L^2(\pi_{i+1})\to L^2(\pi_i)$ the maps preserve constants and means and contract by Jensen.

For fixed row $a$, put $f(b)=P_i(a,b)/\pi_{i+1}(b)$. Comparing to each other row and averaging yields $\max f/\min f\le C_i$. Its mean is one. With $\ell=\min f$,
$$E(f-1)^2\le(1-\ell)(C_i\ell-1)\le h_i^2,$$
from $(f-\ell)(C_i\ell-f)\ge0$ and $(C_i-1)^2-4C_i(1-\ell)(C_i\ell-1)=(C_i+1-2C_i\ell)^2$. Average over $a$ to bound the squared Hilbert–Schmidt norm on the mean-zero subspace.

For clarity about the exponent below one, pad the restricted maps with zeros. Products of the first $k$ absolute eigenvalues of the restricted product are bounded by the products of the first $k$ singular values of each selected map, multiplied together. This follows by taking exterior powers and using norm at most one on the others. Taking logs gives prefix inequalities for decreasing lists. They imply inequalities for sums of $(x-t)_+$ by maximizing over prefix lengths, hence for sums of $e^{p x}$ by integrating against $p^2 e^{p t}dt$, $p=2/r$. Zeros contribute nothing. Ordinary Hölder on the resulting product of $r$ singular-value lists proves the box.

## Limits

CHECKED. Consider $M=P+n^{-2}(1-P)$, $P$ the uniform rank-one orthogonal projection in dimension $n+1$, $n\ge2$. The excited trace is $1/n$ and its doubled trace divided by the square of its trace tends to one. Yet for fixed $r>4$ the short moment is $n^{1-4/r}$. No factorization, even after moving bases, can have $r$ factors of uniformly bounded cross ratio. This obstruction to a method is compatible with success of the desired long-period estimate.

## Tried on

- Yang–Mills mass gap (2026-12-28) · ARGUED. For $M=T^D$ on a current Wilson rectangle, the left side is $\operatorname{Tr}[(T/\lambda_{\max}(T))^{2D/r}]-1$ for positive trace-power data. If $r$ divides $2D$ it is testable on the shorter period with the same transverse size. One can replace the Perron value in the denominator by any upper bound, for example $(\operatorname{Tr}T^D)^{1/D}$. An excess over the proposed cap rules out those $r$ good cuts even for signed changes of basis that give positive factors. A failure at one cutoff rejects a claim covering that cutoff only. See [the alternating construction](alternating-frames.md) for an even-cut converse. Untested on the Wilson trajectory.
