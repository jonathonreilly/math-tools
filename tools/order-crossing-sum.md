---
name: Spectral counting by integer crossings and a boundary moment
does: Recover an exact Weyl term with a signed remainder by summing the motions of angular orders.
use_when: Separation of variables makes the order a Jacobi eigenvalue and only integer orders are physical.
kind: counting
field: Spectral theory
status: proved
checked: Codex checked the two Parseval moments, absolute summability and strict counting convention.
source: https://arxiv.org/pdf/2612.37513v1 pp. 3, 7–13, Theorem 1.1, Corollary 2.2 and Lemma 3.5
found: 2026-12-31
---

## Statement

PROVED. For the Neumann Laplacian on a planar disk of radius $R>0$, set $x=R\sqrt\mu$, $\mu>0$. On $\ell^2(\mathbb N_0)$ take the symmetric Jacobi matrix with diagonal $-k$, first off-diagonal link $x/\sqrt2$, remaining links $x/2$, domain $\sum k^2|u_k|^2<\infty$. Its decreasing eigenvalues $b_m(x)$, numbered from one, are the orders $\nu$ solving $J'_\nu(x)=0$ (argument derivative). Counting multiplicities including zero,
$$N_{<\mu}=\sum_m(\lceil b_m(x)\rceil+m-1)
=\frac{x^2}4+\sum_m\{-b_m(x)\}.$$
The first sum has finite support. Braces denote fractional part.

## Why it works

PROVED. The Bessel recurrence gives a square-summable eigenvector with entries $J_\nu/\sqrt2,J_{\nu+1},\ldots$. An order derivative identity gives $b'_m=(x^2-b_m^2)|u_m(0)|^2/x$ for normalized eigenvectors. At integer crossings $x>|b_m|$. Starting at $1-m$, only the first branch leaves upwards. Thus each allowed integer is crossed once at most. Exclude equality at $x$, and the first branch's missing initial crossing cancels against the zero mode.

CHECKED. Parseval on $e_0$ and $S_xe_0$ gives weights summing to one and weighted second moment $x^2/2$. Hence $\sum b'_m=x/2$ and $\sum |b'_m|\le3x/2$. Integrating from zero justifies summing shifts even though the operators themselves have divergent traces. Rounding adds exactly $\{-b_m\}$.

## Limits

I did not rebuild the simplicity or Bessel derivative proof. Without a signed crossing test the ceiling rule can fail. Even exact two-moment data alone do not count levels.

## Tried on

- Yang–Mills (2026-12-31). ARGUED, no direct use. No auxiliary order parameter with one crossing per physical state is known here.
- Pólya's conjecture (2026-12-31). PROVED on the Neumann disk in this source. Open transfer test for other separable domains — look first for an affine initial order grid and check transversality before seeking a sum rule.
