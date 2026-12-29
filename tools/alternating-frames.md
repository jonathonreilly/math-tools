---
name: Positive factorization from a fractional trace
does: Realize a nonnegative spectrum with small fractional trace by alternating a bounded positive matrix and its adjoint.
use_when: One wants to know whether unrestricted changes of frame reduce the difficulty of bounding a long trace.
kind: construction
field: Positive matrices and transfer operators
status: proved
checked: Codex constructed both probability spaces and checked the matrix product by hand. This is an original deduction here
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/fock-goncharov-positive-local-systems.html §3, QO 3.40, proof annotation on chains of positive matrices, as motivation only
found: 2026-12-28
---

## Statement

CHECKED. Let $M$ be a nonzero positive semidefinite Hermitian matrix, normalized to have largest eigenvalue $1$. Write the other **positive** eigenvalues as $\lambda_j$, repeated with multiplicities. Fix an even $r\ge2$ and put
$$s=\left(\sum_j\lambda_j^{2/r}\right)^{1/2}.$$
If $s<1$, then up to unitary conjugacy and adjoining zero eigenvalues, $M=(KK^*)^{r/2}$ for a real rectangular matrix $K$ with strictly positive entries. Its cross ratio $C=\max K_{ij}K_{kl}/(K_{il}K_{kj})$ satisfies
$$q(K)=\frac{\sqrt C-1}{\sqrt C+1}\le s.$$
Conversely, for **any** positive factorization with $r$ selected factors having $q\le b<1$, even with extra factors, $s\le 2b/(1-b^2)$. In particular the infimum of the maximal $q$ over unrestricted padded $r$-factor realizations lies between $s/(1+\sqrt{1+s^2})$ and $s$ when $s<1$. The constants are independent of dimension and $r$.

## Why it works

CHECKED. Write $\sigma_j=\lambda_j^{1/r}$. For $s=0$ use the constant kernel. Otherwise take a uniform binary cube with at least one more point than the number of $\sigma_j$, and distinct nonconstant Walsh characters $f_j$ on it. On another space take pairs $(j,\pm)$ with mass $p_j/2$ each, $p_j=\sigma_j^2/s^2$. Use $g_j(k,\pm)=\pm\mathbf1_{k=j}/\sqrt{p_j}$. Each family is orthonormal and centered. Set
$$K(x,y)=1+\sum_j \sigma_j f_j(x)g_j(y).$$
Only one term contributes at each pair, so the values are $1\pm s$. In Euclidean coordinates multiply by square roots of row and column masses, which cancel from cross ratios. Thus $C\le((1+s)/(1-s))^2$. The singular values on the displayed orthonormal systems are exactly $1,\sigma_j$. Everything else is killed. Taking the indicated power gives the required spectrum. Pad either space by splitting atoms with identical kernel values as needed.

The converse is [the short-trace bound](short-trace-veto.md), since $(C-1)/(2\sqrt C)=2q/(1-q^2)$. For a countable summable list of $\sigma_j^2$ use an infinite binary product with its product probability and countably many pairs. The same proof gives bounded measurable kernels and equality on nonzero spectral subspaces, with extra null spaces allowed. The finite obstruction passes to spectral truncations or to Hilbert–Schmidt limits with convergent normalized eigenvalues.

CHECKED. There is a direct partition-function test with no Perron estimate. For $M=(T/\|T\|)^D$, $T\ge0$ self-adjoint, set $t=2D/r$ and $\delta_t=2\log\operatorname{Tr}T^t-\log\operatorname{Tr}T^{2t}$, assuming finite nonzero traces and a top eigenvector. Writing $R=T/\|T\|$, we have $1\le\operatorname{Tr}R^{2t}\le\operatorname{Tr}R^t=1+s^2$. Thus
$$e^{\delta_t/2}-1\le s^2\le e^{\delta_t}-1.$$
For a common cap $0<b<1$, $\delta_t\le\log(1+b^2)$ suffices in the unrestricted construction. Any $\delta_t>2\log(1+4b^2/(1-b^2)^2)$ excludes it. The obstruction holds for finite positive factorizations and spectral limits covered by the short-trace bound.

## Limits

The construction allows arbitrary bases, changes of the intermediate spaces and null directions. It does not give a local representation of a prescribed microscopic factor. For the exact matrix power $T^D$ of a positive semidefinite $T$, the alternating singular bases are two different realizations of its spectral basis for $T^{D/r}$, provided the padded dimensions agree. For odd $r$ the two bases need not close. No rate follows from an unknown spectrum.

## Tried on

- Yang–Mills mass gap (2026-12-28) · ARGUED. For a fixed transverse box and $M=(T/\|T\|)^D$, take $r=4$. A uniformly vanishing best cross-ratio parameter is equivalent to vanishing excited trace at **half** the period, with arbitrary padding. At fixed tolerance use the inequalities above. Reject a four-cut proposal if a lower bound for that half-period trace exceeds $4b^2/(1-b^2)^2$ after removing the vacuum. This explains why unrestricted spectral changes of basis alone do not supply a Wilson estimate. Open for a constructive choice using local SU(2) data.
