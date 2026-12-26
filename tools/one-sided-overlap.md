---
name: One-sided density preservation in overlap estimates
does: Bounds a translated correlation at the cost of one full density and a factorial collision error.
use_when: A square-root loss in a two-point bound is fatal and the density is quantized.
kind: bound
field: Additive combinatorics
status: proved
checked: CHECKED by Codex for the integer inequality, shift summation and a continuous counterexample
source: https://arxiv.org/pdf/2612.41269#page=20 (§3, Lemma 3.3, pp. 20–21, application (6.9) p. 41)
found: 2026-12-26
---

## Statement

**PROVED (finite estimate).** On $\mathbb R\times G$ with $G$ finite abelian, use Lebesgue times uniform probability measure $\mu$. Let $f=DK$ be a probability density for $D>0$, $K$ nonnegative integer-valued, with $\alpha=D\int K(K-1)d\mu<\infty$. Let $|g|\le f$, $v=(h,y)$ with $0<h\le d$, and $\phi,\psi$ Schwartz. Write $z=(x,s)$ and $M(a)=\|a\|_1+d\|a'\|_1$. Then
$$h\sum_{k\in\mathbb Z}\int|g(z)g(z+kv)\phi(x)\psi(x+kh)|\,d\mu
\le D\,\mathbb E_f|\phi(x)|M(\psi)+\frac{D\alpha}2(\|\phi\|_\infty M(\psi)+\|\psi\|_\infty M(\phi)).$$

## Why it works

**CHECKED.** For counts $a,b$ use $2ab\le2a+a(a-1)+b(b-1)$. The slack is $(a-b)(a-b+1)\ge0$. Keep the first density. Bound the lattice Riemann sum of $|\psi|$ by $M(\psi)$ using its variation on each cell. Translate back for the second collision term, so the other test is sampled instead. This preserves the full Gaussian exponent when the second test concentrates at the mode. Symmetric Cauchy–Schwarz halves that exponent.

## Limits

With $a=0,b=1/2$ the slack is negative. Equal mass quanta and small factorial error are substantive. I did not verify all entire-function compactness or limit interchanges in Theorem C.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, untested for spectral multiplicities. Bin excitation energies and charge repeated occupancy before smoothing. Reject if symmetry degeneracies or large multiplicities keep the factorial error of order one. Continuous Boltzmann densities fail the integer premise.
- Erdős distinct subset sums problem (2026-12-26) · PROVED use in the paper for a fixed-factor improvement. This does not close the full order-of-growth question.
