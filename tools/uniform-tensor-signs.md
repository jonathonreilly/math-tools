---
name: One tensor separating every product of separated pairs
does: Build a multilinear form attaining both signs with a fixed margin on every admissible binary product.
use_when: The pairs will be chosen after the test and their within-pair angles stay away from zero and pi.
kind: concentration
field: Probability and operator algebras
status: proved
checked: CHECKED by Codex via the Hamming volume, eigenvalue bounds, Gaussian density comparison and net extension.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Nuclear-dimension-and-Jiang-Su-stability-without-elementary-subquotients-September-23-2026/paper.pdf — §7 (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Nuclear-dimension-and-Jiang-Su-stability-without-elementary-subquotients-September-23-2026/build/sections/07_gaussian.tex#L11-L79)
found: 2026-12-26
---

## Statement

PROVED. Fix an integer $k\ge2$ and $0<r<1$. For all sufficiently large $n$ there is a real tensor $G\in(\mathbb R^k)^{\otimes n}$ of Euclidean norm at most $2k^{n/2}$ such that **simultaneously** for every list of unit pairs $(u_j^0,u_j^1)$ with $|\langle u_j^0,u_j^1\rangle|\le r$, the values
$$
 \left\langle G,\bigotimes_{j=1}^n u_j^{\alpha_j}\right\rangle,\qquad
 \alpha\in\{0,1\}^n
$$
include a value above $1/2$ and one below $-1/2$. The stated lemma needs just one $n$. The norm and eventual existence follow in its proof.

## Why it works

Choose $0<a<\min(\log 2-\log(4/3)-(\log 3)/4,-(\log r)/4)$. Greedily retain $N=\lfloor e^{an}\rfloor$ binary words at distances above $\lfloor n/4\rfloor$. A deleted ball costs at most $3^{n/4}(4/3)^n$ by weighting distance $b$ by $3^{-b}$. For fixed pairs, standard independent Gaussian tensor entries give evaluations with diagonal variance one and off-diagonal covariances bounded by $r^{n/4}$ in modulus.

CHECKED the covariance eigenvalues lie in $[1-\lambda,1+\lambda]$ for $\lambda=Nr^{n/4}\to0$. The joint density is bounded by $((1+\lambda)/(1-\lambda))^{N/2}$ times that of independent normals of variance $1+\lambda$. Thus missing one of the signs at threshold one costs at most $2q^N$ with fixed $q<1$ eventually, since the one-coordinate lower-tail probability tends to $\Phi(1)<1$.

Take a net **inside the admissible set** in maximum coordinate distance at mesh $(4nk^{n/2})^{-1}$. Its log size is $O_k(n^2)$ by packing, dominated by $N$. The norm condition fails with probability at most $1/4$ by the second moment. Telescoping a product costs at most $n$ mesh units in norm, losing at most $1/2$ on the chosen tensor.

## Limits

No effective small tensor order or large fraction of good words follows. After normalizing $G$ the certified margin can be exponentially small. Separation must be uniform, including from antipodal coincidence.

## Tried on

- Yang–Mills (2026-12-26). ARGUED test contrasts in nontrivial representation blocks via [full signs](full-tensor-signs.md). Uniform separation fails on lists restricted to the vacuum. Even on separated lists two good words could have negligible Gibbs weight. This fails as a direct free-energy estimate.
